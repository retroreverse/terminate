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


class ReleaseTest(unittest.TestCase):
    def test_installer_fingerprints(self):
        with (ROOT / "RECON/ARCHIVES.tsv").open() as f:
            targets = {r["version"]: r for r in csv.DictReader(f, delimiter="\t")}
        for version, (_, _, digest) in release.ARCHIVES.items():
            self.assertEqual(digest, targets[version]["release_sha256"])
            self.assertNotEqual(digest, targets[version]["installed_sha256"])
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
        names = [u["name"].upper() for u in reversed(layout["units"])]
        self.assertEqual(calls, names + names)
        self.assertEqual(text.count(" HEADER\r\n"), len(names))

    def test_tpc_search_limit(self):
        import subprocess
        from unittest.mock import patch
        import tpc

        def run(args, **kwargs):
            if args[0] == tpc.EMU:
                return subprocess.CompletedProcess(
                    args, 1, b"", b"Too many find-first DTA areas opened"
                )
            self.assertEqual(args[0], "dosbox-staging")
            conf = Path(args[-1]).read_text()
            self.assertIn("TPC.EXE /GD /L TERMMAIN.PAS > TPC.LOG", conf)
            self.assertFalse((folder / "TPC.LOG").exists())
            (folder / "TPC.LOG").write_bytes(b"Error 7")

        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            (folder / "TPC.LOG").write_bytes(b"old success")
            with patch.object(tpc, "prep", return_value=folder), patch.object(
                tpc.subprocess, "run", side_effect=run
            ):
                self.assertEqual(tpc.compile(folder, "TERMMAIN.PAS", ("/GD", "/L")), "Error 7")

    def test_source(self):
        errors, shape = audit(ROOT / "src")
        self.assertFalse(errors, errors[:4])
        self.assertEqual(shape, (ROOT / "RECON/SHAPE.TSV").read_text())

    def test_symbol_families(self):
        for identifier in (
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

    def test_named_routines(self):
        layout = json.loads((ROOT / "src/manifest.json").read_text())
        with (ROOT / "RECON/PROC_MATCH.TSV").open() as f:
            names = list(csv.DictReader(f, delimiter="\t"))
        version = "1.50" if "routines" in layout["units"][0] else "1.41"
        for unit in layout["units"]:
            name = unit["name"]
            text = (ROOT / "src" / (name.upper() + ".PAS")).read_bytes().decode("cp437")
            for row in names:
                if row["unit"] != name or not row[version]:
                    continue
                if row["evidence"] == "assembler entry":
                    continue
                if "routines" in unit:
                    self.assertEqual(
                        unit["routines"].get(row["pascal"]),
                        int(row[version][-4:], 16),
                        row,
                    )
                self.assertIsNotNone(
                    re.search(
                        r"\b(?:procedure|function)\s+" + row["pascal"] + r"\b",
                        text,
                        re.I,
                    ),
                    row,
                )


if __name__ == "__main__":
    unittest.main()
