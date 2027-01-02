import unittest
from tools.vb6_proc_15_37_caller_abi_audit import audit

CALLER={
 "004CDF14":{"mnemonic":"mov","operands":"ecx, dword ptr [eax + 0x70]"},
 "004CDF17":{"mnemonic":"mov","operands":"dword ptr [ebp - 0xb4], ecx"},
 "004CDF1D":{"mnemonic":"lea","operands":"edx, [ebp - 0x40]"},
 "004CDF20":{"mnemonic":"push","operands":"edx"},
 "004CDF21":{"mnemonic":"lea","operands":"eax, [ebp - 0xb4]"},
 "004CDF31":{"mnemonic":"call","operands":"dword ptr [edx + 0x7a4]"}}
TARGET={
 "004CFDB4":{"mnemonic":"mov","operands":"word ptr [ebp - 0x28], 0xffff"},
 "004D0345":{"mnemonic":"mov","operands":"dword ptr [ecx + 0x7c], eax"},
 "004D036E":{"mnemonic":"cmp","operands":"dword ptr [ecx + 0x7c], 0xa"},
 "004D0372":{"mnemonic":"jl","operands":"0x4d0381"},
 "004D0377":{"mnemonic":"cmp","operands":"dword ptr [edx + 0x7c], 0xb"},
 "004D037B":{"mnemonic":"jle","operands":"0x4d044d"},
 "004D0388":{"mnemonic":"call","operands":"dword ptr [0x401270]"},
 "004D0395":{"mnemonic":"call","operands":"dword ptr [0x401270]"},
 "004D0416":{"mnemonic":"push","operands":"0x40"},
 "004D041C":{"mnemonic":"call","operands":"dword ptr [0x4010f4]"},
 "004D0447":{"mnemonic":"mov","operands":"word ptr [ebp - 0x28], 0"},
 "004D046A":{"mnemonic":"mov","operands":"ax, word ptr [ebp - 0x28]"},
 "004D0475":{"mnemonic":"mov","operands":"dword ptr [ebp - 0x98], 0xb"},
 "004D0488":{"mnemonic":"call","operands":"dword ptr [0x401028]"},
 "004D0714":{"mnemonic":"mov","operands":"eax, dword ptr [ebp + 0x10]"},
 "004D072B":{"mnemonic":"mov","operands":"dword ptr [eax + 0xc], edx"},
 "004D072E":{"mnemonic":"xor","operands":"eax, eax"},
 "004D0740":{"mnemonic":"ret","operands":"0xc"}}
AUD945={"status":"ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED","conclusion":"Recordset.Fields.Item('StatusRodada').Value -> CLng -> Me+0x7C"}
STRINGS={"message":"Rodada não Iniciada ou Terminada !!!","title":"INFORMAR BOLA SORTEADA"}

class CallerAbiAuditTests(unittest.TestCase):
 def test_maps_id_status_gate_and_variant_boolean_return(self):
  r=audit(CALLER,TARGET,AUD945,STRINGS,"test-sha")
  self.assertEqual(r["status"],"CALLER_ABI_AND_ROUND_STATUS_SEMANTICS_CONFIRMED")
  self.assertEqual(r["parameters"][0]["name"],"ID_Rodada")
  self.assertEqual(r["form_members"][0]["offset"],"0x70")
  self.assertEqual(r["form_members"][1]["name"],"StatusRodada")
  self.assertEqual(r["status_gate"]["accepted_values"],[10,11])
  self.assertEqual(r["status_gate"]["return_on_invalid_status"],False)
  self.assertEqual(r["return_abi"]["vartype_name"],"VT_BOOL")
  self.assertTrue(all(r["checks"].values()))

 def test_rejects_wrong_member_offset_or_status_branch(self):
  c=dict(CALLER);c["004CDF14"]={"mnemonic":"mov","operands":"ecx, dword ptr [eax + 0x74]"}
  r=audit(c,TARGET,AUD945,STRINGS,"test-sha")
  self.assertNotEqual(r["status"],"CALLER_ABI_AND_ROUND_STATUS_SEMANTICS_CONFIRMED")
  self.assertFalse(r["checks"]["caller_reads_me_plus_70"])

if __name__=="__main__":unittest.main()
