import unittest
from types import SimpleNamespace
from tools.vb6_variant_concat_commandtext_audit import analyze_variant_chain
def I(a,m,o=""):return SimpleNamespace(address=a,mnemonic=m,op_str=o)
class VariantConcatCommandTextTests(unittest.TestCase):
 def test_two_varcat_stages_feed_bstr_and_global_slot(self):
  ins=[I(1,"lea","edx, [ebp - 0xdc]"),I(2,"push","edx"),I(3,"lea","eax, [ebp - 0xcc]"),I(4,"push","eax"),I(5,"lea","ecx, [ebp - 0xec]"),I(6,"push","ecx"),I(7,"call","dword ptr [0x40126c]"),I(8,"push","eax"),I(9,"lea","edx, [ebp - 0x13c]"),I(10,"push","edx"),I(11,"lea","eax, [ebp - 0xfc]"),I(12,"push","eax"),I(13,"call","dword ptr [0x40126c]"),I(14,"push","eax"),I(15,"call","dword ptr [0x401040]"),I(16,"mov","edx, eax"),I(17,"mov","ecx, 0x4dc094"),I(18,"call","dword ptr [0x401358]")]
  r=analyze_variant_chain(ins,{})
  self.assertEqual(r["first_variant_concat_va"],"0x00000007")
  self.assertEqual(r["second_variant_concat_va"],"0x0000000D")
  self.assertEqual(r["global_bstr_store_helper"],"__vbaStrMove")
  self.assertEqual(r["global_bstr_slot"],"0x004DC094")
 def test_rejects_missing_variant_chain(self):
  with self.assertRaisesRegex(ValueError,"expected two"):
   analyze_variant_chain([I(1,"call","dword ptr [0x401358]")],{})
if __name__=="__main__":unittest.main()
