import unittest
from tools.vb6_ado_connection_recordset_fields_audit import audit

ASM = """004CFDF6: 83 3D A8 C0 4D 00 00 cmp dword ptr [0x4dc0a8], 0
004CFDFF: 68 A8 C0 4D 00 push 0x4dc0a8
004CFE04: 68 54 96 41 00 push 0x419654
004CFE09: FF 15 9C 12 40 00 call dword ptr [0x40129c]
004CFE0F: C7 85 00 FF FF FF A8 C0 4D 00 mov dword ptr [ebp - 0x100], 0x4dc0a8
004CFE25: 8B 8D 00 FF FF FF mov ecx, dword ptr [ebp - 0x100]
004CFE2B: 8B 11 mov edx, dword ptr [ecx]
004CFE2D: 89 95 70 FF FF FF mov dword ptr [ebp - 0x90], edx
004CFE33: C7 85 68 FF FF FF 09 00 00 00 mov dword ptr [ebp - 0x98], 9
004CFE7B: FF 51 2C call dword ptr [ecx + 0x2c]
004CFED0: 6A 03 push 3
004CFED4: FF 80 F0 00 00 00 call dword ptr [eax + 0xf0]
004CFF2F: 6A 01 push 1
004CFF33: FF 50 4C call dword ptr [eax + 0x4c]
004CFF88: 6A 04 push 4
004CFF8C: FF 50 5C call dword ptr [eax + 0x5c]
004CFFDF: FF 15 24 10 40 00 call dword ptr [0x401024]
004CFFF1: FF 15 84 10 40 00 call dword ptr [0x401084]
004CFFFC: FF 15 58 13 40 00 call dword ptr [0x401358]
004D0012: FF 50 70 call dword ptr [eax + 0x70]
004D006D: C7 85 60 FF FF FF 04 00 02 80 mov dword ptr [ebp - 0xa0], 0x80020004
004D0077: C7 85 58 FF FF FF 0A 00 00 00 mov dword ptr [ebp - 0xa8], 0xa
004D0081: C7 85 70 FF FF FF 04 00 02 80 mov dword ptr [ebp - 0x90], 0x80020004
004D008B: C7 85 68 FF FF FF 0A 00 00 00 mov dword ptr [ebp - 0x98], 0xa
004D0095: 6A FF push -1
004D0097: 6A FF push -1
004D0099: 6A FF push -1
004D0108: FF 90 A0 00 00 00 call dword ptr [eax + 0xa0]
004D0156: C7 45 B0 00 00 00 00 mov dword ptr [ebp - 0x50], 0
004D015D: C7 45 A8 09 00 00 00 mov dword ptr [ebp - 0x58], 9
004D0196: FF 52 2C call dword ptr [edx + 0x2c]
004D01FA: FF 51 54 call dword ptr [ecx + 0x54]
004D023E: 89 85 2C FF FF FF mov dword ptr [ebp - 0xd4], eax
004D0244: C7 85 70 FF FF FF 18 DA 41 00 mov dword ptr [ebp - 0x90], 0x41da18
004D024E: C7 85 68 FF FF FF 08 00 00 00 mov dword ptr [ebp - 0x98], 8
004D029A: FF 50 28 call dword ptr [eax + 0x28]
004D02DE: 89 8D 24 FF FF FF mov dword ptr [ebp - 0xdc], ecx
004D02F7: FF 51 34 call dword ptr [ecx + 0x34]
004D033C: FF 15 E8 12 40 00 call dword ptr [0x4012e8]
004D0345: 89 41 7C mov dword ptr [ecx + 0x7c], eax
004D036E: 83 79 7C 0A cmp dword ptr [ecx + 0x7c], 0xa
004D0377: 83 7A 7C 0B cmp dword ptr [edx + 0x7c], 0xb
"""
EVIDENCE={"registry_observations":[{"clsid":"00000514-0000-0010-8000-00aa006d2ea4","default_value":"ADODB.Connection"},{"clsid":"00000535-0000-0010-8000-00aa006d2ea4","default_value":"ADODB.Recordset"}],
"typeinfos":[{"name":"Recordset15_Deprecated","members":[{"name":"Fields","vtable_offset":"0x0054","invkind":"PROPERTYGET"}]},{"name":"Fields15_Deprecated","members":[{"name":"Item","vtable_offset":"0x0028","invkind":"PROPERTYGET"}]},{"name":"Field20_Deprecated","members":[{"name":"Value","vtable_offset":"0x0034","invkind":"PROPERTYGET"}]}],
"iat_imports":{"0x0040129C":"__vbaNew2","0x00401024":"__vbaStrI4","0x00401084":"__vbaStrCat","0x00401358":"__vbaStrMove","0x004012E8":"__vbaI4Var"}}
METHOD_MAP={"status":"RECORDSET15_METHOD_MAP_COMPLETED","mapped_call_count":8,"method_counts":{"ActiveConnection":2,"CursorLocation":1,"CursorType":1,"LockType":1,"Source":1,"Open":1,"Fields":1}}
FACTS={"connection_descriptor":{"clsid":"00000514-0000-0010-8000-00aa006d2ea4","interface_iid":"00000550-0000-0010-8000-00aa006d2ea4"},
"recordset_descriptor":{"clsid":"00000535-0000-0010-8000-00aa006d2ea4"},
"global_connection":{"initial_dword":0,"section":".data"},"sql_prefix":"Select StatusRodada From Rodadas Where ID_Rodada = ","field_name":"StatusRodada"}

class AdoConnectionRecordsetFieldsTests(unittest.TestCase):
 def test_confirms_connection_query_disconnect_and_field_value_chain(self):
  r=audit(ASM,EVIDENCE,METHOD_MAP,FACTS)
  self.assertEqual(r["status"],"ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED")
  self.assertEqual(r["connection"]["progid"],"ADODB.Connection")
  self.assertEqual(r["recordset"]["progid"],"ADODB.Recordset")
  self.assertEqual(r["recordset"]["configuration"]["CursorLocation"]["constant"],"adUseClient")
  self.assertEqual(r["recordset"]["configuration"]["CursorType"]["constant"],"adOpenKeyset")
  self.assertEqual(r["recordset"]["configuration"]["LockType"]["constant"],"adLockBatchOptimistic")
  self.assertEqual(r["recordset_disconnect"]["pdispVal"],0)
  self.assertEqual(r["field_read"]["fields_item"]["index"],"StatusRodada")
  self.assertTrue(all(r["checks"].values()))

 def test_rejects_missing_connection_creation_or_nothing_reset(self):
  bad=ASM.replace("push 0x419654","push 0x419655").replace("mov dword ptr [ebp - 0x50], 0","mov dword ptr [ebp - 0x50], 1")
  r=audit(bad,EVIDENCE,METHOD_MAP,FACTS)
  self.assertNotEqual(r["status"],"ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED")
  self.assertFalse(r["checks"]["connection_is_lazily_constructed"])
  self.assertFalse(r["checks"]["activeconnection_is_reset_to_nothing"])

if __name__=="__main__":unittest.main()
