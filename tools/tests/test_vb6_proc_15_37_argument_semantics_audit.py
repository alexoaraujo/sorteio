import unittest
from tools.vb6_proc_15_37_argument_semantics_audit import audit

ADO={"status":"ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED",
 "connection":{"global_slot":"0x004DC0A8"},
 "recordset":{"configuration":{"CursorLocation":{"value":3,"constant":"adUseClient"},"CursorType":{"value":1,"constant":"adOpenKeyset"},"LockType":{"value":4,"constant":"adLockBatchOptimistic"},
  "Open":{"Source":"Missing","ActiveConnection":"Missing","CursorType":-1,"LockType":-1,"Options":-1}}},
 "query_source":{"bstr":"Select StatusRodada From Rodadas Where ID_Rodada = ","argument":"arg_C formatted by __vbaStrI4"},
 "recordset_disconnect":{"variant_type":"VT_DISPATCH (9)","pdispVal":0},
 "field_read":{"fields_item":{"index":"StatusRodada"},"conversion":{"destination":"Me+0x7C"}}}
CALLER={"status":"CALLER_ABI_AND_ROUND_STATUS_SEMANTICS_CONFIRMED",
 "parameters":[{"name":"ID_Rodada"}],"form_members":[{"name":"ID_Rodada","offset":"0x70"},{"name":"StatusRodada","offset":"0x7C"}],
 "signature_assessment":{"corrected_declaration":"Public Function Proc_15_37_4CFD50(ByRef ID_Rodada As Long) As Variant"},
 "status_gate":{"accepted_values":[10,11],"return_on_invalid_status":False},"return_abi":{"vartype_name":"VT_BOOL"}}
ERR={"status":"ERR_OBJECT_NUMBER_RERAISE_CONFIRMED","number_getter":{"out_local":"[EBP-0xCC]"},"raise_call":{"arguments":{"Number":"[EBP-0xCC]"}}}
MAP={"status":"ALL_12_CALLSITES_CLASSIFIED","classified_call_count":12}
def enum(n,iid,constants):return {"name":n,"iid":iid,"constants":[{"name":k,"value":v,"flags":f} for k,v,f in constants]}
ENUM={"typelib":{"name":"Microsoft ActiveX Data Objects 6.1 Library","guid":"B691E011-1797-432E-907A-4D8C69339129","major":6,"minor":1},
 "source_binary":{"sha256":"test-sha"},
 "enum_typeinfos":[
 enum("CursorLocationEnum","x",[("adUseClient",3,0),("adUseClientBatch",3,64)]),
 enum("CursorTypeEnum","x",[("adOpenUnspecified",-1,64),("adOpenKeyset",1,0)]),
 enum("LockTypeEnum","x",[("adLockUnspecified",-1,64),("adLockBatchOptimistic",4,0)]),
 enum("CommandTypeEnum","x",[("adCmdUnspecified",-1,64)])]}

class ArgumentSemanticsTests(unittest.TestCase):
 def test_validates_native_values_against_typelib_constants(self):
  r=audit(ADO,CALLER,ERR,MAP,ENUM)
  self.assertEqual(r["status"],"ALL_12_ARGUMENT_FORMS_RECONCILED")
  self.assertEqual(len(r["argument_map"]),12)
  self.assertEqual(r["enum_validation"]["CursorLocation"]["native_value"],3)
  self.assertEqual(r["enum_validation"]["CursorLocation"]["restricted_alias"]["flags"],64)
  self.assertEqual(r["enum_validation"]["CursorType"]["constant"],"adOpenKeyset")
  self.assertEqual(r["enum_validation"]["LockType"]["constant"],"adLockBatchOptimistic")
  self.assertEqual(r["enum_validation"]["Open"]["Options"]["constant"],"adCmdUnspecified")

 def test_rejects_wrong_enum_value(self):
  bad=dict(ADO);bad["recordset"]={"configuration":dict(ADO["recordset"]["configuration"])}
  bad["recordset"]["configuration"]["CursorType"]={"value":3}
  r=audit(bad,CALLER,ERR,MAP,ENUM)
  self.assertNotEqual(r["status"],"ALL_12_ARGUMENT_FORMS_RECONCILED")
  self.assertFalse(r["checks"]["cursortype_matches_adopenkeyset"])

if __name__=="__main__":unittest.main()
