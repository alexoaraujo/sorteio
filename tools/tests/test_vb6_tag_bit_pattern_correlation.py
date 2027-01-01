import unittest
from tools.vb6_tag_bit_pattern_correlation import audit

SAMPLE = """
  401000: 83 e0 01 and eax,0x1
  401003: 89 45 fc mov DWORD PTR [ebp-0x4],eax
  401006: 83 e0 fe and eax,0xfffffffe
  401009: 50 push eax
  40100a: ff 10 call DWORD PTR [eax]
  401020: 83 e1 01 and ecx,0x1
  401023: 83 e1 fe and ecx,0xfffffffe
  401026: 90 nop
"""

class TagBitPatternCorrelationTests(unittest.TestCase):
    def test_detects_same_register_and_nearby_call(self):
        r=audit(SAMPLE)
        self.assertEqual(r["candidate_count"],2)
        self.assertEqual(r["candidate_with_nearby_call_count"],1)
        self.assertEqual(r["candidates"][0]["register"],"EAX")
        self.assertEqual(r["candidates"][0]["nearby_calls"][0]["va"],"0040100A")

    def test_rejects_register_mismatch(self):
        r=audit(SAMPLE.replace("and eax,0xfffffffe","and edx,0xfffffffe"))
        self.assertEqual(r["candidate_count"],1)
        self.assertEqual(r["candidates"][0]["register"],"ECX")

    def test_rejects_missing_normalization(self):
        r=audit(SAMPLE.replace("and eax,0xfffffffe","and eax,0xfffffffc"))
        self.assertEqual(r["candidate_count"],1)
        self.assertEqual(r["candidates"][0]["capture_va"],"00401020")

    def test_nearby_call_window_is_bounded(self):
        text="  401000: 83 e0 01 and eax,0x1\n  401003: 83 e0 fe and eax,0xfffffffe\n"+"".join(f"  {0x401006+i:06x}: 90 nop\n" for i in range(9))+"  401020: ff 10 call DWORD PTR [eax]\n"
        r=audit(text,call_window=4)
        self.assertEqual(r["candidate_count"],1)
        self.assertEqual(r["candidate_with_nearby_call_count"],0)

if __name__=="__main__": unittest.main()
