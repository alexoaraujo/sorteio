import unittest
from tools.vb6_vtable_tagged_argument_audit import audit

SAMPLE = """
  4da989: 8b 75 08 mov esi,DWORD PTR [ebp+0x8]
  4da98c: 8b c6 mov eax,esi
  4da98e: 83 e0 01 and eax,0x1
  4da991: 89 45 fc mov DWORD PTR [ebp-0x4],eax
  4da994: 83 e6 fe and esi,0xfffffffe
  4da997: 56 push esi
  4da998: 89 75 08 mov DWORD PTR [ebp+0x8],esi
  4da99b: 8b 0e mov ecx,DWORD PTR [esi]
  4da99d: ff 51 04 call DWORD PTR [ecx+0x4]
  4da9a0: 8b 16 mov edx,DWORD PTR [esi]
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
  4da9cb: 50 push eax
  4da9cc: 8b 08 mov ecx,DWORD PTR [eax]
  4da9ce: ff 51 08 call DWORD PTR [ecx+0x8]
"""

class TaggedArgumentAuditTests(unittest.TestCase):
    def test_full_sequence(self):
        r=audit(SAMPLE)
        self.assertEqual(r["status"],"INSTRUCTION_SEQUENCE_CONFIRMED")
        self.assertTrue(all(r["checks"].values()))
        self.assertEqual([x["vtable_offset"] for x in r["adjacent_indirect_calls"]],["0x4","0x2B8","0x8"])

    def test_low_bit_normalization_mismatch(self):
        r=audit(SAMPLE.replace("and esi,0xfffffffe","and esi,0xfffffffc"))
        self.assertFalse(r["checks"]["clear_low_bit_from_esi"])
        self.assertEqual(r["status"],"INCOMPLETE_OR_MISMATCHED_EVIDENCE")

    def test_target_slot_mismatch(self):
        r=audit(SAMPLE.replace("[edx+0x2b8]","[edx+0x2b4]"))
        self.assertFalse(r["checks"]["target_call"])

    def test_missing_error_path_argument(self):
        r=audit(SAMPLE.replace("4da9b4: 68 7c 2b 42 00 push 0x422b7c",""))
        self.assertFalse(r["checks"]["error_push_descriptor"])

    def test_trailing_slot_mismatch(self):
        r=audit(SAMPLE.replace("[ecx+0x8]","[ecx+0xc]"))
        self.assertFalse(r["checks"]["trailing_slot_0x8"])

if __name__=="__main__": unittest.main()
