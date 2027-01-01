import unittest

from tools.vb6_fs_restore_cfg_audit import audit


class FsRestoreCfgTests(unittest.TestCase):
    def test_all_direct_paths_restore_before_return(self):
        source = """401000: 55 push ebp
401001: 85 c0 test eax,eax
401003: 75 06 jne 0x40100b
401005: 90 nop
401006: eb 03 jmp 0x40100b
40100b: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx
401012: c3 ret
"""
        report = audit(source, 0x401000, 0x401020, 0x40100B)
        self.assertTrue(report["all_reachable_returns_restore"])
        self.assertEqual(report["reachable_return_count"], 1)
        self.assertEqual(report["returns_before_restore_count"], 0)
        self.assertEqual(report["unresolved_edge_count"], 0)

    def test_detects_conditional_path_that_skips_restore(self):
        source = """401000: 85 c0 test eax,eax
401002: 75 06 jne 0x40100a
401004: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx
40100a: c3 ret
40100b: 90 nop
40100c: c3 ret
"""
        report = audit(source, 0x401000, 0x401020, 0x401004)
        self.assertFalse(report["all_reachable_returns_restore"])
        self.assertEqual(report["returns_before_restore_count"], 1)
        self.assertEqual(report["reachable_return_count"], 1)

    def test_external_branch_target_prevents_complete_conclusion(self):
        source = """401000: 75 20 jne 0x401030
401002: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx
401009: c3 ret
"""
        report = audit(source, 0x401000, 0x401020, 0x401002)
        self.assertFalse(report["all_reachable_returns_restore"])
        self.assertGreater(report["unresolved_edge_count"], 0)

    def test_indirect_jump_is_unresolved(self):
        source = """401000: ff e0 jmp eax
401002: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx
401009: c3 ret
"""
        report = audit(source, 0x401000, 0x401020, 0x401002)
        self.assertFalse(report["all_reachable_returns_restore"])
        self.assertEqual(report["unresolved_edges"][0]["reason"], "indirect_jump_unresolved")

    def test_missing_restore_is_not_inferred(self):
        source = """401000: 90 nop
401001: c3 ret
"""
        report = audit(source, 0x401000, 0x401010, 0x401005)
        self.assertFalse(report["restore_instruction_found"])
        self.assertEqual(report["returns_before_restore_count"], 1)

    def test_range_excludes_outside_instructions(self):
        source = """400fff: 90 nop
401000: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx
401007: c3 ret
401010: c3 ret
"""
        report = audit(source, 0x401000, 0x401010, 0x401000)
        self.assertEqual(report["instruction_count"], 2)
        self.assertEqual(report["reachable_return_count"], 1)


if __name__ == "__main__":
    unittest.main()
