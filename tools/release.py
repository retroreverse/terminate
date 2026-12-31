"""Read the verified installer payload for comparison."""

import hashlib
import os
import subprocess
from pathlib import Path
from zipfile import ZipFile

ARCHIVES = {
    "5.00": (
        "t5/500TER.ZIP",
        "500TER._XE",
        "36788ba5d1bba78cec81654c08f443ffb438ced18a86ceddee81099766bfc21d",
    ),
    "4.00": (
        "t4/400TER.ZIP",
        "400TER._XE",
        "67a5ef5529198f8905ef0f5020e36e03617f7ac38ec914e5159c424a71fb272d",
    ),
    "3.00": (
        "t3/300TER.ZIP",
        "300TER._XE",
        "bb8eaee0a2b798aae1e216faa82dc3fae88b06d0b7129af85e17450bb3e0fb71",
    ),
    "1.51": (
        "t151/151TER1.ZIP",
        "0151TER1._XE",
        "020551a600b3facbc942f5004316e4284ef4316c063cbb5ac5f3d42e67ae83df",
    ),
    "1.50": (
        "t15/OC-TERM1.ZIP",
        "0150TER1._XE",
        "3ca7d9e86869c61705043a2c998f02e38e6121a7758031cf9a1f6ca3ff8bf96b",
    ),
    "1.41": (
        "0142TER1.ZIP",
        "0141TER1._XE",
        "85d1c4d4642cba322bdf57f49e9da2b7c363b713b7b6b4f24d000c473c58a31b",
    ),
}


def extract500(installer, scratch):
    from tempfile import TemporaryDirectory

    with TemporaryDirectory(dir=scratch) as tmp:
        work = Path(tmp).resolve()
        (work / "SETUP.EXE").write_bytes(installer)
        # The 5.00 self-extractor treats its first argument as a directory.
        conf = work / "dosbox.conf"
        conf.write_text(f"""[dosbox]
startup_verbosity=quiet
[cpu]
cpu_cycles=max
[mixer]
nosound=true
[autoexec]
mount c "{work}"
c:
SETUP.EXE OUT
exit
""")
        subprocess.run(
            ["dosbox-staging", "--noprimaryconf", "--nolocalconf", "-conf", str(conf)],
            env=dict(os.environ, SDL_VIDEODRIVER="dummy", SDL_AUDIODRIVER="dummy"),
            check=True,
            timeout=90,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        return (work / "OUT/TERMINAT._XE").read_bytes()


def reference(version, scratch, target=None):
    archive, member, expected = ARCHIVES[version]
    if target:
        data = Path(target).read_bytes()
    else:
        root = Path(
            os.environ.get("TERMINATE_ARCHIVES", Path.home() / "uhome/DOS/TERM")
        )
        scratch = Path(scratch)
        scratch.mkdir(parents=True, exist_ok=True)
        sfx = scratch / "INSTALLER.EXE"
        with ZipFile(root / archive) as package:
            sfx.write_bytes(package.read(member))
        data = (
            extract500(sfx.read_bytes(), scratch)
            if version == "5.00"
            else subprocess.check_output(
                ["7z", "x", "-so", "--", str(sfx), "TERMINAT._XE"]
            )
        )
    if hashlib.sha256(data).hexdigest() != expected:
        raise SystemExit(f"Terminate {version} release SHA-256 mismatch")
    return data
