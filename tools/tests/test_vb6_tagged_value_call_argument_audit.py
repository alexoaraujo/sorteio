import unittest
from tools.vb6_tagged_value_call_argument_audit import audit
class TaggedValueCallTests(unittest.TestCase):
 def test_tracks_normalized_value_push_and_call(self):
  s="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e6 fe and esi,0xfffffffe
  401008: 56 push esi
  401009: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]
"""
  r=audit(s);self.assertEqual(r["candidate_count"],1);self.assertEqual(r["explicit_push_call_pair_count"],1)
 def test_rejects_push_of_unrelated_register(self):
  s="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e6 fe and esi,0xfffffffe
  401008: 57 push edi
  401009: ff 10 call DWORD PTR [eax]
"""
  self.assertEqual(audit(s)["explicit_push_call_pair_count"],0)
 def test_requires_call_after_push(self):
  s="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e6 fe and esi,0xfffffffe
  401008: 56 push esi
  401009: 90 nop
  40100a: 90 nop
  40100b: 90 nop
  40100c: 90 nop
"""
  self.assertEqual(audit(s)["explicit_push_call_pair_count"],0)
 def test_stops_tracking_after_source_clobber(self):
  s="""  401000: 89 f0 mov eax,esi
  401002: 83 e0 01 and eax,0x1
  401005: 83 e6 fe and esi,0xfffffffe
  401008: 89 fe mov esi,edi
  40100a: 56 push esi
  40100b: ff 10 call DWORD PTR [eax]
"""
  self.assertEqual(audit(s)["explicit_push_call_pair_count"],0)
if __name__=="__main__":unittest.main()
