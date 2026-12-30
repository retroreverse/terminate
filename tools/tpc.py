"""Run TPC.EXE (BP 7.0/7.01) headless under emu2.  compile(dir, main, opts) -> log text"""

import os
import pathlib
import shutil
import subprocess

EMU = os.environ.get(
    "EMU2",
    str(pathlib.Path(__file__).resolve().parents[2] / "terminate-142/tools/bin/emu2"),
)
TC = os.environ.get("T142_TC") or str(
    pathlib.Path.home() / "uhome/DOS/Borland Turbo Pascal 7.01 (3.5-720k)/BP/BIN"
)


def prep(d, tc=None):
    d = pathlib.Path(d).resolve()
    d.mkdir(parents=True, exist_ok=True)
    for f in ("TPC.EXE", "TURBO.TPL"):
        if not (d / f).exists():
            shutil.copy(pathlib.Path(tc or TC) / f, d / f)
    return d


def compile(d, main, opts=("/GD", "/B"), tc=None, timeout=300):
    d = prep(d, tc)
    env = dict(os.environ, EMU2_DEFAULT_DRIVE="C", EMU2_DRIVE_C=str(d))
    r = subprocess.run(
        [EMU, "TPC.EXE", *opts, main],
        cwd=d,
        env=env,
        stdin=subprocess.DEVNULL,
        capture_output=True,
        timeout=timeout,
    )
    log = (r.stdout + r.stderr).decode("cp437")
    if "Too many find-first DTA areas opened" not in log:
        return log

    # Some emu2 builds run out of search slots on large uses lists.
    # Give that TPC invocation the same files and options under DOSBox.
    output = d / "TPC.LOG"
    output.unlink(missing_ok=True)
    conf = d / "tpc.conf"
    conf.write_text(
        f"""[dosbox]
startup_verbosity=quiet
[cpu]
cpu_cycles=max
[mixer]
nosound=true
[autoexec]
mount c "{d}"
c:
TPC.EXE {' '.join(opts)} {main} > TPC.LOG
exit
"""
    )
    subprocess.run(
        ["dosbox-staging", "--noprimaryconf", "--nolocalconf", "-conf", str(conf)],
        cwd=d,
        env=dict(os.environ, SDL_VIDEODRIVER="dummy", SDL_AUDIODRIVER="dummy"),
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        check=True,
        timeout=timeout,
    )
    return output.read_text(encoding="cp437")
