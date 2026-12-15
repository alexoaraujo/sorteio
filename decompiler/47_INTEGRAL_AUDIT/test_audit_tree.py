import hashlib
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import audit_tree as a


class InspectTests(unittest.TestCase):
    def test_json(self):
        self.assertEqual(a.inspect("x.json", b'{"a":1}', set()), [])
        self.assertIn("duplicate_json_key", a.inspect("x.json", b'{"a":1,"a":2}', set()))
        self.assertIn("invalid_json", a.inspect("x.json", b'{"a":NaN}', set()))

    def test_python(self):
        self.assertEqual(a.inspect("x.py", b"# coding: utf-8\nx = 1\n", set()), [])
        self.assertIn("invalid_python_ast", a.inspect("x.py", b"def x(:", set()))

    def test_csv(self):
        self.assertEqual(a.inspect("x.csv", b"a,b\n1,2\n", set()), [])
        self.assertIn("csv_variable_row_width_review", a.inspect("x.csv", b"a,b\n1,2,3\n", set()))

    def test_vbp(self):
        raw = b"Form=Form1.frm\nModule=Foo; ..\\Foo.bas\n"
        self.assertEqual(a.inspect("decompiler/sub/p.vbp", raw,
                                   {"decompiler/sub/form1.frm", "decompiler/foo.bas"}), [])
        self.assertIn("vbp_missing_source_review", a.inspect("decompiler/sub/p.vbp", raw, set()))

    def test_binary_empty(self):
        self.assertEqual(a.inspect("x.dll", b"MZ", set()), [])
        self.assertIn("non_mz_binary_candidate", a.inspect("x.dll", b"bad", set()))
        self.assertIn("empty_file", a.inspect("x.bas", b"", set()))

    def test_git_readonly_duplicate_identity(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            def git(*args):
                return subprocess.check_output(["git", "-C", temp, *args], stderr=subprocess.DEVNULL)
            git("init", "-q")
            (root / "decompiler").mkdir()
            for name in ("a.json", "b.json"):
                (root / "decompiler" / name).write_bytes(b'{"x":1}')
            git("add", "decompiler")
            git("-c", "user.name=Test", "-c", "user.email=test@example.invalid", "commit", "-qm", "fixture")
            with patch.object(a, "git", git):
                report = a.audit("HEAD")
            self.assertEqual(report["files"], 2)
            self.assertEqual(report["unique_objects"], 1)
            self.assertEqual(report["duplicate_extra_paths"], 1)
            self.assertEqual(report["issues"], {})
            self.assertEqual(report["entries"][0]["sha256"], hashlib.sha256(b'{"x":1}').hexdigest())
            self.assertFalse(report["semantic_equivalence_certified"])


if __name__ == "__main__":
    unittest.main()
