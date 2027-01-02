import unittest
from types import SimpleNamespace
from tools.vb6_me_field70_commandtext_audit import find_member_conversion
def I(a,m,o=""):return SimpleNamespace(address=a,mnemonic=m,op_str=o)
class MeField70CommandTextTests(unittest.TestCase):
 def test_traces_me_field_to_integer_bstr_and_concat(self):
  ins=[I(1,"mov","edx, dword ptr [ebp + 8]"),I(2,"mov","eax, dword ptr [edx + 0x70]"),I(3,"push","eax"),I(4,"call","dword ptr [0x401024]"),I(5,"mov","edx, eax"),I(6,"lea","ecx, [ebp - 0xbc]"),I(7,"call","dword ptr [0x401358]"),I(8,"call","dword ptr [0x401084]")]
  r=find_member_conversion(ins,8,{0x401024:"__vbaStrI4",0x401358:"__vbaStrMove",0x401084:"__vbaStrCat"})
  self.assertEqual(r["field_offset"],"0x70")
  self.assertEqual(r["semantic_candidate"],"ID_Rodada")
  self.assertEqual(r["integer_to_bstr_helper_va"],"0x00000004")
  self.assertEqual(r["concat_consuming_converted_bstr_helper"],"__vbaStrCat")
 def test_rejects_missing_me_field_load(self):
  ins=[I(1,"push","eax"),I(2,"call","dword ptr [0x401024]"),I(3,"call","dword ptr [0x401358]"),I(4,"call","dword ptr [0x401084]")]
  with self.assertRaisesRegex(ValueError,"no Me\\+0x70"):
   find_member_conversion(ins,4,{})
if __name__=="__main__":unittest.main()
