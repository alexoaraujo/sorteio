import unittest
from tools.vb6_rodadas_builder_vtable_slot_scan import OBSERVED
class RodadasBuilderVtableSlotScanTests(unittest.TestCase):
 def test_only_two_offsets_are_anchored(self):self.assertEqual(OBSERVED,{33:0x784,37:0x794})
 def test_only_observed_indices_are_mapped(self):
  self.assertEqual(set(OBSERVED),{33,37})
 def test_six_other_slots_remain_unmapped(self):
  self.assertEqual(set(range(31,39))-set(OBSERVED),{31,32,34,35,36,38})
if __name__=='__main__':unittest.main()
