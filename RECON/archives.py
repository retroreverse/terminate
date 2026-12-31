"""Verify distribution packages and enumerate differences without copying installed data."""

import csv
import os
import subprocess
from hashlib import sha256
from itertools import groupby
from pathlib import Path
from tempfile import TemporaryDirectory
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent
ROOT = Path(os.environ.get("TERMINATE_ARCHIVES", Path.home() / "uhome/DOS/TERM"))
PACKAGES = {
    "1.41": ("0142TER1.ZIP", "0141TER1._XE", "term/TERMINAT"),
    "1.50": ("t15/OC-TERM1.ZIP", "0150TER1._XE", "t15"),
    "3.00": ("t3/300TER.ZIP", "300TER._XE", "t3/300TERM"),
    "5.00": ("t5/500TER.ZIP", "500TER._XE", "t5/TER500"),
}


def extract(path, member):
    return subprocess.check_output(["7z", "x", "-so", "--", str(path), member])


def check_package(version, work):
    archive, member, installed = PACKAGES[version]
    with ZipFile(ROOT / archive) as package:
        installer = package.read(member)
    if version in ("1.41", "1.50"):
        with ZipFile(ROOT / archive.replace("1.ZIP", "2.ZIP")) as second:
            other = work / "SECOND.EXE"
            other.write_bytes(second.read(member.replace("1._XE", "2._XE")))
            listing = subprocess.check_output(["7z", "l", "-slt", str(other)])
            assert b"Path = TERMINAT._XE" not in listing.upper()
    else:
        assert installer == (ROOT / archive[:3] / member).read_bytes()
        assert installer == (ROOT / installed / "GIVEAWAY" / member).read_bytes()
    sfx = work / "SETUP.EXE"
    sfx.write_bytes(installer)
    target = work / "TERMINAT.EXE"
    if version == "5.00":
        for alt in ("t5/500ter.exe", "t5/Terminate 5.0 (3.5)/disk1.img"):
            assert extract(ROOT / alt, member) == installer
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
        target.write_bytes((work / "OUT/TERMINAT._XE").read_bytes())
    else:
        target.write_bytes(extract(sfx, "TERMINAT._XE"))
    return target, ROOT / installed / "TERMINAT.EXE"


def main():
    differences = [
        "version\tfirst_offset\tlast_offset\tcount\trelease_range_sha256\tinstalled_range_sha256"
    ]
    with (HERE / "ARCHIVES.tsv").open() as source:
        for row in csv.DictReader(source, delimiter="\t"):
            version = row["version"]
            with TemporaryDirectory() as work:
                release, installed = check_package(version, Path(work))
                a, b = release.read_bytes(), installed.read_bytes()
                status = subprocess.run(["cmp", "-s", release, installed]).returncode
            assert len(a) == len(b) == int(row["bytes"])
            assert sha256(a).hexdigest() == row["release_sha256"]
            assert sha256(b).hexdigest() == row["installed_sha256"]
            offsets = [i for i, (x, y) in enumerate(zip(a, b)) if x != y]
            assert len(offsets) == int(row["differing_bytes"]) and status == int(
                row["cmp_exit"]
            )
            for _, run in groupby(
                enumerate(offsets), key=lambda item: item[1] - item[0]
            ):
                span = [offset for _, offset in run]
                first, last = span[0], span[-1]
                hashes = [sha256(data[first : last + 1]).hexdigest() for data in (a, b)]
                differences.append(
                    "\t".join(map(str, (version, first, last, len(span), *hashes)))
                )
            print(
                version,
                len(a),
                sha256(a).hexdigest(),
                "installed cmp",
                status,
                "differences",
                len(offsets),
            )
    (HERE / "DIFFS.TSV").write_text("\n".join(differences) + "\n")


if __name__ == "__main__":
    main()
