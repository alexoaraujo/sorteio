import unittest
from tools.vb6_object_event_inventory import inventory, classify_object, classify_procedure


class ObjectEventInventoryTests(unittest.TestCase):
    def test_classifies_labels_without_promoting_dispatch(self):
        listing = {
            "objects": ["frmMain", "basCore", "envJogoBingo", "qryBINGO"],
            "procedures": [
                {"object":"frmMain","signature":"Private Sub cmdRun_UnknownEvent_9 Address: 401000","address":"401000","address_source":"signature_comment","line_start":1,"line_end":4},
                {"object":"frmMain","signature":"Private Sub Form_Load() Address: 401100","address":"401100","address_source":"signature_comment","line_start":5,"line_end":9},
                {"object":"basCore","signature":"Public Sub Calculate() Address: 402000","address":"402000","address_source":"signature_comment","line_start":1,"line_end":3},
                {"object":"qryBINGO","signature":"Public Sub Proc_11_0_403000","address":"403000","address_source":"procedure_name","line_start":1,"line_end":2},
            ],
        }
        result = inventory(listing)
        self.assertEqual(result["object_count"], 4)
        self.assertEqual(result["procedure_count"], 4)
        self.assertEqual(result["unknown_event_placeholder_count"], 1)
        self.assertEqual(result["event_like_procedure_label_count"], 1)
        self.assertEqual(result["procedure_counts_by_object"]["frmMain"], 2)
        self.assertTrue(all(r["dispatch_status"] == "NOT_PROVEN_STATIC_LABEL_ONLY" for r in result["rows"]))
        self.assertEqual(result["rows"][0]["object_kind_candidate"], "form_candidate")
        self.assertEqual(result["rows"][3]["object_kind_candidate"], "query_object_unresolved")
        self.assertEqual(result["rows"][3]["address_source"], "procedure_name")

    def test_object_and_procedure_lexical_classes(self):
        self.assertEqual(classify_object("basSorteio"), "standard_module_candidate")
        self.assertEqual(classify_object("Rotinas"), "object_kind_unresolved")
        self.assertEqual(classify_procedure("Private Sub txtValue_KeyPress()"), "event_like_procedure_label")
        self.assertEqual(classify_procedure("Public Sub Proc_1_2_4A4860"), "ordinary_or_helper_procedure")


if __name__ == "__main__":
    unittest.main()
