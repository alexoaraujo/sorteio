import unittest
from tools.vb6_recordset_receiver_method_map import audit

SLOTS=[("0x2c","ActiveConnection","PROPERTYPUT"),("0xf0","CursorLocation","PROPERTYPUT"),
 ("0x4c","CursorType","PROPERTYPUT"),("0x5c","LockType","PROPERTYPUT"),
 ("0x70","Source","PROPERTYPUT"),("0xa0","Open","FUNC"),
 ("0x2c","ActiveConnection","PROPERTYPUT"),("0x54","Fields","PROPERTYGET")]
NATIVE={"constructed_object_calls":[
 {"call_va":f"{0x4CFE7B+i*0x100:08X}","vtable_byte_offset":slot,
  "receiver_frame_slot":"-0xe4","this_argument_frame_slot":"-0xe4","same_frame_object":True,
  **({"ado_interface":"Recordset15","ado_member":"Open"} if method=="Open" else {})}
 for i,(slot,method,_) in enumerate(SLOTS)]}
TYPELIB={"typeinfos":[{"iid":"0000050e-0000-0010-8000-00aa006d2ea4","name":"Recordset15_Deprecated",
 "members":[{"vtable_offset":slot,"name":name,"invkind":kind,"parameters":[]} for slot,name,kind in SLOTS[:6]+[SLOTS[7]]]}]}

class RecordsetReceiverMethodMapTests(unittest.TestCase):
 def test_maps_all_eight_calls_by_same_receiver_and_typelib_slot(self):
  r=audit(NATIVE,TYPELIB)
  self.assertEqual(r["status"],"RECORDSET15_METHOD_MAP_COMPLETED")
  self.assertEqual(r["constructed_object_call_count"],8)
  self.assertEqual(r["mapped_call_count"],8)
  self.assertEqual(r["exact_ado_callsite_xref_count"],1)
  self.assertEqual(r["method_counts"],{"ActiveConnection":2,"CursorLocation":1,"CursorType":1,"LockType":1,"Source":1,"Open":1,"Fields":1})

 def test_rejects_call_with_other_receiver_slot(self):
  n={"constructed_object_calls":[dict(x) for x in NATIVE["constructed_object_calls"]]}
  n["constructed_object_calls"][0]["receiver_frame_slot"]="-0xd4"
  r=audit(n,TYPELIB)
  self.assertEqual(r["status"],"RECORDSET15_METHOD_MAP_INCOMPLETE")
  self.assertEqual(r["unresolved_call_count"],1)

if __name__=="__main__": unittest.main()
