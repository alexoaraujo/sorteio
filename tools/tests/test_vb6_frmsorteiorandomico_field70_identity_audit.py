import unittest
from tools.vb6_frmsorteiorandomico_field70_identity_audit import validate_thunk_targets
class FormFieldIdentityTests(unittest.TestCase):
 def test_requires_all_methods_and_known_form_anchor(self):
  r=validate_thunk_targets([0x4b8c80,0x4c1b80,0x4c31c0],[0x4c1b80,0x4c31c0],0x4b8c80)
  self.assertTrue(r["all_required_methods_present"])
  self.assertEqual(r["required_method_count"],2)
 def test_rejects_missing_builder_method(self):
  with self.assertRaisesRegex(ValueError,"required methods missing"):
   validate_thunk_targets([0x4b8c80],[0x4c1b80],0x4b8c80)
 def test_rejects_missing_form_anchor(self):
  with self.assertRaisesRegex(ValueError,"known form method anchor"):
   validate_thunk_targets([0x4c1b80],[0x4c1b80],0x4b8c80)
if __name__=="__main__":unittest.main()
