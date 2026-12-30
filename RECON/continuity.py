"""Check the reviewed name correspondences against each release's symbol inventory."""

import csv
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
VERSIONS = ("1.42", "1.50", "3.00", "5.00")
TABLES = (("UNIT_MAP", "unit"), ("PROC_MATCH", "pascal"), ("GLOBAL_MAP", "pascal"))


def verify():
    tables = []
    for name, column in TABLES:
        with (HERE / (name + ".TSV")).open() as f:
            tables.append((column, list(csv.DictReader(f, delimiter="\t"))))
    for version in VERSIONS:
        inventory = subprocess.check_output(
            ["git", "show", f"v{version}:RECON/SYMBOLS.TSV"], cwd=HERE, text=True
        )
        symbols = {
            row["old"]: row["pascal"]
            for row in csv.DictReader(inventory.splitlines(), delimiter="\t")
        }
        for column, rows in tables:
            for row in rows:
                key = row[version].upper()
                if key and symbols.get(key) != row[column]:
                    raise ValueError((version, key, row[column], symbols.get(key)))
    print("Shared names              units  routines  globals")
    for versions in [*zip(VERSIONS, VERSIONS[1:]), VERSIONS]:
        counts = [
            sum(all(row[v] for v in versions) for row in rows) for _, rows in tables
        ]
        label = "all four" if len(versions) == 4 else " to ".join(versions)
        print(f"{label:24} {counts[0]:6} {counts[1]:9} {counts[2]:8}")


if __name__ == "__main__":
    verify()
