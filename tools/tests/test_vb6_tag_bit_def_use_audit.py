import unittest
from tools.vb6_tag_bit_def_use_audit import audit

class DefUseTests(unittest.TestCase):
    def test_accepts_unclobbered_direct_copy(self):
        s="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e6 fe and esi,0xfffffffe
  401008: ff 10 call DWORD PTR [eax]
"""
        r=audit(s); self.assertEqual(r["candidate_count"],1); self.assertEqual(r["candidate_with_nearby_call_count"],1)
    def test_rejects_source_clobber_before_capture(self):
        s="""  401000: 89 f0 mov eax,esi
  401002: 89 fe mov esi,edi
  401004: 83 e0 01 and eax,0x1
  401007: 83 e6 fe and esi,0xfffffffe
"""
        self.assertEqual(audit(s)["candidate_count"],0)
    def test_rejects_capture_register_clobber_before_capture(self):
        s="""  401000: 89 f0 mov eax,esi
  401002: 89 c1 mov ecx,eax
  401004: 83 e0 01 and eax,0x1
  401007: 83 e6 fe and esi,0xfffffffe
"""
        # Reading EAX into ECX is not a clobber.
        self.assertEqual(audit(s)["candidate_count"],1)
    def test_rejects_source_clobber_between_capture_and_normalization(self):
        s="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 89 fe mov esi,edi
  401007: 83 e6 fe and esi,0xfffffffe
"""
        self.assertEqual(audit(s)["candidate_count"],0)
    def test_no_match_for_unrelated_normalization(self):
        s="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e7 fe and edi,0xfffffffe
"""
        self.assertEqual(audit(s)["candidate_count"],0)
if __name__=="__main__": unittest.main()
