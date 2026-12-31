"""Compile the interface set and each application unit in private DOS directories."""

import shutil
from pathlib import Path
import tpc

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "src"
OUT = ROOT / "build/out"
OPT = "/GP /$A+ /$G+ /$S- /$R- /$I- /$V- /$X+ /$F+ /$O+ /$B- /$N- /$E- /M"


def compile(wd, main, opts=OPT, timeout=300):
    return tpc.compile_(str(wd), main, opts.split())


def assemble(wd, stem):
    shutil.copy(SRC / (stem + ".ASM"), wd)
    shutil.copy(Path(tpc.ROOT) / "toolchains/bc30/BIN/TASM.EXE", wd)
    log = tpc.run(str(wd), "TASM.EXE", ["/m3", "/ml", stem + ".ASM"])
    if not (Path(wd) / (stem.lower() + ".obj")).exists():
        raise RuntimeError(log[-800:])


def interfaces():
    OUT.mkdir(parents=True, exist_ok=True)
    for f in SRC.glob("*.INT"):
        copy_pascal(f, OUT / (f.stem + ".PAS"))
    for name in ("TTYPES", "TERMCNST", "TERMVARS", "DOSUTI32", "DOSUTI33"):
        copy_pascal(SRC / (name + ".PAS"), OUT)
    ok, log = compile(OUT, "DOSUTI33.PAS")
    if not ok:
        raise RuntimeError(log[-600:])


def application(unit, profile):
    wd = OUT / unit
    wd.mkdir()
    stem = unit.upper()[:8]
    for f in OUT.glob("*.tpu"):
        if f.stem.upper() != stem:
            (wd / f.name).symlink_to(f)
    copy_pascal(SRC / (stem + ".PAS"), wd)
    copy_pascal(SRC / (stem + ".DRV"), wd / "M.PAS")
    if profile:
        for stem2 in ("TERMCNST", "DOSUTI32"):
            (wd / (stem2.lower() + ".tpu")).unlink()
            copy_pascal(SRC / (stem2 + ".PAS"), wd)
    if (SRC / (stem + ".ASM")).exists():
        assemble(wd, stem)
    ok, log = compile(wd, "M.PAS", OPT + (" /D" + profile if profile else ""))
    if not ok:
        raise RuntimeError(unit + " " + log[-500:])
    return str(wd)


def copy_pascal(f, dest):
    # Two logical names exceed the DOS filename limit.
    dest = Path(dest)
    if dest.is_dir():
        dest /= f.name
    import re

    dest.write_bytes(
        re.sub(
            rb"('(?:[^'\r\n]|'')*')|\b(SetupIntl|KeyTables)\b",
            lambda m: m[1] or m[2][:8],
            f.read_bytes(),
        )
    )
