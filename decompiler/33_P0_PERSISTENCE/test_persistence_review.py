import unittest
from persistence_review import classify
class Tests(unittest.TestCase):
    def test_binder(self):
        self.assertEqual(classify("call 0x4a11e0","independent_binder"),"historical_binder")
    def test_far_jump(self):
        self.assertEqual(classify("ljmp 0x4d5:0xac3420b8","recordset_id"),"non_argument_far_jump")
    def test_far_return(self):
        self.assertEqual(classify("retf 0x4f7","id"),"non_argument_far_return")
    def test_other_call(self):
        self.assertEqual(classify("call 0x4a11e0","id"),"unresolved_operand")
if __name__=="__main__":unittest.main()
