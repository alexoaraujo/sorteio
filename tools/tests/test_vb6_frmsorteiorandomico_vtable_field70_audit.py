import unittest
from tools.vb6_frmsorteiorandomico_vtable_field70_audit import validate_shared_methods
class VtableField70Tests(unittest.TestCase):
 def test_shared_direct_jmp_entries_confirm_method_membership(self):
  entries=[{"target_va":"0x004B8C80","entry_kind":"DIRECT_JMP","index":21},{"target_va":"0x004B3B00","entry_kind":"DIRECT_JMP","index":14},{"target_va":"0x004C1B80","entry_kind":"DIRECT_JMP","index":31}]
  r=validate_shared_methods(entries,[0x4c1b80],[0x4b8c80,0x4b3b00])
  self.assertEqual(r[0x4c1b80]["entry_kind"],"DIRECT_JMP")
 def test_rejects_missing_method(self):
  with self.assertRaisesRegex(ValueError,"methods absent"):
   validate_shared_methods([{"target_va":"0x004B8C80","entry_kind":"DIRECT_JMP"}],[0x4c1b80],[0x4b8c80])
 def test_rejects_non_direct_method_entry(self):
  with self.assertRaisesRegex(ValueError,"not a direct-jump"):
   validate_shared_methods([{"target_va":"0x004B8C80","entry_kind":"THIS_ADJUSTOR_THUNK"}],[],[0x4b8c80])
if __name__=="__main__":unittest.main()
