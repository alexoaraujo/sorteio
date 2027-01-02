import unittest
from tools.vb6_err_object_reraise_audit import audit

ASM="""004D051C: FF 15 DC 12 40 00 call dword ptr [0x4012dc]
004D0527: FF 15 FC 10 40 00 call dword ptr [0x4010fc]
004D0533: C7 45 80 04 00 02 80 mov dword ptr [ebp - 0x80], 0x80020004
004D053A: C7 45 78 0A 00 00 00 mov dword ptr [ebp - 0x88], 0xa
004D0544: C7 45 90 04 00 02 80 mov dword ptr [ebp - 0x70], 0x80020004
004D054B: C7 45 88 0A 00 00 00 mov dword ptr [ebp - 0x78], 0xa
004D0552: C7 45 A0 04 00 02 80 mov dword ptr [ebp - 0x60], 0x80020004
004D0559: C7 45 98 0A 00 00 00 mov dword ptr [ebp - 0x68], 0xa
004D0560: C7 45 B0 04 00 02 80 mov dword ptr [ebp - 0x50], 0x80020004
004D0567: C7 45 A8 0A 00 00 00 mov dword ptr [ebp - 0x58], 0xa
004D056E: FF 15 DC 12 40 00 call dword ptr [0x4012dc]
004D0579: FF 15 FC 10 40 00 call dword ptr [0x4010fc]
004D0585: 8D 95 34 FF FF FF lea edx, [ebp - 0xcc]
004D058B: 52 push edx
004D059B: FF 51 1C call dword ptr [ecx + 0x1c]
004D05AF: 6A 1C push 0x1c
004D05B1: 68 D4 88 41 00 push 0x4188d4
004D05C4: FF 15 A8 10 40 00 call dword ptr [0x4010a8]
004D05EF: 8B 85 34 FF FF FF mov eax, dword ptr [ebp - 0xcc]
004D05F5: 50 push eax
004D0605: FF 52 44 call dword ptr [edx + 0x44]
004D0619: 6A 44 push 0x44
004D061B: 68 D4 88 41 00 push 0x4188d4
004D062E: FF 15 A8 10 40 00 call dword ptr [0x4010a8]
"""
EVIDENCE={"typelib":{"library_guid":"000204ef-0000-0000-c000-000000000046","name":"Visual Basic for Applications","version":"6.0"},
"interface":{"name":"_ErrObject","iid":"a4c466b8-499f-101b-bb78-00aa00383cbb","members":[
 {"name":"Number","vtable_offset":"0x001C","invkind":"PROPERTYGET","parameters":[{"type":"ByRef I4"}]},
 {"name":"Raise","vtable_offset":"0x0044","invkind":"FUNC","parameters":[{"name":"Number","type":"I4","flags":["IN"]},{"name":"Source","flags":["IN","OPTIONAL"]},{"name":"Description","flags":["IN","OPTIONAL"]},{"name":"HelpFile","flags":["IN","OPTIONAL"]},{"name":"HelpContext","flags":["IN","OPTIONAL"]}]}]},
"registry":{"default_value":"_ErrObject"}}
IID="a4c466b8-499f-101b-bb78-00aa00383cbb"

class ErrObjectAuditTests(unittest.TestCase):
 def test_maps_number_and_reraise_to_vba6_typelib(self):
  r=audit(ASM,EVIDENCE,IID)
  self.assertEqual(r["status"],"ERR_OBJECT_NUMBER_RERAISE_CONFIRMED")
  self.assertEqual(r["number_getter"]["member"],"Err.Number")
  self.assertEqual(r["raise_call"]["member"],"Err.Raise")
  self.assertEqual(r["raise_call"]["arguments"]["Number"],"[EBP-0xCC]")
  self.assertEqual(r["ado_callsite_reconciliation"]["still_unclassified"],9)
  self.assertTrue(all(r["checks"].values()))

 def test_rejects_raise_slot_or_missing_optional_arguments(self):
  bad=ASM.replace("call dword ptr [edx + 0x44]","call dword ptr [edx + 0x48]").replace("0x80020004","0x80020005",1)
  r=audit(bad,EVIDENCE,IID)
  self.assertNotEqual(r["status"],"ERR_OBJECT_NUMBER_RERAISE_CONFIRMED")
  self.assertFalse(r["checks"]["err_raise_call_matches_typelib"])
  self.assertFalse(r["checks"]["four_optional_raise_args_are_missing"])

if __name__=="__main__":unittest.main()
