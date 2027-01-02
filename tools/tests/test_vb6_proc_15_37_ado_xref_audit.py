import unittest
from tools.vb6_proc_15_37_ado_xref_audit import audit

SRC = """Public Sub Proc_15_37_4CFD50
  loc_004CFDC6: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CFDE9: Set var_E4 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CFE7B: Unknown_VTable_Call[ecx+2Ch]
  loc_004CFED4: Unknown_VTable_Call[eax+000000F0h]
  loc_004CFF33: Unknown_VTable_Call[edx+4Ch]
  loc_004CFF8C: Unknown_VTable_Call[ecx+5Ch]
  loc_004D0012: Unknown_VTable_Call[edx+70h]
  loc_004D0108: Unknown_VTable_Call[eax+000000A0h]
  loc_004D0196: Unknown_VTable_Call[edx+2Ch]
  loc_004D01FA: Unknown_VTable_Call[edx+54h]
  loc_004D029A: Unknown_VTable_Call[eax+28h]
  loc_004D02F7: Unknown_VTable_Call[ecx+34h]
  loc_004D059B: Unknown_VTable_Call[ecx+1Ch]
  loc_004D0605: Unknown_VTable_Call[edx+44h]
  loc_004CFFDF: call __vbaStrI4(arg_C, "Select StatusRodada From Rodadas Where ID_Rodada =", var_E4)
End Sub
"""
XREF = """call_va,procedure,interface,member,slot,status
"004D0108","# frmSorteioRandomico.frm Proc_15_37_4CFD50 004CFD50","Recordset15","Open","000000A0","typelib_contract_join_not_physical_argument_proof"
"""

class ProcAuditTests(unittest.TestCase):
    def test_exact_ado_join_and_class_descriptor_candidate(self):
        r=audit(SRC,XREF)
        self.assertEqual(r["native_indirect_call_count"],12)
        self.assertEqual(r["ado_exact_match_count"],1)
        self.assertEqual(r["not_in_ado_113_callsite_catalog_count"],11)
        self.assertEqual(r["class_descriptor_values"],["0x0041A6EC"])
        self.assertEqual(r["ado_matches"][0]["interface"],"Recordset15")
        self.assertEqual(r["object_identity_assessment"]["candidate"],"ADODB.Recordset")
        self.assertEqual(r["object_identity_assessment"]["confidence"],"strong_candidate_not_confirmed")
        self.assertEqual(r["shared_descriptor_usage"]["reference_count"],2)
        self.assertEqual(r["shared_descriptor_usage"]["procedure_count"],1)
        self.assertEqual(r["shared_descriptor_usage"]["exact_ado_callsite_matches"],1)
        self.assertEqual(r["shared_descriptor_usage"]["descriptor"],"0x0041A6EC")
        self.assertEqual(r["other_class_descriptor_usage"],{})

    def test_rejects_slot_mismatch(self):
        bad=XREF.replace("000000A0","00000044")
        with self.assertRaises(ValueError): audit(SRC,bad)

    def test_does_not_promote_unmatched_call_to_non_ado(self):
        r=audit(SRC,XREF)
        self.assertIn("not proof", " ".join(r["limitations"]))

if __name__=="__main__": unittest.main()
