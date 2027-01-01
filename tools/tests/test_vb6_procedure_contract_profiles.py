import csv
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from vb6_procedure_contract_profiles import build


class ProcedureContractProfileTests(unittest.TestCase):
    def write(self, root, name, fields, rows):
        path = root / name
        with path.open("w", newline="", encoding="utf-8") as stream:
            writer = csv.DictWriter(stream, fieldnames=fields)
            writer.writeheader()
            writer.writerows(rows)
        return path

    def test_merges_six_procedures_and_preserves_unknown_signatures(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            names = ["P1","P2","P3","P4","P5","P6"]
            esp_fields = ["procedure_name","listing_file","procedure_start","procedure_end","prologue_probe_eax","trace_record_count","stack_probe_count","vtable_call_count","unresolved_call_count","target_lateid_call_count"]
            cfg_fields = ["procedure_name","listing_file","basic_blocks","edges","join_blocks","loop_backedges","reachable_blocks","unreachable_blocks","stack_conflict_blocks","unknown_callsites","vtable_calls"]
            esp, cfg, frames = [], [], []
            for i,name in enumerate(names):
                esp.append(dict(procedure_name=name,listing_file=name+".asm",procedure_start=f"{0x400000+i*0x100:X}",procedure_end=f"{0x400080+i*0x100:X}",prologue_probe_eax="0x10",trace_record_count="10",stack_probe_count="1",vtable_call_count="1",unresolved_call_count="2",target_lateid_call_count="0"))
                cfg.append(dict(procedure_name=name,listing_file=name+".asm",basic_blocks="2",edges="1",join_blocks="0",loop_backedges="0",reachable_blocks="2",unreachable_blocks="0",stack_conflict_blocks="0",unknown_callsites="2",vtable_calls="1"))
                frames.append(dict(procedure_name=name,vtable_offset="0x38C",receiver_parameter="[EBP+0x8]",receiver_loaded_from_ebp8="True"))
            result = build(
                self.write(root,"esp.csv",esp_fields,esp),
                self.write(root,"cfg.csv",cfg_fields,cfg),
                self.write(root,"frames.csv",["procedure_name","vtable_offset","receiver_parameter","receiver_loaded_from_ebp8"],frames),
            )
            self.assertEqual(result["procedure_count"],6)
            self.assertEqual(result["basic_block_count"],12)
            self.assertEqual(result["indirect_vtable_call_count"],6)
            self.assertEqual(result["parameter_signatures_recovered"],0)
            self.assertIn("NOT_RECOVERED",result["rows"][0]["parameter_signature_status"])

    def test_rejects_mismatched_cfg_unknown_call_count(self):
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp)
            esp_fields=["procedure_name","listing_file","procedure_start","procedure_end","prologue_probe_eax","trace_record_count","stack_probe_count","vtable_call_count","unresolved_call_count","target_lateid_call_count"]
            cfg_fields=["procedure_name","listing_file","basic_blocks","edges","join_blocks","loop_backedges","reachable_blocks","unreachable_blocks","stack_conflict_blocks","unknown_callsites","vtable_calls"]
            esp=[dict(procedure_name="P",listing_file="P.asm",procedure_start="1",procedure_end="2",prologue_probe_eax="0",trace_record_count="1",stack_probe_count="0",vtable_call_count="0",unresolved_call_count="1",target_lateid_call_count="0")]
            cfg=[dict(procedure_name="P",listing_file="P.asm",basic_blocks="1",edges="0",join_blocks="0",loop_backedges="0",reachable_blocks="1",unreachable_blocks="0",stack_conflict_blocks="0",unknown_callsites="0",vtable_calls="0")]
            empty_frames=[]
            with self.assertRaises(ValueError):
                build(self.write(root,"esp.csv",esp_fields,esp),self.write(root,"cfg.csv",cfg_fields,cfg),self.write(root,"frames.csv",["procedure_name","vtable_offset","receiver_parameter","receiver_loaded_from_ebp8"],empty_frames))


if __name__ == "__main__":
    unittest.main()
