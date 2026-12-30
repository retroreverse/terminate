"""Read the verified installer payload for comparison."""

import hashlib
import os
import subprocess
from pathlib import Path
from zipfile import ZipFile

ARCHIVES = {
    "3.00": (
        "t3/300TER.ZIP",
        "300TER._XE",
        "bb8eaee0a2b798aae1e216faa82dc3fae88b06d0b7129af85e17450bb3e0fb71",
    ),
    "1.42": (
        "0142TER1.ZIP",
        "0141TER1._XE",
        "85d1c4d4642cba322bdf57f49e9da2b7c363b713b7b6b4f24d000c473c58a31b",
    ),
    "1.50": (
        "t15/OC-TERM1.ZIP",
        "0150TER1._XE",
        "3ca7d9e86869c61705043a2c998f02e38e6121a7758031cf9a1f6ca3ff8bf96b",
    ),
}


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
        data = subprocess.check_output(
            ["7z", "x", "-so", "--", str(sfx), "TERMINAT._XE"]
        )
    if hashlib.sha256(data).hexdigest() != expected:
        raise SystemExit(f"Terminate {version} release SHA-256 mismatch")
    return data
