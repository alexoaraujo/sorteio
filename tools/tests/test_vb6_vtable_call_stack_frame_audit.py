import unittest
from tools.vb6_vtable_call_stack_frame_audit import audit
class CallStackFrameTests(unittest.TestCase):
 def test_reports_push_and_indirect_slot_call(self):
  s="401000: 56 push esi\n401001: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n"
  r=audit(s); self.assertEqual(r["callsite_count"],1); self.assertEqual(r["callsites"][0]["preceding_pushes"][0]["operand"],"esi")
 def test_reports_frame_pointer_store(self):
  s="401000: 89 75 08 mov DWORD PTR [ebp+0x8],esi\n401006: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n"
  self.assertEqual(len(audit(s)["callsites"][0]["frame_pointer_stores"]),1)
 def test_reports_receiver_dereference(self):
  s="401000: 8b 16 mov edx,DWORD PTR [esi]\n401002: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n"
  self.assertEqual(len(audit(s)["callsites"][0]["receiver_dereferences"]),1)
 def test_ignores_other_vtable_slots(self):
  self.assertEqual(audit("401000: ff 92 04 00 00 00 call DWORD PTR [edx+0x4]")["callsite_count"],0)
 def test_reports_post_call_eax_test(self):
  s="401000: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]\n401006: 85 c0 test eax,eax\n"
  self.assertEqual(len(audit(s)["callsites"][0]["post_call_eax_tests"]),1)
if __name__=="__main__": unittest.main()
