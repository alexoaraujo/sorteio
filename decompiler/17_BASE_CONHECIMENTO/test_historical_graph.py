import unittest
from historical_graph import relative, normalize

class FakeImage:
    def rva(self,va):
        return va-0x400000 if 0x400000<=va<0x410000 else None
    def read(self,va,n):
        return bytes.fromhex("E8FB00000090")[:n]

class HistoricalGraphTests(unittest.TestCase):
    def test_relative(self):
        self.assertEqual(relative(bytes.fromhex("E8FB000000"),0x401000),
                         ("call",0x401100,bytes.fromhex("E8FB000000")))
        self.assertEqual(relative(bytes.fromhex("75FE"),0x401000)[:2],("conditional",0x401000))
        self.assertIsNone(relative(bytes.fromhex("FFD0"),0x401000))
    def test_verified(self):
        self.assertEqual(normalize(FakeImage(),{"va":"00401000","target":"00401100","bytes":"E8FB000000"})["status"],"relative_bytes_verified")
    def test_mismatch(self):
        self.assertEqual(normalize(FakeImage(),{"va":"00401000","target":"00401200"})["status"],"byte_or_target_disagreement")
    def test_indirect(self):
        self.assertEqual(normalize(FakeImage(),{"call_va":"00401000","target_va":"00401100","kind":"me_slot"})["status"],"historical_indirect_candidate")
if __name__=="__main__": unittest.main()
