import unittest
from tools.vb6_proc_15_37_complete_callsite_map import audit

VAS=["004CFE7B","004CFED4","004CFF33","004CFF8C","004D0012","004D0108","004D0196","004D01FA","004D029A","004D02F7","004D059B","004D0605"]
SLOTS=["0x2c","0xf0","0x4c","0x5c","0x70","0xa0","0x2c","0x54","0x28","0x34","0x1c","0x44"]
def native_fixture():
 return {"all_indirect_calls":[{"call_va":va,"vtable_byte_offset":slot,"receiver_frame_slot":frame,"this_argument_frame_slot":frame,"same_frame_object":True}
  for va,slot,frame in zip(VAS,SLOTS,["-0xe4"]*8+["-0xd4","-0xdc","-0xd0","-0xd8"])]}
def recordset_fixture():
 names=["ActiveConnection","CursorLocation","CursorType","LockType","Source","Open","ActiveConnection","Fields"]
 offsets=["0x2c","0xf0","0x4c","0x5c","0x70","0xa0","0x2c","0x54"]
 return {"status":"RECORDSET15_METHOD_MAP_COMPLETED","recordset15_iid":"0000050e-0000-0010-8000-00aa006d2ea4",
 "calls_in_execution_order":[{"call_va":va,"vtable_byte_offset":slot,"member":name,"ado_exact_callsite_xref":va=="004D0108"}
  for va,slot,name in zip(VAS[:8],offsets,names)]}
def rs_typelib():
 return {"typeinfos":[{"name":"Recordset15_Deprecated","iid":"0000050e-0000-0010-8000-00aa006d2ea4","members":[
  {"name":n,"vtable_offset":s,"invkind":"PROPERTYPUT"} for n,s in [("ActiveConnection","0x2c"),("CursorLocation","0xf0"),("CursorType","0x4c"),("LockType","0x5c"),("Source","0x70")]]+
  [{"name":"Open","vtable_offset":"0xa0","invkind":"FUNC"},{"name":"Fields","vtable_offset":"0x54","invkind":"PROPERTYGET"}]}]}
def field_chain():
 return {"field_read":{"fields_item":{"va":"004D029A","slot":"0x28"},"field_value":{"va":"004D02F7","slot":"0x34"}},
 "checks":{"fields_getter_receiver_is_recordset":True,"item_result_becomes_field_receiver":True,"field_value_converts_to_long":True,"long_value_stored_on_me":True}}
def field_typelib():
 return {"typeinfos":[
  {"name":"Fields15_Deprecated","iid":"00000506-0000-0010-8000-00aa006d2ea4","members":[{"name":"Item","vtable_offset":"0x28","invkind":"PROPERTYGET"}]},
  {"name":"Field20_Deprecated","iid":"0000054c-0000-0010-8000-00aa006d2ea4","members":[{"name":"Value","vtable_offset":"0x34","invkind":"PROPERTYGET"}]}]}
def err_map():
 return {"status":"ERR_OBJECT_NUMBER_RERAISE_CONFIRMED","interface":{"iid":"a4c466b8-499f-101b-bb78-00aa00383cbb"},
 "number_getter":{"va":"004D059B","slot":"0x1C"},"raise_call":{"va":"004D0605","slot":"0x44"}}
def err_typelib():
 return {"interface":{"name":"_ErrObject","iid":"a4c466b8-499f-101b-bb78-00aa00383cbb","members":[
  {"name":"Number","vtable_offset":"0x001C"},{"name":"Raise","vtable_offset":"0x0044"}]}}
class CompleteCallsiteMapTests(unittest.TestCase):
 def test_classifies_all_twelve_calls(self):
  r=audit(native_fixture(),recordset_fixture(),rs_typelib(),field_chain(),field_typelib(),err_map(),err_typelib())
  self.assertEqual(r["status"],"ALL_12_CALLSITES_CLASSIFIED")
  self.assertEqual(r["classified_call_count"],12)
  self.assertEqual(r["unclassified_call_count"],0)
  self.assertEqual(r["category_counts"],{"ADO.Recordset15":8,"ADO.Fields15":1,"ADO.Field20":1,"VB6.ErrObject":2})
  self.assertEqual(r["exact_ado_callsite_catalog_join_count"],1)
  self.assertEqual(r["method_counts"]["Recordset15.ActiveConnection"],2)

 def test_detects_receiver_chain_mismatch(self):
  n=native_fixture();n["all_indirect_calls"][8]["this_argument_frame_slot"]="-0xe4"
  with self.assertRaises(ValueError):audit(n,recordset_fixture(),rs_typelib(),field_chain(),field_typelib(),err_map(),err_typelib())

 def test_reports_missing_callsite(self):
  n=native_fixture();n["all_indirect_calls"]=n["all_indirect_calls"][:-1]
  with self.assertRaises(ValueError):audit(n,recordset_fixture(),rs_typelib(),field_chain(),field_typelib(),err_map(),err_typelib())

if __name__=="__main__":unittest.main()
