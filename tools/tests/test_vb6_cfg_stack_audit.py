import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from vb6_cfg_stack_audit import analyze_listing, build_cfg, parse_listing


class CfgStackAuditTests(unittest.TestCase):
    def test_branch_join_widens_conflicting_stack_deltas(self):
        listing = """\
00400000: 55                    push ebp
00400001: 8b ec                 mov ebp,esp
00400003: 74 05                 je 0x40000a
00400005: 6a 01                 push 0x1
00400007: eb 02                 jmp 0x40000b
00400009: 90                    nop
0040000a: 90                    nop
0040000b: 83 c4 04              add esp,0x4
0040000e: c9                    leave
0040000f: c3                    ret
"""
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "branch.asm"
            path.write_text(listing, encoding="utf-8")
            summary, _ = analyze_listing(str(path), {})

        self.assertEqual(summary["join_block_count"], 1)
        self.assertEqual(summary["unreachable_block_count"], 1)
        self.assertGreaterEqual(summary["stack_state_conflict_block_count"], 1)
        join = next(x for x in summary["blocks"] if x["reachable_predecessor_count"] > 1)
        self.assertTrue(join["state_conflict"])
        self.assertEqual(join["out_known_delta_bytes"], 0)

    def test_known_chkstk_and_lateidst_effects_propagate(self):
        listing = """\
00401000: b8 10 00 00 00        mov eax,0x10
00401005: ff 15 6c 11 40 00     call DWORD PTR ds:0x40116c
0040100b: ff 15 7c 13 40 00     call DWORD PTR ds:0x40137c
00401011: c3                    ret
"""
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "helpers.asm"
            path.write_text(listing, encoding="utf-8")
            summary, _ = analyze_listing(str(path), {
                0x40116C: "__vbaChkstk",
                0x40137C: "__vbaLateIdSt",
            })

        self.assertEqual(summary["basic_block_count"], 1)
        self.assertEqual(summary["blocks"][0]["out_known_delta_bytes"], 8)
        self.assertEqual(summary["unknown_callsite_count"], 0)
        self.assertEqual(summary["known_helper_call_counts"]["__vbaLateIdSt"], 1)

    def test_objdump_continuation_bytes_extend_previous_instruction(self):
        listing = """\
00403000: c7 85 64 ff ff ff 00  mov DWORD PTR [ebp-0x9c],0x0
00403007: 00 00 00
0040300a: c3                    ret
"""
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "continuation.asm"
            path.write_text(listing, encoding="utf-8")
            instructions = parse_listing(str(path))
        self.assertEqual(len(instructions), 2)
        self.assertEqual(instructions[0].size, 10)
        self.assertEqual(instructions[1].address, 0x0040300A)

    def test_cfg_builder_records_vtable_calls(self):
        listing = """\
00402000: ff 90 8c 03 00 00     call DWORD PTR [eax+0x38c]
00402006: c3                    ret
"""
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / "vtable.asm"
            path.write_text(listing, encoding="utf-8")
            summary, _ = analyze_listing(str(path), {})
        self.assertEqual(summary["vtable_callsites"], ["00402000"])


if __name__ == "__main__":
    unittest.main()
