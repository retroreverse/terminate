"""Headless TPC runner (emu2); toolchains are copied into a scratch workdir, never modified."""

import os
import shutil
import subprocess
from pathlib import Path

ROOT = os.environ.get("DEDOS_WORKSPACE", str(Path(__file__).resolve().parents[4]))
EMU = os.environ.get("EMU2", ROOT + "/tools/emu2/emu2")
HOMES = {
    "tp701": os.environ.get(
        "TP701",
        str(Path.home() / "uhome/DOS/Borland Turbo Pascal 7.01 (3.5-720k)/BP/BIN"),
    )
}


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


def compile_(wd, src, opts=("/B", "/GD"), tc="tp701"):
    setup(wd, tc)
    out = run(wd, "TPC.EXE", list(opts) + [src])
    return ("bytes code" in out and "Error " not in out), out
