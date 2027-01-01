import unittest
from tools.vb6_tag_bit_cross_register_audit import audit

class CrossRegisterTagBitTests(unittest.TestCase):
    def test_tracks_explicit_copy_to_source_normalization_and_call(self):
        text="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e6 fe and esi,0xfffffffe
  401008: 56 push esi
  401009: ff 10 call DWORD PTR [eax]
"""
        r=audit(text)
        self.assertEqual(r["candidate_count"],1)
        self.assertEqual(r["candidate_with_nearby_call_count"],1)
        self.assertEqual(r["candidates"][0]["normalization_register"],"ESI")
        self.assertEqual(r["candidates"][0]["provenance"]["kind"],"copied_source")

    def test_rejects_unrelated_register(self):
        text="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e7 fe and edi,0xfffffffe
"""
        self.assertEqual(audit(text)["candidate_count"],0)

    def test_rejects_missing_copy_provenance(self):
        text="""  401000: 83 e0 01 and eax,0x1
  401003: 83 e6 fe and esi,0xfffffffe
"""
        self.assertEqual(audit(text)["candidate_count"],0)

    def test_rejects_copy_outside_lookback(self):
        text="""  401000: 89 f0 mov eax,esi
"""+"".join(f"  {0x401003+n:06x}: 90 nop\\n" for n in range(9))+"""  401020: 83 e0 01 and eax,0x1
  401023: 83 e6 fe and esi,0xfffffffe
"""
        self.assertEqual(audit(text,provenance_window=4)["candidate_count"],0)

    def test_no_candidate_without_normalization_or_call(self):
        text="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 90 nop
"""
        self.assertEqual(audit(text)["candidate_count"],0)

if __name__=="__main__": unittest.main()
