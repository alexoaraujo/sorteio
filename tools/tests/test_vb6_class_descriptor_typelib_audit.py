import struct,unittest,uuid
from tools.vb6_class_descriptor_typelib_audit import audit_descriptor

BASE=0x400000
DESC=0x0041A6EC
CLSID_VA=BASE+0x200
IID_VA=BASE+0x220
OPAQUE_VA=BASE+0x240
CLSID="00000535-0000-0010-8000-00aa006d2ea4"
IID="00000556-0000-0010-8000-00aa006d2ea4"
REC15="0000050e-0000-0010-8000-00aa006d2ea4"
TYPELIB={"source_binary":{"sha256":"test","machine":"0x014C"},
 "registry_observation":{"key":"HKCR\\CLSID\\{00000535-0000-0010-8000-00AA006D2EA4}","default_value":"ADODB.Recordset","ProgID":"ADODB.Recordset.6.0","VersionIndependentProgID":"ADODB.Recordset"},
 "typeinfos":[
  {"name":"Recordset","iid":CLSID,"flags":"0x00000006","function_count_declared":0},
  {"name":"_Recordset_Deprecated","iid":IID,"flags":"0x000011D0","function_count_declared":1},
  {"name":"Recordset15_Deprecated","iid":REC15,"members":[{"name":"Open","vtable_offset":"0x00A0"}]}
 ]}
XREF="call_va,interface,member,slot,status\n004D0108,Recordset15,Open,000000A0,exact\n"
NATIVE={"constructor_chain":{"descriptor":"0x0041A6EC","constructor_call_va":"004CFDC6","constructor_import":"__vbaNew","temporary_to_object_local":{"object_frame_slot":"-0xE4"}},
 "constructed_object_calls":[{"call_va":"004D0108"}],
 "all_indirect_calls":[{"call_va":"004D0108","receiver_frame_slot":"-0xe4","same_frame_object":True}],
 "object_cleanup":{"status":"OBJECT_AND_TEMPORARY_CLEANUP_CONFIRMED","object_frame_slot":"-0xE4","cleanup_import":"__vbaFreeObj","object_cleanup_call_va":"004D0704"}}

def fixture():
 data=bytearray(0x400)
 struct.pack_into("<III",data,0x104,CLSID_VA,IID_VA,OPAQUE_VA)
 data[0x200:0x210]=uuid.UUID(CLSID).bytes_le
 data[0x220:0x230]=uuid.UUID(IID).bytes_le
 def to_offset(va): return va-BASE
 return bytes(data),to_offset

class ClassDescriptorTypeLibTests(unittest.TestCase):
 def test_confirms_recordset_coclass_and_native_receiver(self):
  data,mapper=fixture()
  r=audit_descriptor(data,BASE,0x100,DESC,mapper,TYPELIB,XREF,NATIVE)
  self.assertEqual(r["status"],"CLASS_DESCRIPTOR_CLSID_CONFIRMED")
  self.assertEqual(r["resolved_coclass"]["ProgID"],"ADODB.Recordset")
  self.assertEqual(r["recordset15_contract"]["Open_vtable_offset"],"0x00A0")
  self.assertTrue(all(r["checks"].values()))

 def test_rejects_wrong_clsid_pointer(self):
  data,mapper=fixture()
  b=bytearray(data); b[0x200:0x210]=uuid.UUID("00000507-0000-0010-8000-00aa006d2ea4").bytes_le
  r=audit_descriptor(bytes(b),BASE,0x100,DESC,mapper,TYPELIB,XREF,NATIVE)
  self.assertNotEqual(r["status"],"CLASS_DESCRIPTOR_CLSID_CONFIRMED")

 def test_rejects_slot_or_receiver_mismatch(self):
  data,mapper=fixture()
  bad_xref=XREF.replace("000000A0","00000090")
  r=audit_descriptor(data,BASE,0x100,DESC,mapper,TYPELIB,bad_xref,NATIVE)
  self.assertNotEqual(r["status"],"CLASS_DESCRIPTOR_CLSID_CONFIRMED")

if __name__=="__main__": unittest.main()
