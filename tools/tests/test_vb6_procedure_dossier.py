import unittest
from tools.vb6_procedure_dossier import build

class ProcedureDossierTests(unittest.TestCase):
    def test_requires_exact_native_address_and_preserves_pseudocode(self):
        listing = {
            "format": "vb-decompiler-native-listing",
            "statistics": {"procedure_count": 1},
            "procedures": [{
                "object":"frmProgramacao",
                "signature":"Private Sub cmdProcessar_UnknownEvent_9 '494DD0",
                "address":"494DD0", "address_source":"signature_comment",
                "line_start":10, "line_end":20, "labels":["00494DD1"],
                "calls":{"Proc_10_16_49BB10":1}, "temporary_variables":["var_10"],
                "body":"var_10 = 1\ncall Proc_10_16_49BB10()",
            }],
        }
        profiles = [{
            "procedure_name":"cmdProcessar_UnknownEvent_9",
            "procedure_start_va":"00494DD0", "procedure_end_exclusive_va":"00496850",
            "parameter_signature_status":"NOT_RECOVERED", "callee_abi_status":"PARTIAL",
        }]
        result = build(listing, profiles)
        self.assertEqual(result["procedure_count"],1)
        row=result["rows"][0]
        self.assertEqual(row["native_start_va"],"00494DD0")
        self.assertIn("call Proc_10_16_49BB10",row["body"])
        self.assertEqual(row["reconstruction_status"],"DECOMPILER_PSEUDOCODE_PRESERVED_NOT_CANONICAL_VB6")
        self.assertEqual(row["confidence"]["parameter_types"],"UNRESOLVED")

    def test_rejects_non_unique_address_match(self):
        listing={"procedures":[
            {"object":"frmProgramacao","signature":"Proc_1_00400000","address":"400000"},
            {"object":"frmProgramacao","signature":"Proc_2_00400000","address":"00400000"},
        ]}
        with self.assertRaises(ValueError):
            build(listing,[{"procedure_name":"Proc_1_00400000","procedure_start_va":"00400000"}])

if __name__ == "__main__":
    unittest.main()
