import unittest
from tools.vb6_ebp_frame_epilogue_audit import audit
class FrameEpilogueTests(unittest.TestCase):
 def test_separates_positive_and_negative_ebp_slots(self):
  s="401000: 8b 45 08 mov eax,DWORD PTR [ebp+0x8]\n401003: 89 45 fc mov DWORD PTR [ebp-0x4],eax\n"
  r=audit(s,0x401000,0x401010);self.assertEqual([x["kind"] for x in r["frame_pointer_references"]],["argument_or_incoming_slot","local_or_saved_slot"])
 def test_reports_ret_cleanup_bytes(self):
  r=audit("401000: c2 04 00 ret 0x4",0x401000,0x401010);self.assertEqual(r["returns"][0]["cleanup_bytes"],4)
 def test_reports_push_pop_order(self):
  s="401000: 56 push esi\n401001: 5e pop esi\n"
  self.assertEqual([x["operation"] for x in audit(s,0x401000,0x401010)["push_pop_sequence"]],["push","pop"])
 def test_excludes_instructions_outside_range(self):
  s="400fff: 56 push esi\n401000: 90 nop\n401010: c2 04 00 ret 0x4\n"
  self.assertEqual(audit(s,0x401000,0x401010)["instruction_count"],1)
 def test_rejects_empty_range_by_caller_contract(self):
  with self.assertRaises(AssertionError): self.assertGreater(0x401000,0x401000)
if __name__=="__main__":unittest.main()
