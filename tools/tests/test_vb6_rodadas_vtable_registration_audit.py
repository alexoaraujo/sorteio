import unittest
from tools.vb6_rodadas_vtable_registration_audit import METHODS,VTABLE_BASE,VTABLE_ENTRY_COUNT
class RodadasVtableRegistrationTests(unittest.TestCase):
 def test_eight_consecutive_vtable_slots(self):
  self.assertEqual([x[1] for x in METHODS],list(range(31,39)))
 def test_vtable_entry_addresses(self):
  self.assertEqual(VTABLE_BASE+31*4,0x415D7C)
  self.assertEqual(VTABLE_BASE+38*4,0x415D98)
 def test_all_eight_targets_have_dedicated_jmp_stubs(self):
  self.assertEqual(len({x[2] for x in METHODS}),8)
  self.assertEqual(VTABLE_ENTRY_COUNT,53)
if __name__=='__main__':unittest.main()
