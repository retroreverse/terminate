#!/usr/bin/env python3
"""Build Terminate 5.00 from named Pascal units, TASM objects and libraries."""

from pathlib import Path
import sys, os, re, json, struct, shutil, hashlib, argparse, collections, multiprocessing

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "tools"))
import release, tpu, tpc, libbuild

SRC = os.path.join(HERE, "src")
OUT = os.path.join(HERE, "build", "out")
DATA = "DgroImag"
P16 = lambda b, o, v: struct.pack_into("<H", b, o, v & 0xFFFF)
r16 = lambda n: (n + 15) & ~15
SOURCE, LIBRARY, ASSEMBLER, LINKER, RESIDUE = 1, 2, 3, 4, 5  # where a byte comes from


def compile_unit(job):
    n, d = job
    w = os.path.join(OUT, "units", n)
    os.makedirs(w)
    stem = n.upper()[:8]
    for ext, dest in ((".PAS", stem), (".EXT", "IMPORTS")):
        source = Path(SRC, stem + ext).read_bytes().decode("cp437")
        Path(w, dest + ".PAS").write_bytes(tpc.dos_source(source).encode("cp437"))
    if "assembler" in d:
        name = d["assembler"]
        shutil.copyfile(
            os.path.join(SRC, name + ".ASM"), os.path.join(w, name + ".ASM")
        )
        ok, out = tpc.assemble(w, name)
        if not ok:
            return n, ok, out[-500:]
    ok, out = tpc.compile_(w, stem + ".PAS", ("/B",), "tp700")
    for f in ("TPC.EXE", "TURBO.TPL"):
        os.remove(os.path.join(w, f))
    return n, ok, out[-400:]


def main_program(K):
    """Link the Pascal program with a small interface for each unit in its uses list."""
    w = os.path.join(OUT, "main")
    os.makedirs(w)
    t = Path(SRC, "TERMINAT.PAS").read_text(encoding="cp437")
    us = [
        u.strip()
        for u in re.search(r"uses\s+([^;]*);", t)[1].split(",")
        if u.strip() not in ("Overlay", "Dos")
    ]
    assert [int(x) for x in re.search(r"\{\$M (\d+),(\d+),(\d+)\}", t).groups()] == K[
        "memory"
    ]
    logical = {u.upper()[:8]: u for u in us}
    assert len(logical) == len(us)
    for u in us:
        calls = K["program"]
        p = ["procedure " + calls[u] + ";"] if u in calls else []
        lines = (
            ["{$A+,F+,G-,O-,D-,L-}", "unit " + u + ";", "interface"]
            + p
            + ["implementation"]
            + [x for h in p for x in (h, "begin end;")]
            + (["begin"] if u in K["init"] else [])
            + ["end.", ""]
        )
        Path(w, u.upper()[:8] + ".PAS").write_bytes(
            tpc.dos_source("\r\n".join(lines)).encode("cp437")
        )
    Path(w, "TERMINAT.PAS").write_text(
        tpc.dos_source(re.sub(r"\{\$O \w+\}\r?\n", "", t)), newline="\r\n"
    )
    ok, o = tpc.compile_(w, "TERMINAT.PAS", ("/B", "/GD"), "tp700")
    if not ok:
        raise SystemExit("COMPILE main program " + o[-400:])
    d = Path(w, "terminat.exe").read_bytes()
    g = struct.unpack_from("<14H", d)
    im = d[g[4] * 16 :]
    mp = Path(w, "terminat.map").read_text(encoding="cp437")
    M = re.findall(r"\s([0-9A-F]{5})H [0-9A-F]{5}H ([0-9A-F]{5})H (\w+)\s+CODE", mp)
    seg = {
        int(a, 16) // 16: (logical.get(n.upper(), n.upper()), int(z, 16))
        for a, z, n in M
    }
    pubs = {
        (int(s, 16), int(o, 16)): n
        for s, o, n in re.findall(r"([0-9A-F]{4}):([0-9A-F]{4})\s+(\w+)", mp)
    }
    n = seg[0][1]
    R = []
    for k in range(g[3]):
        o, s = struct.unpack_from("<HH", d, g[12] + 4 * k)
        if s * 16 + o >= n:
            continue
        x, y = struct.unpack_from("<HH", im, o - 2)
        u = seg[y][0]
        if u == "SYSTEM":
            target = (K["system"], x)
        else:
            symbol = pubs.get((y, x))
            name = symbol if symbol == K["program"].get(u) and symbol else K["init"][u]
            target = (u, K["routines"][u][name])
        R.append((o, target))
    return im[:n], sorted(R)


class Link:
    """blocks are collected first; addresses are known when all sizes are"""

    def __init__(s, K):
        L = json.load(open(os.path.join(SRC, "library.json")))
        s.lib = L["blocks"]
        s.const = L["const"]
        s.map = {
            tuple(k): (v[0], K["routines"][v[0]][v[1]]) if k[1] == 0 else tuple(v)
            for k, v in L["map"]
        }
        s.K = K
        s.exp = {u: [K["routines"][u][n] for n in ns] for u, ns in K["exports"].items()}
        s.blocks = []
        s.used = collections.defaultdict(set)
        s.wrong = []
        s.fix = collections.defaultdict(list)

    def need(s, t):
        if t[0] in s.exp:
            s.used[t[0]].add(t[1])

    def add(s, u, at, b, res, tag):
        T = [(r, res(r)) for r in b.relocs]
        s.blocks.append((u, at, b, T, tag))
        for r, t in T:
            if r.field and t[0] == "P":
                s.need(t[1:])

    def layout(s, mainsize):
        """unit sizes, then segment addresses"""
        s.size = collections.Counter()
        for u, at, b, T, tag in s.blocks:
            s.size[u] = max(s.size[u], at + b.size)
        s.buf = {u: bytearray(z) for u, z in s.size.items()}
        s.src = {u: bytearray(z) for u, z in s.size.items()}
        s.seg = {}
        p = r16(mainsize) // 16
        for u in s.K["order"]:
            s.seg[u] = p
            p += (
                r16(32 + 5 * len(s.exp[u]))
                if u in s.exp
                else len(s.K["residue"][u]) // 2
                if u in s.K["residue"]
                else r16(s.size[u])
            ) // 16
        s.DG = p
        s.stub = {
            (u, e): 0x20 + 5 * k for u, l in s.exp.items() for k, e in enumerate(l)
        }
        for (
            u,
            l,
        ) in (
            s.exp.items()
        ):  # the routines of the unit whose far address is used somewhere
            if set(l) != s.used[u]:
                s.wrong.append((u, "entry points", len(l), len(s.used[u])))

    def far(s, u, o):
        return s.seg[u], s.stub[u, o] if u in s.exp else o

    def resolve(s):
        for u, at, b, T, tag in s.blocks:
            c = bytearray(b.code)
            for r, t in T:  # ('P', unit, offset) | ('C', unit, offset) | ('D', offset)
                if r.field == 0:
                    assert t[1] == u
                    P16(c, r.pos, t[2] + r.add - (at + r.pos + 2))
                    continue
                g, o = (
                    (s.DG, t[1])
                    if t[0] == "D"
                    else (s.seg[t[1]], t[2])
                    if t[0] == "C"
                    else s.far(*t[1:])
                )
                if r.field & 1:
                    P16(c, r.pos, o + r.add)
                if r.field & 2:
                    q = r.pos + 2 * (r.field == 3)
                    P16(c, q, g)
                    s.fix[u].append(at + q)
            if any(s.src[u][at : at + b.size]):
                s.wrong.append((u, "overlap", "%04X" % at))
            s.buf[u][at : at + b.size] = c
            s.src[u][at : at + b.size] = bytes([tag]) * b.size
        for u in s.size:
            if u != DATA and 0 in s.src[u]:
                s.wrong.append((u, "gap", "%04X" % s.src[u].index(0)))


def sysres(L, name):
    def f(r):
        if r.field == 2 and r.map > 1:
            return ("D", 0)
        v = L.map[(r.unit or name, r.map, r.idx // 8)]
        return ("D", v[1]) if r.map > 1 else ("PC"[r.map],) + v

    return f


def collect(L, man, lib):
    for n, d in sorted(man.items()):
        t = tpu.load(os.path.join(OUT, "units", n, n[:8].lower() + ".tpu"))
        assert t.name == n[:8].upper()
        u = d["unit"]

        def resolve(x):
            return (x[0], L.K["routines"][x[0]][x[1]]) if x else None

        own = list(map(resolve, d["porder"]))
        ext = list(map(resolve, d["eorder"]))
        g = [L.K["globals"][key] for key in d["gnames"]]
        base = {}
        for symbol in d["procs"]:
            e = L.K["routines"][u][symbol]
            bi, off = t.procs[own.index((u, e))]
            base[bi // 8] = e - off

        def res(r):
            i = r.idx // 8
            if r.unit not in (t.name, "IMPORTS"):
                return sysres(L, "SYSTEM")(r)
            if r.map > 1 and r.field == 2:
                return ("D", 0)
            if r.map == 3:
                return ("D", d["tvmt" if r.unit == t.name else "evmt"][i])
            if r.map == 2:
                return ("D", g[i])
            return (
                ("P",) + (own if r.unit == t.name else ext)[i]
                if r.map == 0
                else ("C", u, base[i])
            )

        for k, at in enumerate(d.get("const", ())):
            L.add(u, at, t.const[k], res, SOURCE)
        for bi in sorted(base):
            L.add(u, base[bi], t.code[bi], res, ASSEMBLER if "asm" in d else SOURCE)
    for n, i, at, z in L.const:
        L.add(DATA, at, lib[n].const[i], None, LIBRARY)
    cover = collections.defaultdict(lambda: bytearray(65536))
    L.nlib = 0
    for u, at, b, T, tag in L.blocks:
        cover[u][at : at + b.size] = b"\1" * b.size
    for (
        n,
        i,
        u,
        at,
    ) in L.lib:  # routines that were reconstructed as application source are not taken from the library
        b = lib[n].code[i]
        if not any(cover[u][at : at + b.size]):
            L.add(u, at, b, sysres(L, n), LIBRARY)
            L.nlib += 1


def link(L, lib, main):
    """-> file contents and the origin of every byte"""
    K = L.K
    code, R = main
    L.layout(len(code))
    L.resolve()
    DG = L.DG
    img = bytearray(DG * 16 + r16(L.size[DATA]))
    own = bytearray([LINKER]) * len(img)
    rel = {}  # what is not written below is zero padding

    def put(at, b, tag):
        img[at : at + len(b)] = b
        own[at : at + len(b)] = tag if len(tag) == len(b) else tag * len(b)

    tags = lambda u: bytes(x or LINKER for x in L.src[u])
    m = bytearray(code)
    for q, t in R:
        g, o = L.far(*t)
        P16(m, q - 2, o)
        P16(m, q, g)
    put(0, m, bytes([SOURCE]))
    pay = bytearray(b"FBOV" + bytes(4))
    pown = bytearray([LINKER]) * 8
    last = 0
    heap = 0
    for u in K["order"]:
        if u in K["residue"]:
            put(L.seg[u] * 16, bytes.fromhex(K["residue"][u]), bytes([RESIDUE]))
            continue
        f = sorted(L.fix[u])
        n = L.size[u]
        if u not in L.exp:
            put(L.seg[u] * 16, L.buf[u], tags(u))
            rel[u] = f
            continue
        h = struct.pack(
            "<HHIHHHHH", 0x3FCD, 0, len(pay), n, 2 * len(f), len(L.exp[u]), last, 0
        ) + bytes(14)
        put(
            L.seg[u] * 16,
            h + b"".join(struct.pack("<HHB", 0x3FCD, e, 0) for e in L.exp[u]),
            bytes([LINKER]),
        )
        pay += L.buf[u] + struct.pack("<%dH" % len(f), *f)
        pown += tags(u) + bytes([LINKER]) * (2 * len(f))
        last = L.seg[u]
        heap = max(heap, (r16(n) + r16(2 * len(f))) // 16)
    P16(pay, 4, len(pay) - 8)
    P16(pay, 6, len(pay) - 8 >> 16)
    d = L.buf[DATA]
    t = bytearray(tags(DATA))
    a = L.map[("SYSTEM", 3, 0)][1]
    P16(d, a, last)
    P16(d, a + 2, heap)
    t[a : a + 4] = bytes([LINKER]) * 4  # OvrCodeList, OvrHeapSize
    put(DG * 16, d, t)
    T = [
        (q, 0) for q, t in R
    ]  # relocation table: unit by unit, code then method tables and typed constants
    for u in K["order"]:
        a, b = K["constants"].get(u, (0, 0))
        T += [(x, L.seg[u]) for x in rel.get(u, ())] + [
            (x, DG) for x in L.fix[DATA] if a <= x < b
        ]
    end = (
        r16(
            max(
                v[1] + lib[k[0]].vars[k[2]]
                for k, v in L.map.items()
                if k[1] == 2 and k[2] != "seg" and k[0] in lib
            )
        )
        // 16
    )  # the variables of SYSTEM come last
    hs = r16(0x1C + 4 * len(T))
    n = hs + len(img)
    stack, hmin, hmax = K["memory"]
    dyn = DG + end - len(img) // 16 + stack // 16 + heap
    L.nrel = len(T)
    H = struct.pack(
        "<14H",
        0x5A4D,
        n % 512,
        (n + 511) // 512,
        len(T),
        hs // 16,
        dyn + hmin // 16,
        dyn + hmax // 16,
        DG + end,
        stack,
        0,
        0,
        0,
        0x1C,
        0,
    ) + b"".join(struct.pack("<HH", *r) for r in T)
    H += bytes(hs - len(H))
    return H + bytes(img) + bytes(pay), bytes([LINKER]) * hs + bytes(own) + bytes(pown)


def main():
    a = argparse.ArgumentParser()
    a.add_argument("-j", type=int, default=8)
    a.add_argument("--out", default=os.path.join(OUT, "TERMINAT.EXE"))
    a.add_argument("--units", action="store_true")
    comparison = a.add_mutually_exclusive_group()
    comparison.add_argument("--target")
    comparison.add_argument("--noref", action="store_true")
    a = a.parse_args()
    man = json.load(open(os.path.join(SRC, "manifest.json")))
    K = json.load(open(os.path.join(SRC, "link.json")))
    shutil.rmtree(OUT, 1)
    os.makedirs(OUT)
    with multiprocessing.Pool(a.j) as pool:
        R = pool.map(compile_unit, sorted(man.items()), 1)
    bad = [r for r in R if not r[1]]
    for r in bad:
        print("COMPILE", r[0], r[2])
    if bad:
        return 2
    lib = {}
    L = Link(K)
    for f in libbuild.build(os.path.join(OUT, "lib")):
        t = tpu.load(f)
        lib[t.name] = t
    lib.update(
        {
            k: v
            for k, v in libbuild.rtl(os.path.join(OUT, "rtl")).items()
            if k not in lib
        }
    )
    m = main_program(K)
    collect(L, man, lib)
    for q, t in m[1]:
        L.need(t)
    out, own = link(L, lib, m)
    open(a.out, "wb").write(out)
    sha = hashlib.sha256(out).hexdigest()
    same = sha == release.ARCHIVES["5.00"][2]
    wrong = L.wrong
    if not a.noref:
        ref = release.reference("5.00", Path(OUT, "installer"), a.target)
        Path(OUT, "REFERENCE.EXE").write_bytes(ref)
        if out != ref:
            wrong.append(
                (
                    "file differs",
                    len(out),
                    len(ref),
                    sum(x != y for x, y in zip(out, ref)),
                )
            )
    # ---- report
    c = collections.Counter(own)
    n = len(out)
    pc = lambda x, z=n: "%d (%.2f%%)" % (x, 100 * x / z)
    comp = {u: collections.Counter(L.src[u]) for u in L.size}
    cu = [u for u in comp if u != DATA]
    if a.units:
        for u in sorted(L.size):
            print(
                "%s %6d  source %6d  library %5d  %5.1f%%"
                % (
                    u,
                    L.size[u],
                    comp[u][SOURCE] + comp[u][ASSEMBLER],
                    comp[u][LIBRARY],
                    100 - 100 * comp[u][0] / L.size[u],
                )
            )
    code = sum(L.size[u] for u in cu)
    s1 = sum(comp[u][SOURCE] for u in cu)
    s2 = sum(comp[u][LIBRARY] for u in cu)
    s3 = sum(comp[u][ASSEMBLER] for u in cu)
    print(
        "units %d (%d overlaid) and the main program; application routines in Pascal source %d, source parts %d, assembler modules %d, library blocks %d"
        % (
            len(cu) + len(K["residue"]),
            len(L.exp),
            sum(len(d["procs"]) for d in man.values() if "asm" not in d),
            len(man),
            sum("assembler" in d for d in man.values()),
            L.nlib,
        )
    )
    print(
        "code           %8d bytes: application Pascal source %s, assembler modules %s, library %s, missing %d"
        % (code, pc(s1, code), pc(s3, code), pc(s2, code), code - s1 - s2 - s3)
    )
    print(
        "whole file     %8d bytes: application source %s, library %s, linker %s, residue %s, reference fill 0"
        % (
            n,
            pc(c[SOURCE] + c[ASSEMBLER]),
            pc(c[LIBRARY]),
            pc(c[LINKER]),
            pc(c[RESIDUE]),
        )
    )
    print(
        "overlay entry points %d, overlay fixups %d, relocations %d, typed constants %d bytes from source, %d from libraries"
        % (
            len(L.stub),
            sum(len(L.fix[u]) for u in L.exp),
            L.nrel,
            comp[DATA][SOURCE],
            comp[DATA][LIBRARY],
        )
    )
    for w in wrong:
        print("MISMATCH", *w)
    message = "release digest verified" if a.noref else "identical to clean release"
    print("sha256", sha, message if same and not wrong else "DIFFERS")
    return 0 if same and not wrong else 1


if __name__ == "__main__":
    sys.exit(main())
