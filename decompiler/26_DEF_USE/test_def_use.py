import unittest
from def_use import State, decoder
def trace(hexbytes):
    s=State();return [e for i in decoder().disasm(bytes.fromhex(hexbytes),0x1000) if (e:=s.step(i))]
class DefUseTests(unittest.TestCase):
    def test_register_memory_push(self):
        e=trace("b8f30300008945fc8b4dfc51ffd2")[-1]
        self.assertEqual(e[1]["pushes_latest_first"][0]["constant"],0x3f3)
    def test_store_and_receiver(self):
        self.assertEqual(trace("b888ae02668906")[0][1]["value"]["constant"],0x6602ae88)
        e=trace("8b4d0cff75f88b016a2dff5030")[-1]
        self.assertIn("load32",e[1]["target"]["expression"])
        self.assertEqual(e[1]["pushes_latest_first"][0]["constant"],0x2d)
    def test_barrier(self):
        e=trace("b8f3030000eb0050ffd2")[-1]
        self.assertIsNone(e[1]["pushes_latest_first"][0]["constant"])
    def test_alias_invalidation(self):
        e=trace("c745fcf303000089168b4dfc51ffd2")[-1]
        self.assertIsNone(e[1]["pushes_latest_first"][0]["constant"])
if __name__=="__main__":unittest.main()
