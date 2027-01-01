import unittest
from tools.vb6_procedure_decomposition import build, decompose_body

class ProcedureDecompositionTests(unittest.TestCase):
    def test_conditional_goto_has_taken_and_fallthrough_edges(self):
        result=decompose_body("loc_00401000: If var_4 = 0 Then GoTo loc_00401020\nloc_00401010: var_8 = Proc_00402000(var_4)\nloc_00401020: Exit Sub",10)
        self.assertEqual(result["block_count"],3)
        self.assertEqual(result["blocks"][0]["branch_kind"],"conditional")
        self.assertEqual(result["blocks"][0]["successors"],[2,1])
        self.assertEqual(result["blocks"][0]["edge_kinds"],["conditional_taken","conditional_fallthrough"])
        self.assertIn("Proc_00402000",result["blocks"][1]["call_tokens"])
        self.assertEqual(result["blocks"][2]["branch_kind"],"terminal")
    def test_unknown_branch_target_is_not_invented(self):
        result=decompose_body("loc_00401000: GoTo loc_00ABCDEF",1)
        self.assertEqual(result["blocks"][0]["successors"],[])
        self.assertEqual(result["unresolved_branch_targets"][0]["target_label"],"00ABCDEF")
    def test_profiles_require_unique_address_and_correct_object(self):
        listing={"format":"vb-decompiler-native-listing","procedures":[{"object":"frmProgramacao",
            "signature":"Private Sub cmdProcessar_UnknownEvent_9 '494DD0","address":"494DD0",
            "address_source":"signature_comment","line_start":10,"line_end":12,
            "body":"loc_00494DD1: var_4 = 1\nloc_00494DD5: Exit Sub"}]}
        profiles=[{"procedure_name":"cmdProcessar_UnknownEvent_9","procedure_start_va":"00494DD0","procedure_end_exclusive_va":"00496850"}]
        result=build(listing,profiles)
        self.assertEqual(result["procedure_count"],1)
        self.assertEqual(result["rows"][0]["procedure_block_count"],2)
        with self.assertRaises(ValueError): build({"procedures":listing["procedures"]*2},profiles)
if __name__=="__main__": unittest.main()
