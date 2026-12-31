import csv
import importlib.util
import tempfile
import unittest
from pathlib import Path

MODULE_PATH = Path(__file__).resolve().parents[1] / "vb6_event_candidate_audit.py"
SPEC = importlib.util.spec_from_file_location("vb6_event_candidate_audit", MODULE_PATH)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)


class EventCandidateAuditTests(unittest.TestCase):
    def test_lexical_classes_do_not_claim_dispatch(self):
        rows = [
            {"form": "frmA", "index": "0", "slot_candidate": "000006F8", "target_va": "00401000", "manifest_name": "cmdOK_UnknownEvent_9", "kind": "native_jmp", "basis": "anchored_base"},
            {"form": "frmA", "index": "1", "slot_candidate": "000006FC", "target_va": "00402000", "manifest_name": "cmdOK_Click", "kind": "native_jmp", "basis": "anchored_base"},
            {"form": "frmA", "index": "2", "slot_candidate": "00000700", "target_va": "00403000", "manifest_name": "CalculaTotal", "kind": "native_jmp", "basis": "candidate_base"},
            {"form": "frmA", "index": "3", "slot_candidate": "00000704", "target_va": "", "manifest_name": "Prop", "kind": "GetMem2", "basis": "anchored_base"},
        ]
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "methodlinks.csv"
            with path.open("w", encoding="utf-8", newline="") as f:
                writer = csv.DictWriter(f, fieldnames=list(rows[0]))
                writer.writeheader()
                writer.writerows(rows)
            result = MODULE.audit(path)
        self.assertEqual(result["rows_total"], 4)
        self.assertEqual(result["native_jmp_rows"], 3)
        self.assertEqual(result["unique_native_target_vas"], 3)
        self.assertEqual(
            [r["lexical_class"] for r in result["records"]],
            ["unknown_event_placeholder", "event_like_name", "non_event_or_procedure_name"],
        )
        self.assertEqual(result["workflow49_name_candidate_count"], 2)
        self.assertEqual(result["workflow49_name_candidate_forms"], {"frmA": 2})
        self.assertTrue(any("not proof of event dispatch" in x for x in result["limitations"]))

    def test_workflow49_predicate_is_exact_and_narrow(self):
        names = [
            "cmdOK_UnknownEvent_9", "cmdOK_Click", "Form_Load", "Form_Unload",
            "tmrClock_Timer", "txtValue_Change", "txtValue_KeyPress",
            "grd_DblClick", "Form_Activate", "grd_HeadClick", "cbo_CloseUp",
            "txtValue_LostFocus", "Form_Initialize",
        ]
        self.assertEqual(
            [name for name in names if MODULE.WORKFLOW49_EVENT_NAME.search(name)],
            names[:8],
        )

    def test_listing_literal_is_candidate_not_dispatch_proof(self):
        rows = [{"form": "frmA", "index": "0", "slot_candidate": "000006F8",
                 "target_va": "00401000", "manifest_name": "cmdOK_UnknownEvent_9",
                 "kind": "native_jmp", "basis": "anchored_base"}]
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "methodlinks.csv"
            listing_path = Path(temp) / "listing.json"
            with path.open("w", encoding="utf-8", newline="") as f:
                writer = csv.DictWriter(f, fieldnames=list(rows[0]))
                writer.writeheader()
                writer.writerows(rows)
            listing_path.write_text(
                '{"procedures":[{"address":"401000","signature":"Private Sub cmdOK_UnknownEvent_9","body":"var_28 = \\"cmdOK_Click\\""}]}',
                encoding="utf-8",
            )
            result = MODULE.audit(path, listing_path)
        self.assertEqual(result["unknown_event_records_with_single_literal_candidate"], 1)
        self.assertEqual(result["records"][0]["body_event_literal_candidate"], "cmdOK_Click")
        self.assertTrue(any("not proof of a binding" in x for x in result["limitations"]))

    def test_empty_native_set_is_valid(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "empty.csv"
            path.write_text("form,kind,manifest_name,target_va\n", encoding="utf-8")
            result = MODULE.audit(path)
        self.assertEqual(result["native_jmp_rows"], 0)
        self.assertEqual(result["records"], [])
        self.assertEqual(result["workflow49_name_candidate_count"], 0)


if __name__ == "__main__":
    unittest.main()
