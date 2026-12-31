"""Regression checks for the source audit and release-only comparison."""

import csv
import json
import re
import sys
import tempfile
import unittest
from pathlib import Path

from lint import BANNED, OLD, ROOT, STACK, audit

sys.path.insert(0, str(ROOT / "tools"))
import release
import style


class ReleaseTest(unittest.TestCase):
    def test_installer_fingerprints(self):
        with (ROOT / "RECON/ARCHIVES.tsv").open() as f:
            targets = {r["version"]: r for r in csv.DictReader(f, delimiter="\t")}
        for version, (_, _, digest) in release.ARCHIVES.items():
            self.assertEqual(digest, targets[version]["release_sha256"])
            self.assertEqual(
                digest == targets[version]["installed_sha256"], version in ("1.51", "3.00", "4.00")
            )
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "TERMINAT.EXE"
            path.write_bytes(b"MZ")
            with self.assertRaisesRegex(SystemExit, "SHA-256 mismatch"):
                release.reference("1.41", tmp, path)

    def test_dos_build(self):
        batch = (ROOT / "BUILD.BAT").read_bytes()
        for path in [ROOT / "BUILD.BAT", *(ROOT / "DOS").iterdir()]:
            data = path.read_bytes()
            self.assertTrue(data.endswith(b"\r\n"), path)
            self.assertNotRegex(data, rb"(?<!\r)\n|\r(?!\n)", path)
            self.assertLessEqual(max(map(len, data.splitlines())), 126, path)
        text = batch.decode("ascii").upper()
        src = ROOT / "src"
        objects = re.findall(r"(?m)^TASM .*?\\(\w+)\.ASM,", text)
        self.assertCountEqual(objects, [p.stem for p in src.glob("*.ASM")])
        calls = re.findall(r"(?m)^CALL .*?UNIT\.BAT (\w+)", text)
        layout = json.loads((src / "manifest.json").read_text())
        self.assertCountEqual(calls, [n[:8].upper() for n in layout["units"]])
        for name, profile in layout["profiles"].items():
            self.assertIn(f"UNIT.BAT {name[:8]} /D{profile}".upper(), text)
        self.assertCountEqual(
            re.findall(r"(?m)^STAGE .*?\\(\w+)\.INT ", text),
            [p.stem for p in src.glob("*.INT")],
        )

    def test_vt_tables(self):
        sets = ("LineDraw DecSuppl Uk Dutch Finnish French Canadian German "
                "Italian Nordic Spanish Swedish Swiss").split()
        names = [f"Vt{name}{page}" for page in ("", 850, 857, 860, 863, 865)
                 for name in sets]
        asm = (ROOT / "src/CHARTRAN.ASM").read_text("cp437")
        self.assertEqual(re.findall(r"(?im)^\s*public\s+(\w+)", asm), names)
        with (ROOT / "RECON/SYMBOLS.TSV").open() as stream:
            ids = {r["pascal"]: r["old"] for r in csv.DictReader(stream, delimiter="\t")}
        offset = 0
        for name, width in zip(names, [32, 96, *([12] * 11)] * 6):
            self.assertEqual(int(ids[name][-4:], 16), offset, name)
            offset += width

    def test_source(self):
        errors, shape = audit(ROOT / "src")
        self.assertFalse(errors, errors[:4])
        self.assertEqual(shape, (ROOT / "RECON/SHAPE.TSV").read_text())

    def test_symbol_families(self):
        for identifier in (
            "OVL00",
            "RES00_0EF6",
            "G7341b",
            "TA17L0N3823_TE17_TStr12",
            "O000",
            "O000_0384",
            "g_1111",
            "a_6",
            "U000F",
            "P000F_001F",
            "b0002",
            "mCAFE",
            "V_17C0l",
            "iLA",
            "L_0ACw",
            "L0A31",
            "Q1_0",
        ):
            self.assertTrue(
                OLD.search(identifier) or STACK.fullmatch(identifier), identifier
            )
        for comment in (
            "{ was OldName }",
            "; 1A2B:3456",
            "{ original }",
            "{ decompiled }",
            "; NOTE: hold",
            "{ rule 12 }",
        ):
            self.assertRegex(comment, BANNED)

    def test_inline_labels(self):
        source = (
            "  asm\n    jz @01AB\n    jmp @0A50\n  @01AB: inc ax\n  @0A50:\n  end;\n"
        )
        result = style.inline_labels(source)
        self.assertNotRegex(result, r"@[0-9]")
        labels = re.findall(r"@(\w+)", result)
        self.assertEqual(len(set(labels)), 2)
        self.assertEqual(labels[:2], labels[2:])

    def test_shared_globals(self):
        with (ROOT / "RECON/SYMBOLS.TSV").open() as f:
            names = {
                row["old"]: row["pascal"] for row in csv.DictReader(f, delimiter="\t")
            }
        with (ROOT / "RECON/GLOBAL_MAP.TSV").open() as f:
            for row in csv.DictReader(f, delimiter="\t"):
                old = row["3.00"]
                if old:
                    self.assertEqual(names[old], row["pascal"], old)

    def test_named_routines(self):
        layout = json.loads((ROOT / "src/manifest.json").read_text())
        with (ROOT / "RECON/PROC_MATCH.TSV").open() as f:
            names = list(csv.DictReader(f, delimiter="\t"))
        version = "3.00"
        named = {
            name: (unit, rec[0])
            for unit, d in layout["units"].items()
            for name, rec in d["routines"].items()
        }
        self.assertEqual(len(named), 2448)
        named.update({name: tuple(pair) for name, pair in layout["imports"].items()})
        for row in names:
            if row[version]:
                self.assertEqual(
                    named[row["pascal"]], (row["unit"], int(row[version][-4:], 16)), row
                )
        for u, entries in layout["link"]["entries"].items():
            self.assertLessEqual(set(entries), layout["units"][u]["routines"].keys())


if __name__ == "__main__":
    unittest.main()
