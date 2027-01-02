import unittest
from tools.vb6_connection15_execute_argument_proof_audit import build_report
class ExecuteArgumentProofTests(unittest.TestCase):
 def test_receiver_proof_is_not_misreported_as_sql_argument_proof(self):
  src=["Public Sub Demo() '401000","loc_00401011: x = \"UPDATE T SET A =\""]
  x=["call_va,interface,member"] ; d=["call_va,receiver_origin,receiver_frame_slot,def_use_chain"]
  for i in range(17):
   va=0x401020+i*0x10
   src.append(f"loc_{va:08X}: Unknown_VTable_Call[eax+40h]")
   x.append(f"{va:08X},Connection15,Execute")
   d.append(f"0x{va:08X},GLOBAL_OBJECT,-0x20,receiver-chain")
  src.append("End Sub")
  r=build_report("\n".join(src),"\n".join(x),"\n".join(d))
  self.assertEqual(r["counts"]["global_receiver_proven"],17)
  self.assertEqual(r["counts"]["sql_argument_physically_proven"],0)
  self.assertEqual(r["calls"][0]["argument_proof"],"NOT_ESTABLISHED_FROM_AVAILABLE_RECEIVER_DEFUSE")
 def test_rejects_missing_calls(self):
  with self.assertRaisesRegex(ValueError,"expected 17"):
   build_report("","call_va,interface,member","call_va,receiver_origin")
if __name__=="__main__": unittest.main()
