import unittest
from tools.vb6_rodadas_builder_vtable_slot_scan import ANCHORS
class RodadasBuilderVtableSlotScanTests(unittest.TestCase):
 def test_two_anchors_imply_base_700(self):
  self.assertEqual({offset-index*4 for index,offset in ANCHORS.items()},{0x700})
 def test_anchor_indices(self):
  self.assertEqual(ANCHORS,{33:0x784,37:0x794})
 def test_eight_slot_span(self):
  self.assertEqual([0x700+i*4 for i in range(31,39)],[0x77c,0x780,0x784,0x788,0x78c,0x790,0x794,0x798])
if __name__=='__main__':unittest.main()
