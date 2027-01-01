import unittest

from tools.vb6_fs_chain_sequence_audit import audit


class FsChainSequenceTests(unittest.TestCase):
    def setUp(self):
        self.source = """401000: 55 push ebp
401001: 8b ec mov ebp,esp
401006: 68 96 c6 40 00 push 0x40c696
40100b: 64 a1 00 00 00 00 mov eax,fs:0x0
401011: 50 push eax
401012: 64 89 25 00 00 00 00 mov DWORD PTR fs:0x0,esp
401020: 8b 4d ec mov ecx,DWORD PTR [ebp-0x14]
401023: 5f pop edi
401024: 5e pop esi
401025: 64 89 0d 00 00 00 00 mov DWORD PTR fs:0x0,ecx
"""

    def test_correlates_save_install_and_restore(self):
        report = audit(self.source, 0x401000, 0x401040)
        self.assertTrue(report["complete_correlated_sequence"])
        self.assertEqual(report["setup"]["saved_register"], "eax")
        self.assertEqual(report["restore"]["restored_register"], "ecx")
        self.assertEqual(report["restore"]["ebp_slot"], -20)

    def test_rejects_restore_register_mismatch(self):
        source = self.source.replace("fs:0x0,ecx", "fs:0x0,eax")
        report = audit(source, 0x401000, 0x401030)
        self.assertTrue(report["setup_sequence_found"])
        self.assertFalse(report["restore_sequence_found"])
        self.assertFalse(report["complete_correlated_sequence"])

    def test_rejects_restore_after_register_overwrite(self):
        source = self.source.replace(
            "401023: 5f pop edi\\n",
            "401023: 8b c1 mov eax,ecx\\n401024: 5f pop edi\\n"
        )
        report = audit(source, 0x401000, 0x401040)
        self.assertTrue(report["setup_sequence_found"])
        self.assertFalse(report["restore_sequence_found"])

    def test_rejects_non_adjacent_install(self):
        source = self.source.replace("401011: 50 push eax\n", "401011: 90 nop\n401012: 50 push eax\n")
        report = audit(source, 0x401000, 0x401030)
        self.assertFalse(report["setup_sequence_found"])

    def test_respects_range(self):
        report = audit(self.source, 0x401020, 0x401030)
        self.assertFalse(report["setup_sequence_found"])
        self.assertTrue(report["restore_sequence_found"])

    def test_does_not_infer_handler_identity(self):
        report = audit(self.source, 0x401000, 0x401030)
        self.assertTrue(any("does not identify" in item for item in report["limitations"]))


if __name__ == "__main__":
    unittest.main()
