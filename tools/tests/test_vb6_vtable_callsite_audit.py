import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


class VtableCallsiteAuditTests(unittest.TestCase):
    def test_finds_vtable_call_and_preserves_context_without_abi_claim(self):
        sample = """00490000: 50 push eax
00490001: 51 push ecx
00490002: ff 90 8c 03 00 00 call DWORD PTR [eax+0x38c]
00490008: 83 c4 10 add esp,0x10
0049000b: c3 ret
"""
        script = Path(__file__).resolve().parents[1] / "vb6_vtable_callsite_audit.py"
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            csv_path = root / "calls.csv"
            json_path = root / "calls.json"
            subprocess.run(
                [sys.executable, str(script), "--out-csv", str(csv_path), "--out-json", str(json_path)],
                input=sample, text=True, capture_output=True, check=True,
            )
            report = json.loads(json_path.read_text(encoding="utf-8"))
            self.assertEqual(report["candidate_call_count"], 1)
            self.assertEqual(report["candidate_calls"], ["00490002"])
            self.assertIn("ABI and cleanup not inferred", csv_path.read_text(encoding="utf-8"))


if __name__ == "__main__":
    unittest.main()
