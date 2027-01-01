import unittest
from tools.vb6_tag_bit_lifecycle_audit import audit

SAMPLE = """
  4da98e: 83 e0 01 and eax,0x1
  4da991: 89 45 fc mov DWORD PTR [ebp-0x4],eax
  4da994: 83 e6 fe and esi,0xfffffffe
  4da998: 89 75 08 mov DWORD PTR [ebp+0x8],esi
  4da9a3: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]
  4da9a9: 85 c0 test eax,eax
  4da9ad: 7d 12 jge 0x4da9c1
  4da9af: 68 b8 02 00 00 push 0x2b8
  4da9b4: 68 7c 2b 42 00 push 0x422b7c
  4da9b9: 56 push esi
  4da9ba: 50 push eax
  4da9bb: ff 15 a8 10 40 00 call DWORD PTR ds:0x4010a8
  4da9c1: c7 45 fc 00 00 00 00 mov DWORD PTR [ebp-0x4],0x0
  4da9c8: 8b 45 08 mov eax,DWORD PTR [ebp+0x8]
  4da9ce: ff 51 08 call DWORD PTR [ecx+0x8]
"""

class TagBitLifecycleTests(unittest.TestCase):
    def test_complete_join_and_flag_clear(self):
        r=audit(SAMPLE)
        self.assertEqual(r["status"],"CONTROL_FLOW_AND_FLAG_LIFECYCLE_CONFIRMED")
        self.assertTrue(all(r["checks"].values()))
        self.assertTrue(r["error_path_sequence_present"])

    def test_wrong_branch_target_rejected(self):
        r=audit(SAMPLE.replace("jge 0x4da9c1","jge 0x4da9c0"))
        self.assertFalse(r["checks"]["conditional_branch"])

    def test_missing_flag_clear_rejected(self):
        r=audit(SAMPLE.replace("mov DWORD PTR [ebp-0x4],0x0","mov DWORD PTR [ebp-0x4],0x1"))
        self.assertFalse(r["checks"]["join_clears_local"])

    def test_missing_error_helper_rejected(self):
        r=audit(SAMPLE.replace("4da9bb: ff 15 a8 10 40 00 call DWORD PTR ds:0x4010a8",""))
        self.assertFalse(r["error_path_sequence_present"])

    def test_target_call_mismatch_rejected(self):
        r=audit(SAMPLE.replace("[edx+0x2b8]","[edx+0x2b4]"))
        self.assertFalse(r["checks"]["call_target"])

if __name__=="__main__": unittest.main()
