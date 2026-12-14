import os,pathlib,tempfile,unittest
from unittest.mock import patch
import resume
class GateTests(unittest.TestCase):
    def test_unknown(self):
        with self.assertRaisesRegex(ValueError,"unknown state"):
            resume.candidates([{"rva":"1","status":"mystery"}],[])
    def test_missing_pseudocode(self):
        with self.assertRaisesRegex(ValueError,"pseudocode set"):
            resume.candidates([{"rva":"1","status":"candidate"}],[])
    def test_extra_pseudocode(self):
        with self.assertRaises(ValueError):
            resume.candidates([{"rva":"1","status":"unavailable"}],["pseudocode/1.c"])
    def test_duplicate(self):
        with self.assertRaisesRegex(ValueError,"duplicate"):
            resume.entries([{"rva":"a"},{"rva":"a"}])
    def test_manifest_binding(self):
        with tempfile.TemporaryDirectory() as t,patch.dict(os.environ,{"GITHUB_SHA":"fixture"}):
            p=pathlib.Path(t)
            (p/"x").write_text("evidence")
            resume.seal(p,"baseline")
            resume.verify(p,"baseline")
            with self.assertRaises(ValueError): resume.verify(p,"analysis")
            (p/"x").write_text("changed")
            with self.assertRaises(ValueError): resume.verify(p,"baseline")
    def test_retry_status(self):
        with tempfile.TemporaryDirectory() as t,patch.dict(os.environ,{"GITHUB_SHA":"fixture"}):
            p=pathlib.Path(t)
            (p/"result.tsv").write_text("rva\tstatus\nfd05d\tunknown\n")
            resume.seal(p,"retry-fd05d")
            with self.assertRaisesRegex(ValueError,"unknown"): resume.validate_retry(p,"fd05d")
if __name__=="__main__": unittest.main()
