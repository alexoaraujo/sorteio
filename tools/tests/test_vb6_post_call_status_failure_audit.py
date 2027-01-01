import unittest
from tools.vb6_post_call_status_failure_audit import audit
class PostCallStatusTests(unittest.TestCase):
 def test_detects_nonnegative_branch_and_error_pushes(self):
  s="401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n401006: 85 c0 test eax,eax\n401008: db e2 fnclex\n40100a: 7d 10 jge 0x40101c\n40100c: 68 b8 02 00 00 push 0x2b8\n401011: 56 push esi\n401012: ff 15 a8 10 40 00 call DWORD PTR ds:0x4010a8\n"
  c=audit(s)["callsites"][0];self.assertIn("nonnegative",c["branch_interpretation"]);self.assertEqual([x["kind"] for x in c["fallthrough_operations_after_branch"]],["push","push","call"])
 def test_rejects_flags_clobber_between_test_and_branch(self):
  s="401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n401006: 85 c0 test eax,eax\n401008: 83 c0 01 add eax,1\n40100b: 7d 10 jge 0x40101d\n"
  self.assertIsNone(audit(s)["callsites"][0]["conditional_branch"])
 def test_reports_other_condition_without_claiming_success(self):
  s="401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n401006: 85 c0 test eax,eax\n401008: 75 10 jne 0x40101a\n"
  c=audit(s)["callsites"][0];self.assertIn("inspect",c["branch_interpretation"])
 def test_ignores_different_slot(self):
  self.assertEqual(audit("401000: ff 92 04 00 00 00 call DWORD PTR [edx+0x4]")["callsite_count"],0)
 def test_requires_target_slot_call(self):
  self.assertEqual(audit("401000: 85 c0 test eax,eax")["callsite_count"],0)
if __name__=="__main__":unittest.main()
