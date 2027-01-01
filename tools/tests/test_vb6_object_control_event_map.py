import unittest
from tools.vb6_object_control_event_map import build

class ObjectControlEventMapTests(unittest.TestCase):
    def test_preserves_event_uncertainty_and_maps_control_tokens(self):
        listing={"objects":["frmDemo"],"procedures":[
            {"object":"frmDemo","signature":"Private Sub cmdRun_UnknownEvent_9 '401000","address":"401000",
             "address_source":"signature_comment","line_start":2,"line_end":5,
             "body":"cmdOther.Caption = txtValue.Text\ncall Helper()"},
            {"object":"frmDemo","signature":"Private Sub Helper() '402000","address":"402000",
             "address_source":"signature_comment","line_start":7,"line_end":8,"body":"lblStatus.Caption = \"ok\""}]}
        result=build(listing); obj=result["objects"][0]
        self.assertEqual(result["procedure_count"],2)
        first=obj["procedure_rows"][0]
        self.assertTrue(first["unknown_event_placeholder"])
        self.assertEqual(first["dispatch_status"],"NOT_PROVEN_STATIC_LABEL_ONLY")
        self.assertIn("cmdOther",first["control_identifiers"])
        self.assertIn("txtValue",first["control_identifiers"])
        self.assertEqual(first["same_object_procedure_call_candidates"],["Helper"])
    def test_does_not_invent_designer_or_class_identity(self):
        result=build({"objects":["mystery"],"procedures":[]})
        self.assertEqual(result["objects"][0]["class_identity_status"],"UNRESOLVED_WITHOUT_DESIGNER_OR_TYPELIB")
if __name__=="__main__": unittest.main()
