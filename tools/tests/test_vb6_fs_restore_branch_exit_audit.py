import unittest

from tools.vb6_fs_restore_branch_exit_audit import audit


class FsRestoreBranchExitTests(unittest.TestCase):
    def setUp(self):
        self.source = """401000: 55 push ebp
401001: 8b ec mov ebp,esp
401010: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx
401018: 75 ee jne 0x401008
40101a: eb 04 jmp 0x401020
401020: 5d pop ebp
401021: c2 04 00 ret 0x4
"""

    def test_inventories_branches_and_return(self):
        report = audit(self.source, 0x401000, 0x401030)
        self.assertEqual(report["instruction_count"], 7)
        self.assertEqual(report["restore_va"], "0x00401010")
        self.assertEqual(report["event_count"], 3)
        self.assertEqual(report["events"][-1]["cleanup_bytes"], 4)

    def test_marks_branch_crossing_restore_boundary(self):
        report = audit(self.source, 0x401000, 0x401030)
        self.assertEqual(report["events"][0]["restore_relation"], "crosses_restore_boundary")

    def test_detects_restore_automatically(self):
        report = audit(self.source, 0x401000, 0x401030)
        self.assertEqual(report["fs_zero_write_count"], 1)
        self.assertEqual(report["restore_instruction_count"], 1)
        self.assertTrue(report["restore_instruction_found"])

    def test_explicit_restore_address_overrides_detection(self):
        report = audit(self.source, 0x401000, 0x401030, 0x401018)
        self.assertEqual(report["restore_va"], "0x00401018")

    def test_wrong_explicit_restore_address_is_not_reported_as_found(self):
        report = audit(self.source, 0x401000, 0x401030, 0x401018)
        self.assertFalse(report["restore_instruction_found"])
        self.assertEqual(report["restore_instruction_count"], 0)
        self.assertEqual(report["fs_zero_write_count"], 1)

    def test_no_restore_keeps_branch_relation_unknown(self):
        source = self.source.replace("mov DWORD PTR fs:0x0,ecx", "mov eax,ecx")
        report = audit(source, 0x401000, 0x401030)
        self.assertIsNone(report["restore_va"])
        self.assertTrue(all(event["restore_relation"] == "unknown" for event in report["events"] if event["kind"] == "branch"))

    def test_respects_address_range(self):
        report = audit(self.source, 0x401020, 0x401030)
        self.assertEqual(report["instruction_count"], 2)
        self.assertEqual(report["event_count"], 1)


if __name__ == "__main__":
    unittest.main()
