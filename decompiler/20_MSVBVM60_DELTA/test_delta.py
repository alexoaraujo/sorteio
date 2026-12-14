import os,pathlib,tempfile,unittest
from unittest.mock import patch
import delta
class DeltaTests(unittest.TestCase):
    def test_duplicate(self):
        with self.assertRaises(ValueError): delta.rows(b"rva\tname\na\tx\na\ty\n")
    def test_removed(self):
        with self.assertRaisesRegex(ValueError,"removed"): delta.plan({"a":"x"},{})
    def test_renamed(self):
        with self.assertRaisesRegex(ValueError,"renamed"): delta.plan({"a":"x"},{"a":{"name":"y"}})
    def test_manifest(self):
        with tempfile.TemporaryDirectory() as t,patch.dict(os.environ,{"GITHUB_SHA":"fixture"}):
            p=pathlib.Path(t);(p/"x").write_text("x");delta.seal(p,"plan");delta.verify(p,"plan")
            (p/"x").write_text("y")
            with self.assertRaises(ValueError): delta.verify(p,"plan")
if __name__=="__main__": unittest.main()
