import unittest
from com_dsx_graph import slot_call
class TestSlot(unittest.TestCase):
    def test_slots(self):
        self.assertEqual(slot_call(bytes.fromhex("FF90FC060000")),0x6fc)
        self.assertEqual(slot_call(bytes.fromhex("FF5128")),0x28)
        self.assertEqual(slot_call(bytes.fromhex("FF10")),0)
        self.assertIsNone(slot_call(bytes.fromhex("FF15D4114000")))
        self.assertIsNone(slot_call(bytes.fromhex("FFD0")))
        self.assertIsNone(slot_call(bytes.fromhex("FF90FC")))
if __name__=="__main__": unittest.main()
