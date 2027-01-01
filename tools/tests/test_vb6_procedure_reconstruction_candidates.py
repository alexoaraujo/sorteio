import unittest
from tools.vb6_procedure_reconstruction_candidates import build

class CandidateTests(unittest.TestCase):
    def test_recognizes_single_form_printform_intrinsic(self):
        listing={"procedures":[{"object":"frmVBGuard","signature":"Private Sub cmdImprimir_Click() '4DA960",
            "address":"004DA960","line_start":100,"body":"  loc_004DA982: var_8 = &H40C670\n  loc_004DA9A3: call Me.PrintForm(edi, Me, ebx)\nEnd Sub"}]}
        report=build(listing)
        self.assertEqual(report["candidate_count"],1)
        self.assertIn("Me.PrintForm\nEnd Sub",report["candidates"][0]["candidate_source"])
        self.assertEqual(report["candidates"][0]["confidence"],"MEDIUM")

    def test_rejects_extra_logic_or_unknown_call(self):
        base={"object":"frmVBGuard","signature":"Private Sub cmdImprimir_Click() '4DA960","address":"004DA960",
            "body":"loc_1: call Me.PrintForm(edi, Me, ebx)\nloc_2: x = 1\nEnd Sub"}
        self.assertEqual(build({"procedures":[base]})["candidate_count"],0)
        base["body"]="loc_1: call Unknown_VTable_Call(edi)\nEnd Sub"
        self.assertEqual(build({"procedures":[base]})["candidate_count"],0)

    def test_rejects_signature_mismatch(self):
        p={"object":"frmVBGuard","signature":"Public Sub cmdImprimir_Click()","address":"004DA960",
           "body":"loc_1: call Me.PrintForm(edi, Me, ebx)\nEnd Sub"}
        self.assertEqual(build({"procedures":[p]})["candidate_count"],0)

if __name__ == '__main__':\n    unittest.main()
