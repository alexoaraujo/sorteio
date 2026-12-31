import csv
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from vb6_internal_vtable_call_audit import audit


class InternalVtableCallAuditTests(unittest.TestCase):
    def test_probe_block_and_simple_argument_shapes(self):
        disassembly = """\
00400000: 6a 00                 push 0x0
00400002: 6a 15                 push 0x15
00400004: 68 88 c5 41 00        push 0x41c588
00400009: b8 10 00 00 00        mov eax,0x10
0040000e: e8 7d 00 00 00        call 0x40c690
0040000a: 8b d4                 mov edx,esp
0040000c: 89 02                 mov DWORD PTR [edx],eax
0040000e: 89 4a 04              mov DWORD PTR [edx+0x4],ecx
00400011: 89 52 08              mov DWORD PTR [edx+0x8],edx
00400014: 89 5a 0c              mov DWORD PTR [edx+0xc],ebx
00400017: 68 0d 00 01 80        push 0x8001000d
0040001c: 8b 45 08              mov eax,DWORD PTR [ebp+0x8]
0040001f: 50                    push eax
00400020: ff 90 8c 03 00 00     call DWORD PTR [eax+0x38c]
00400026: 6a 00                 push 0x0
00400028: 6a 6b                 push 0x6b
0040002a: 8b 45 08              mov eax,DWORD PTR [ebp+0x8]
0040002d: 50                    push eax
0040002e: ff 90 8c 03 00 00     call DWORD PTR [eax+0x38c]
"""
        with tempfile.TemporaryDirectory() as temp:
            mapping = Path(temp) / "procedure-map.csv"
            with mapping.open("w", newline="", encoding="utf-8") as stream:
                writer = csv.DictWriter(stream, fieldnames=[
                    "callsite_va", "procedure_name", "form_object", "receiver_parameter"
                ])
                writer.writeheader()
                writer.writerow({
                    "callsite_va": "00400020",
                    "procedure_name": "ProcProbe",
                    "form_object": "frmProgramacao",
                    "receiver_parameter": "[EBP+0x8]",
                })
                writer.writerow({
                    "callsite_va": "0040002E",
                    "procedure_name": "ProcSimple",
                    "form_object": "frmProgramacao",
                    "receiver_parameter": "[EBP+0x8]",
                })
            result = audit(disassembly, str(mapping))

        self.assertEqual(result["plus_0x38c_count"], 2)
        self.assertEqual(result["plus_0x38c_stack_probe_count"], 1)
        self.assertEqual(result["plus_0x38c_four_dword_block_count"], 1)
        self.assertEqual(result["plus_0x38c_argument_push_distribution"], {"1": 1, "2": 1})
        self.assertEqual(result["plus_0x38c_dispid_0x8001000d_count"], 1)
        self.assertTrue(all(row["receiver_loaded_from_ebp8"] for row in result["rows"]))
        self.assertTrue(result["rows"][0]["four_dword_block"])
        self.assertEqual(result["rows"][0]["pre_probe_push_count"], 3)
        self.assertEqual(result["rows"][0]["pre_probe_push_values"], "0x0;0x15;0x41c588")
        self.assertEqual(result["rows"][1]["explicit_push_values"], "0x0;0x6b")


if __name__ == "__main__":
    unittest.main()
