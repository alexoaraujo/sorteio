import unittest
from tools.vb6_vtable_receiver_provenance import trace

SAMPLE = """
  4da989: 8b 75 08 mov esi,DWORD PTR [ebp+0x8]
  4da9a0: 8b 16 mov edx,DWORD PTR [esi]
  4da9a2: 56 push esi
  4da9a3: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]
  4da9a9: 85 c0 test eax,eax
  4da9ab: db e2 fnclex
  4da9ad: 7d 12 jge 0x4da9c1
  4da9e4: c2 04 00 ret 0x4
"""

class ReceiverProvenanceTests(unittest.TestCase):
    def test_complete_chain(self):
        report=trace(SAMPLE)
        self.assertEqual(report["status"],"PROVEN_INSTRUCTION_CHAIN")
        self.assertTrue(all(report["checks"].values()))
        self.assertEqual(report["register_chain"],["[EBP+0x8] -> ESI","[ESI] -> EDX","[EDX+0x2B8] -> indirect call"])

    def test_missing_origin_is_incomplete(self):
        report=trace(SAMPLE.replace("mov esi,DWORD PTR [ebp+0x8]","mov esi,ebx"))
        self.assertEqual(report["status"],"INCOMPLETE_OR_MISMATCHED_EVIDENCE")
        self.assertFalse(report["checks"]["esi_from_first_stack_argument"])

    def test_wrong_call_offset_is_rejected(self):
        report=trace(SAMPLE.replace("[edx+0x2b8]","[edx+0x2b4]"))
        self.assertFalse(report["checks"]["receiver_call"])

    def test_missing_push_is_rejected(self):
        report=trace(SAMPLE.replace("56 push esi",""))
        self.assertFalse(report["checks"]["esi_pushed_before_call"])

    def test_other_target_does_not_silently_match(self):
        report=trace(SAMPLE,"004DA9A4")
        self.assertFalse(report["checks"]["receiver_call"])

if __name__=="__main__": unittest.main()
