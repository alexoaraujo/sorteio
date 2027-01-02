import unittest
from types import SimpleNamespace
from tools.vb6_connection15_execute_commandtext_defuse_audit import analyze_callsite
def I(addr,mn,op=""): return SimpleNamespace(address=addr,mnemonic=mn,op_str=op)
class CommandTextDefUseTests(unittest.TestCase):
 def test_global_pointer_slot_is_commandtext(self):
  ins=[I(1,"call","dword ptr [0x401310]"),I(2,"push","edx"),I(3,"push","-1"),I(4,"push","eax"),I(5,"mov","ecx, dword ptr [0x4dc094]"),I(6,"push","ecx"),I(7,"push","esi"),I(8,"call","dword ptr [esi + 0x40]")]
  r=analyze_callsite(ins,8,{0x401310:"__vbaFreeVarg"})
  self.assertEqual(r["command_text_origin"]["origin"],"GLOBAL_POINTER_SLOT")
  self.assertEqual(r["command_text_origin"]["source_va"],"0x004DC094")
  self.assertEqual(r["stack_pushes"][-1]["role"],"command_text_bstr")
  self.assertEqual(r["proof"],"NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE")
 def test_helper_return_is_traced(self):
  ins=[I(10,"call","dword ptr [0x401358]"),I(11,"push","eax"),I(12,"push","esi"),I(13,"call","dword ptr [esi + 0x40]")]
  r=analyze_callsite(ins,13,{0x401358:"__vbaStrMove"})
  self.assertEqual(r["command_text_origin"]["origin"],"HELPER_RETURN")
  self.assertEqual(r["command_text_origin"]["helper_iat_symbol"],"__vbaStrMove")
  self.assertEqual(r["proof"],"NATIVE_SINGLE_PUSH_CANDIDATE_OMITTED_ARGUMENTS_NOT_MODELED")
 def test_static_literal_is_traced(self):
  ins=[I(20,"call","dword ptr [0x401310]"),I(21,"push","0x421208"),I(22,"push","esi"),I(23,"call","dword ptr [esi + 0x40]")]
  r=analyze_callsite(ins,23,{})
  self.assertEqual(r["command_text_origin"]["origin"],"STATIC_POINTER_LITERAL")
  self.assertEqual(r["command_text_origin"]["source_va"],"0x00421208")
 def test_missing_this_push_rejected(self):
  with self.assertRaisesRegex(ValueError,"missing immediate this push"):
   analyze_callsite([I(1,"call","dword ptr [eax + 0x40]")],1,{})
if __name__=="__main__": unittest.main()
