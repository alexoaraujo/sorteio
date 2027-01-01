import unittest
from tools.vb6_status_branch_continuation_audit import audit
class ContinuationTests(unittest.TestCase):
 def test_correlates_branch_target_and_followup_vtable_call(self):
  s="401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n401006: 85 c0 test eax,eax\n401008: db e2 fnclex\n40100a: 7d 10 jge 0x40101c\n40101c: 50 push eax\n40101d: 8b 08 mov ecx,DWORD PTR [eax]\n40101f: ff 51 08 call DWORD PTR [ecx+0x8]\n"
  c=audit(s)["correlations"][0];self.assertEqual(c["branch_target_instruction"].split()[0],"40101c:");self.assertEqual(c["continuation_indirect_calls"][0]["slot_offset"],"0x8");self.assertEqual(c["continuation_indirect_calls"][0]["preceding_pushes_in_window"][0]["operand"],"eax")
 def test_no_correlation_for_missing_branch_target(self):
  s="401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n401006: 85 c0 test eax,eax\n401008: 7d 10 jge 0x40101c\n"
  self.assertEqual(audit(s)["correlations"][0]["continuation_indirect_calls"],[])
 def test_ignores_non_target_source_slot(self):
  self.assertEqual(audit("401000: ff 92 08 00 00 00 call DWORD PTR [edx+0x8]")["source_callsite_count"],0)
 def test_follows_other_conditional_branch_target(self):
  s="401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n401006: 85 c0 test eax,eax\n401008: 75 10 jne 0x40101a\n40101a: ff 51 08 call DWORD PTR [ecx+0x8]\n"
  self.assertEqual(audit(s)["correlations"][0]["continuation_indirect_calls"][0]["slot_offset"],"0x8")
 def test_does_not_infer_semantics(self):
  self.assertIn("do not establish destructor", " ".join(audit("401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]")["limitations"]))
if __name__=="__main__":unittest.main()
