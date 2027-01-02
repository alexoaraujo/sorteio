import unittest
from types import SimpleNamespace
from tools.vb6_global_bstr_commandtext_writer_audit import find_global_bstr_store
def I(a,m,o=""):return SimpleNamespace(address=a,mnemonic=m,op_str=o)
class GlobalBstrWriterTests(unittest.TestCase):
 def test_traces_strcat_return_through_strmove_to_global(self):
  ins=[I(1,"call","dword ptr [0x401084]"),I(2,"mov","edx, eax"),I(3,"mov","ecx, 0x4dc094"),I(4,"call","dword ptr [0x401358]"),I(5,"mov","eax, dword ptr [0x4dc094]"),I(6,"push","eax"),I(7,"push","esi"),I(8,"call","dword ptr [esi + 0x40]")]
  r=find_global_bstr_store(ins,8,{0x401084:"__vbaStrCat",0x401358:"__vbaStrMove"})
  self.assertEqual(r["producer_helper"],"__vbaStrCat")
  self.assertEqual(r["store_va"],"0x00000004")
  self.assertEqual(r["global_slot"],"0x004DC094")
 def test_rejects_missing_final_store(self):
  ins=[I(1,"mov","eax, dword ptr [0x4dc094]"),I(2,"push","eax"),I(3,"push","esi"),I(4,"call","dword ptr [esi + 0x40]")]
  with self.assertRaisesRegex(ValueError,"no __vbaStrMove write"):
   find_global_bstr_store(ins,4,{})
if __name__=="__main__":unittest.main()
