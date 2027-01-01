import unittest
from tools.vb6_fs_frame_chain_audit import audit
class FsFrameTests(unittest.TestCase):
 def test_detects_fs_and_selected_ebp_slot(self):
  s="401000: 64 a1 00 00 00 00 mov eax,DWORD PTR fs:0x0\n401006: 89 45 ec mov DWORD PTR [ebp-0x14],eax\n"
  r=audit(s,0x401000,0x401010);self.assertEqual(r["event_count"],2);self.assertEqual(r["events"][0]["fs_offset"],"0x0");self.assertEqual(r["events"][1]["ebp_slot"],-20)
 def test_ignores_untracked_ebp_slot(self):
  s="401000: 89 45 fc mov DWORD PTR [ebp-0x4],eax"
  self.assertEqual(audit(s,0x401000,0x401010)["event_count"],0)
 def test_ignores_out_of_range_fs_reference(self):
  s="400fff: 64 a1 00 00 00 00 mov eax,DWORD PTR fs:0x0"
  self.assertEqual(audit(s,0x401000,0x401010)["event_count"],0)
 def test_reports_fs_write(self):
  s="401000: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx"
  self.assertEqual(audit(s,0x401000,0x401010)["events"][0]["fs_offset"],"0x0")
 def test_limits_are_explicit(self):
  self.assertIn("not a full SEH-chain reconstruction"," ".join(audit("401000: 90 nop",0x401000,0x401010)["limitations"]))
if __name__=="__main__":unittest.main()
