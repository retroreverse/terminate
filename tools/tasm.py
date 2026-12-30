"""Assemble with TASM 3.0 under emu2."""

import os
import pathlib
import shutil
import subprocess

import tpc

TASM = (
    pathlib.Path(
        os.environ.get("DEDOS_WORKSPACE", pathlib.Path(__file__).resolve().parents[4])
    )
    / "toolchains/bc30/BIN/TASM.EXE"
)


def assemble(d, name):
    d = pathlib.Path(d).resolve()
    if not (d / "TASM.EXE").exists():
        shutil.copy(TASM, d / "TASM.EXE")
    env = dict(os.environ, EMU2_DEFAULT_DRIVE="C", EMU2_DRIVE_C=str(d))
    r = subprocess.run(
        [tpc.EMU, "TASM.EXE", "/ml", "/m1", name + ".ASM"],
        cwd=d,
        env=env,
        stdin=subprocess.DEVNULL,
        capture_output=True,
        timeout=120,
    )
    return (r.stdout + r.stderr).decode("cp437")
