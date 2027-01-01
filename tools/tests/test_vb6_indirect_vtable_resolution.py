import csv
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from vb6_indirect_vtable_resolution import audit


class IndirectVtableResolutionTests(unittest.TestCase):
    def write_csv(self, root, name, fields, rows):
        path = root / name
        with path.open("w", newline="", encoding="utf-8") as stream:
            writer = csv.DictWriter(stream, fieldnames=fields)
            writer.writeheader()
            writer.writerows(rows)
        return path

    def test_correlates_13_calls_without_inventing_callee_identity(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            map_fields = ["callsite_va", "procedure_name", "form_object", "receiver_parameter"]
            frame_fields = ["callsite_va", "procedure_name", "form_object", "vtable_offset", "receiver_parameter", "receiver_loaded_from_ebp8"]
            mapped, frames = [], []
            sites = [
                ("00493E1A","cmdChecaInconsistencia_UnknownEvent_9"),
                ("00493E50","cmdChecaInconsistencia_UnknownEvent_9"),
                ("00493EC8","cmdChecaInconsistencia_UnknownEvent_9"),
                ("00493EFC","cmdChecaInconsistencia_UnknownEvent_9"),
                ("00493FE1","cmdChecaInconsistencia_UnknownEvent_9"),
                ("0049440A","cmdChecaInconsistencia_UnknownEvent_9"),
                ("0049501E","cmdProcessar_UnknownEvent_9"),
                ("004964CF","cmdProcessar_UnknownEvent_9"),
                ("0049714A","cmdVisualizar_UnknownEvent_9"),
                ("0049A4B9","grd_UnknownEvent_14"),
                ("0049DD40","Proc_10_16_49BB10"),
                ("0049E90B","Proc_10_17_49E0A0"),
            ]
            for site, proc in sites:
                mapped.append(dict(callsite_va=site, procedure_name=proc, form_object="frmProgramacao", receiver_parameter="[EBP+0x8]"))
                frames.append(dict(callsite_va=site, procedure_name=proc, form_object="frmProgramacao", vtable_offset="0x38C", receiver_parameter="[EBP+0x8]", receiver_loaded_from_ebp8="True"))
            frames.append(dict(callsite_va="0049E8A5", procedure_name="Proc_10_17_49E0A0", form_object="frmProgramacao", vtable_offset="0x37C", receiver_parameter="[EBP+0x8]", receiver_loaded_from_ebp8="True"))
            procedure_map = self.write_csv(root, "map.csv", map_fields, mapped)
            frame_csv = self.write_csv(root, "frames.csv", frame_fields, frames)
            sltg = self.write_csv(root, "sltg.csv", ["vtblpos_hex", "is_0x38c_match"], [
                dict(vtblpos_hex=hex(0x0C + 4*i), is_0x38c_match="false") for i in range(37)
            ])
            summary = self.write_csv(root, "summary.csv", [
                "typeinfo_count", "vtable_offset_record_count", "max_vtable_offset_hex", "offset_0x38c_match_count"
            ], [dict(typeinfo_count="29", vtable_offset_record_count="238", max_vtable_offset_hex="0x68", offset_0x38c_match_count="0")])

            result = audit(procedure_map, frame_csv, sltg, summary)
            self.assertEqual(result["callsite_count"], 13)
            self.assertEqual(result["call_count_by_vtable_offset"], {"0x37C": 1, "0x38C": 12})
            self.assertEqual(result["matches_at_0x38c_in_scanned_typelibs"], 0)
            self.assertEqual(result["resolved_interface_or_target_count"], 0)
            self.assertIn("not proof", result["conclusion"])

    def test_rejects_missing_receiver_evidence(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            # Minimal malformed input must fail before any target identity is inferred.
            map_path = self.write_csv(root, "map.csv", ["callsite_va","procedure_name","form_object","receiver_parameter"], [])
            frame_path = self.write_csv(root, "frames.csv", ["callsite_va","procedure_name","form_object","vtable_offset","receiver_parameter","receiver_loaded_from_ebp8"], [])
            sltg_path = self.write_csv(root, "sltg.csv", ["vtblpos_hex","is_0x38c_match"], [])
            summary_path = self.write_csv(root, "summary.csv", ["typeinfo_count","vtable_offset_record_count","max_vtable_offset_hex","offset_0x38c_match_count"], [])
            with self.assertRaises(ValueError):
                audit(map_path, frame_path, sltg_path, summary_path)


if __name__ == "__main__":
    unittest.main()
