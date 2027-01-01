import unittest
from tools.vb6_statement_evidence import build, classify

class StatementEvidenceTests(unittest.TestCase):
    def test_classifies_without_rewriting_source(self):
        raw="If var_4 = 0 Then GoTo loc_00401020"
        item=classify(raw)
        self.assertEqual(item["kind"],"CONDITIONAL_GOTO")
        self.assertEqual(item["condition"],"var_4 = 0")
        self.assertEqual(item["target"],"loc_00401020")
    def test_unknown_statements_remain_opaque(self):
        self.assertEqual(classify("Me.%x3 = PropBag.ReadProperty(var_B4, %x2)")["kind"],"ASSIGNMENT")
        self.assertEqual(classify("Resume")["confidence"],"OBSERVED_DESTINATION_UNRESOLVED")
        self.assertEqual(classify("NativeMysteryInstruction ??")["kind"],"OPAQUE_STATEMENT")
    def test_build_preserves_statement_text_and_provenance(self):
        report={"rows":[{"procedure_name":"Proc_A","native_start_va":"00400000","native_end_exclusive_va":"00400020",
            "decomposition":{"blocks":[{"block_index":0,"label":"00400001","source_line_start":11,
                "raw_lines":["var_4 = 1","GoTo loc_00400010"]}]}}]}
        result=build(report)
        self.assertEqual(result["statement_count"],2)
        self.assertEqual(result["procedures"][0]["statements"][0]["raw_statement"],"var_4 = 1")
        self.assertEqual(result["procedures"][0]["statements"][1]["source_line"],12)
if __name__=="__main__": unittest.main()
