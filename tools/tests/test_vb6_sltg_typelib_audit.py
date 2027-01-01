import csv
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


class SltgTypelibAuditTests(unittest.TestCase):
    def test_extracts_vtblpos_38c_from_winedump_output(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            if os.name == "nt":
                fake = root / "winedump-stable.cmd"
                fake.write_text(
                    "@echo off\r\n"
                    "echo TypeInfo 0 {\r\n"
                    "echo FuncRecord 0 {\r\n"
                    "echo vtblpos = 038ch\r\n"
                    "echo VtableOffset = 0040h\r\n",
                    encoding="utf-8",
                )
            else:
                fake = root / "winedump-stable"
                fake.write_text(
                    "#!/bin/sh\n"
                    "echo 'TypeInfo 0 {'\n"
                    "echo 'FuncRecord 0 {'\n"
                    "echo 'vtblpos = 038ch'\n"
                    "echo 'VtableOffset = 0040h'\n",
                    encoding="utf-8",
                )
                fake.chmod(0o755)
            source = root / "sample.sltg"
            source.write_bytes(b"SLTG")
            output = root / "out"
            script = Path(__file__).resolve().parents[1] / "vb6_sltg_typelib_audit.py"
            subprocess.run(
                [sys.executable, str(script), "--winedump", str(fake),
                 "--input", str(source), "--out-dir", str(output)],
                check=True, capture_output=True, text=True,
            )
            report = json.loads((output / "sltg-vtable-audit.json").read_text(encoding="utf-8"))
            self.assertEqual(report["total_vtblpos_records"], 1)
            self.assertEqual(report["total_vtable_offset_records"], 1)
            self.assertEqual(report["total_offset_0x38c_matches"], 1)
            self.assertEqual(report["offset_0x38c_matches"][0]["vtblpos_hex"], "0x38C")
            self.assertEqual(report["inputs"][0]["max_vtable_offset_hex"], "0x40")
            with (output / "sltg-vtblpos-records.csv").open(newline="", encoding="utf-8") as stream:
                records = list(csv.DictReader(stream))
            self.assertEqual(len(records), 2)
            self.assertEqual(records[0]["vtblpos_hex"], "0x38C")
            self.assertEqual(records[0]["typeinfo_index"], "0")
            self.assertEqual(records[0]["function_index"], "0")
            self.assertEqual(records[1]["field_name"], "vtableoffset")


if __name__ == "__main__":
    unittest.main()
