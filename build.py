#!/usr/bin/env python3
"""Rebuild Terminate 1.41 TERMINAT.EXE from src/ and compare it with the original.

    python3 build.py [--target TERMINAT.EXE] [--keep-units]      (--keep-units: relink only)

  1 compile   src/*.PAS, src/*.ASM   TPC 7.0x + TASM 3.0 under emu2; System variant from tools/mksystem.py
  2 link      TERMINAT.PAS           BP.EXE (protected-mode IDE) in dosbox-staging, Compile|Destination=Disk
  3 pack      TERMINAT.EXE           LZEXE 0.91 under emu2
  4 append    TERMINAT.OVR           COPY /B EXE+OVR
  5 release   file stamp             the author's post-link step, NOT source: 4-byte packer signature
                                     overwritten, file extended to 799,000 bytes
The release is first opened after the stamped output has been written."""

import argparse
import hashlib
import json
import os
import pathlib
import re
import shutil
import subprocess
import sys
import time

R = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(R / "tools"))
import mksystem
import release
import tasm
import tpc

SRC, W, OUT = R / "src", R / "build/rel", R / "build/out"

STAMP = bytes.fromhex("fefdf8e9")
SIZE = 799000
FILL = b"P"  # step 5


def find(d, n):
    for f in d.iterdir():
        if f.name.upper() == n:
            return f


def need(d, n):
    f = find(d, n)
    if not f:
        sys.exit("build failed: %s was not written" % n)
    return f


def interface(t):
    """unit with empty routine bodies: breaks the circular uses for the first pass"""
    i = t.index("\nimplementation")
    hd = t[:i]
    k = hd.find("\ninterface")
    H = re.sub(r"(?s)uses .*?;", "", hd[k:].replace("\r", ""), count=1)
    ps = []
    L = H.split("\n")
    j = 0
    while j < len(L):
        if re.match(r"(procedure|function) ", L[j]):
            q = L[j]
            dep = lambda s: s.count("(") - s.count(")")
            while dep(q) > 0 or not q.rstrip().endswith(";"):
                j += 1
                q += "\n" + L[j]
            ps.append(q.replace(" interrupt;", ""))
        j += 1
    return (
        (
            hd
            + "\nimplementation\n"
            + "\n".join(p + "\nbegin end;" for p in ps)
            + "\nend.\n"
        )
        .replace("\r", "")
        .replace("\n", "\r\n")
    )


def compile_units():
    if W.exists():
        shutil.rmtree(W)
    tpc.prep(W)
    (W / "TURBO.TPL").write_bytes(mksystem.build(pathlib.Path(tpc.TC) / "TURBO.TPL")[0])
    for f in sorted(SRC.glob("*.ASM")):
        shutil.copy(f, W / f.name)
        log = tasm.assemble(W, f.stem)
        if "**Error" in log or not find(W, f.stem + ".OBJ"):
            sys.exit(f.name + "\n" + log)
    T = {f.stem: f.read_bytes().decode("cp437") for f in SRC.glob("*.PAS")}
    layout = json.loads((SRC / "manifest.json").read_text())
    uses = re.search(r"(?s)\nuses (.*?);", T["TERMINAT"])[1]
    if re.sub(r"\s", "", uses).split(",") != layout["link_order"]:
        sys.exit("TERMINAT.PAS and manifest link order disagree")
    G = ["TERMVARS", "TERMCNST"]
    U = [u["name"].upper() for u in reversed(layout["units"])]
    if set(["TTYPES", "TERMINAT"] + G + U) != set(T):
        sys.exit("src/ and manifest.json disagree")

    def comp(n, t):
        (W / (n + ".PAS")).write_bytes(t.encode("cp437"))
        log = tpc.compile(W, n + ".PAS", ("/GD", "/L"))
        if "lines," not in log or "Error" in log:
            sys.exit("%s: %s" % (n, log[-300:]))

    for n in ["TTYPES"] + G:
        comp(n, T[n])
    for n in U:
        comp(n, interface(T[n]))
    for n in U:
        comp(n, T[n])
    (W / "TERMINAT.PAS").write_bytes(T["TERMINAT"].encode("cp437"))
    print("1 compiled %d units" % (len(T) - 1))


def link():
    for f in ("BP.EXE", "DPMI16BI.OVL", "RTM.EXE"):
        shutil.copy(pathlib.Path(tpc.TC) / f, W / f)
    for n in (
        "TERMINAT.EXE",
        "TERMINAT.OVR",
        "TERMINAT.MAP",
        "BP.TP",
        "BP.DSK",
        "TERMINAT.TP",
        "TERMINAT.DSK",
    ):
        f = find(W, n)
        if f:
            f.unlink()
    log = tpc.compile(W, "TERMINAT.PAS", ("/GD", "/L"))
    if "Error" in log:
        sys.exit(log[-600:])
    need(W, "TERMINAT.EXE").unlink()
    find(W, "TERMINAT.OVR").unlink()
    # F10, Compile, Destination (Memory -> Disk), F9 = Make, close the box, File|Exit
    conf = OUT / "dosbox.conf"
    conf.write_text(
        """[dosbox]
memsize=16
startup_verbosity=quiet
[cpu]
cpu_cycles=max
[mixer]
nosound=true
[autoexec]
mount c "%s"
c:
autotype -w 6 -p 0.6 f10 c d f9 , , , , , , , , , , , , enter f10 f x
BP TERMINAT.PAS
exit
"""
        % W
    )
    subprocess.run(
        ["dosbox-staging", "--noprimaryconf", "--nolocalconf", "-conf", str(conf)],
        env=dict(os.environ, SDL_VIDEODRIVER="dummy", SDL_AUDIODRIVER="dummy"),
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        timeout=180,
    )
    e, o = need(W, "TERMINAT.EXE"), need(W, "TERMINAT.OVR")
    print("2 linked   EXE %d, OVR %d" % (e.stat().st_size, o.stat().st_size))
    shutil.copy(e, OUT / "LINKED.EXE")
    shutil.copy(o, OUT / "TERMINAT.OVR")


def pack():
    d = OUT / "lz"
    if d.exists():
        shutil.rmtree(d)
    d.mkdir()
    shutil.copy(
        pathlib.Path(
            os.environ.get(
                "TERMINATE_LZEXE", R.parent / "terminate-142/tools/bin/LZEXE.EXE"
            )
        ),
        d,
    )
    shutil.copy(OUT / "LINKED.EXE", d / "T.EXE")
    env = dict(os.environ, EMU2_DEFAULT_DRIVE="C", EMU2_DRIVE_C=str(d))
    subprocess.run(
        ["script", "-qec", "%s LZEXE.EXE T.EXE" % tpc.EMU, "/dev/null"],
        cwd=d,
        env=env,
        stdin=subprocess.DEVNULL,
        stdout=subprocess.DEVNULL,
        timeout=60,
    )
    b = need(d, "T.EXE").read_bytes()
    if b[0x1C:0x20] != b"LZ91":
        sys.exit("LZEXE did not pack the file")
    print("3 packed   %d" % len(b))
    return b


def report(name, a, b):
    n = min(len(a), len(b))
    d = [i for i in range(n) if a[i] != b[i]]
    print(
        "  %-34s %7d / %7d bytes, %d differ%s%s"
        % (
            name,
            len(a),
            len(b),
            len(d),
            " at " + " ".join("%X" % i for i in d[:8]) if d else "",
            "" if len(a) == len(b) else ", length differs by %d" % abs(len(a) - len(b)),
        )
    )
    return not d and len(a) == len(b)


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--target")
    p.add_argument("--keep-units", action="store_true")
    o = p.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    t0 = time.time()
    if not o.keep_units:
        compile_units()
    link()
    mz = pack()
    ovr = (OUT / "TERMINAT.OVR").read_bytes()
    full = mz + ovr
    (OUT / "UNSTAMPED.EXE").write_bytes(full)
    rel = bytearray(full)
    rel[0x1C:0x20] = STAMP
    rel += FILL
    rel += bytes(SIZE - len(rel))
    (OUT / "TERMINAT.EXE").write_bytes(rel)
    print("4 appended %d\n5 release  %d" % (len(full), len(rel)))
    t = release.reference("1.41", R / "build/installer", o.target)
    (OUT / "REFERENCE.EXE").write_bytes(t)
    print("sha256", hashlib.sha256(rel).hexdigest())

    print("comparison with the original (sha256 verified)")
    import unlzexe
    import unpack

    q, ov, tail = unpack.split(t)
    q = bytearray(q)
    q[0x1C:0x20] = b"LZ91"
    ref = unlzexe.unpack(bytes(q))[0]
    my = unlzexe.unpack(mz)[0]
    report("resident image + relocations", my, ref)
    report("overlay stream", ovr, ov)
    report("packed EXE + overlays, unstamped", full, t[: len(full)])
    print("  bytes after the overlay stream     %d" % (len(t) - len(full)))
    ok = report("TERMINAT.EXE after the stamp", bytes(rel), t)
    print(
        "%s  (%.0f s)" % ("BYTE-IDENTICAL" if ok else "NOT IDENTICAL", time.time() - t0)
    )
    sys.exit(not ok)


if __name__ == "__main__":
    main()
