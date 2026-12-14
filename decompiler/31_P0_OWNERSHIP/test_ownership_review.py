import unittest
from ownership_review import cfg,successors,inside
class Tests(unittest.TestCase):
    def test_cold_conditional(self):
        i=next(cfg.decoder().disasm(bytes.fromhex("0f853f450100"),0x66008130))
        self.assertEqual(successors(i),([0x6601c675,0x66008136],None))
    def test_ret(self):
        i=next(cfg.decoder().disasm(bytes.fromhex("c20400"),0x660996e8))
        self.assertEqual(successors(i),([],None))
    def test_indirect_jump(self):
        i=next(cfg.decoder().disasm(bytes.fromhex("ffe0"),0x1000))
        self.assertEqual(successors(i),([],"indirect_jump"))
    def test_disjoint_ranges(self):
        self.assertTrue(inside(0x6601c675,[(0x6600811e,0x66008b00),(0x6601c600,0x6601d000)]))
        self.assertFalse(inside(0x66010000,[(0x6600811e,0x66008b00),(0x6601c600,0x6601d000)]))
if __name__=="__main__":unittest.main()
