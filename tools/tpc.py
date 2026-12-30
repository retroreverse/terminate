"""Headless TPC runner (emu2); toolchains are copied into a scratch workdir, never modified."""

import os
import shutil
import subprocess
from pathlib import Path

ROOT = os.environ.get("DEDOS_WORKSPACE", str(Path(__file__).resolve().parents[4]))
EMU = os.environ.get("EMU2", ROOT + "/tools/emu2/emu2")
HOMES = {"tp700": ROOT + "/toolchains/tp700"}


def run(wd, prog, args, timeout=300):
    env = dict(
        os.environ,
        EMU2_DRIVE_C=wd,
        EMU2_CWD="C:\\",
        EMU2_DEFAULT_DRIVE="C:",
        EMU2_PROGNAME="C:\\" + prog.upper(),
    )
    p = subprocess.run(
        [EMU, os.path.join(wd, prog)] + args,
        cwd=wd,
        env=env,
        stdin=subprocess.DEVNULL,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        timeout=timeout,
    )
    return p.stdout.decode("cp437", "replace")


def setup(wd, tc):
    os.makedirs(wd, exist_ok=True)
    for n in ("TPC.EXE", "TURBO.TPL"):
        s = os.path.join(HOMES[tc], n)
        t = os.path.join(wd, n)
        if not os.path.exists(t):
            shutil.copyfile(s, t)


def compile_(wd, src, opts=("/B", "/GD"), tc="tp700"):
    setup(wd, tc)
    out = run(wd, "TPC.EXE", list(opts) + [src])
    return ("bytes code" in out and "Error " not in out), out


def assemble(w, n):
    shutil.copyfile(
        os.path.join(ROOT, "toolchains/bc30/BIN/TASM.EXE"), os.path.join(w, "TASM.EXE")
    )
    log = run(w, "TASM.EXE", ["/MU", "/M2", n + ".ASM"])
    os.remove(os.path.join(w, "TASM.EXE"))
    return "**" not in log and any(f.upper() == n + ".OBJ" for f in os.listdir(w)), log


def dos_source(text):
    import re

    return re.sub(
        r"('(?:[^'\r\n]|'')*')|\b(SetupIntl|KeyTables)\b",
        lambda m: m[1] or m[2][:8],
        text,
    )
