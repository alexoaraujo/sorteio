import unittest
from tools.vb6_global_connection_execute_lifecycle_audit import resolve_frame_origin,parse_source_blocks

class GlobalConnectionExecuteAuditTests(unittest.TestCase):
 def test_resolves_two_level_global_slot_def_use(self):
  rows=[
   {"mnemonic":"mov","operands":"dword ptr [ebp - 0x210], 0x4dc0a8","raw":"00401000 mov [ebp-210],4dc0a8"},
   {"mnemonic":"mov","operands":"ecx, dword ptr [ebp - 0x210]","raw":"00401006 mov ecx,[ebp-210]"},
   {"mnemonic":"mov","operands":"edx, dword ptr [ecx]","raw":"0040100C mov edx,[ecx]"},
   {"mnemonic":"mov","operands":"dword ptr [ebp - 0x1a0], edx","raw":"0040100E mov [ebp-1a0],edx"},
   {"mnemonic":"mov","operands":"eax, dword ptr [ebp - 0x1a0]","raw":"00401014 mov eax,[ebp-1a0]"},
  ]
  r=resolve_frame_origin(rows,5,-0x1a0)
  self.assertEqual(r["kind"],"GLOBAL_OBJECT")
  self.assertEqual(r["global_slot"],"0x004DC0A8")
  self.assertEqual(len(r["chain"]),4)

 def test_source_block_address_after_apostrophe(self):
  _,by_call,_=parse_source_blocks("Public Sub tmrHora_Timer() '4B7C50\nloc_004B889D: Unknown_VTable_Call[ecx+40h]\nEnd Sub")
  self.assertEqual(by_call[0x004B889D]["procedure_start_va"],0x004B7C50)

if __name__=="__main__":unittest.main()
