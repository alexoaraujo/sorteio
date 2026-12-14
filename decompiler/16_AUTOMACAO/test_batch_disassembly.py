import unittest
from pathlib import Path
from unittest.mock import patch
import capstone as cs
from batch_disassembly import objdump_bytes, flow, check_python_toolchain, LOCK, ghidra_command, utility_focus, UTILITY, ROOT

class BatchTests(unittest.TestCase):
    def test_toolchain_distribution(self):
        result = check_python_toolchain()
        self.assertEqual(result["capstone"], LOCK["capstone"])
        with patch("batch_disassembly.version", return_value="0.0.0"):
            with self.assertRaisesRegex(ValueError, "distribution mismatch"):
                check_python_toolchain()
    def test_runtime_deadlines(self):
        cmd, deadline = ghidra_command(Path("MSVBVM60.DLL"), Path("/tmp/output"), "ghidra", Path("/tmp/dis"))
        self.assertEqual(cmd[:5], ["timeout", "--signal=TERM", "--kill-after=10s", "200s", "ghidra"])
        self.assertEqual(cmd[cmd.index("-analysisTimeoutPerFile")+1], "120")
        self.assertEqual(cmd[cmd.index("-max-cpu")+1], "2")
        self.assertEqual(deadline, 220)
        regular, deadline = ghidra_command(Path("Sorteio.exe"), Path("/tmp/output"), "ghidra", Path("/tmp/dis"))
        self.assertEqual(regular[0], "ghidra")
        self.assertEqual(regular[regular.index("-analysisTimeoutPerFile")+1], "300")
        self.assertEqual(deadline, 900)
    def test_objdump(self):
        self.assertEqual(objdump_bytes("  401000: e8 01 00 00 00   call 401006\n"), {0x401000:bytes.fromhex("e801000000")})
    def test_relative_and_iat(self):
        m=cs.Cs(cs.CS_ARCH_X86,cs.CS_MODE_32); m.detail=True
        ins=next(m.disasm(bytes.fromhex("e801000000"),0x401000))
        self.assertEqual(flow(ins,0x400000,0x20000,{})["target_rva"],0x1006)
        ins=next(m.disasm(bytes.fromhex("ff1500204000"),0x401000))
        self.assertEqual(flow(ins,0x400000,0x20000,{0x402000:"x!f"})["classification"],"iat_candidate")
        ins=next(m.disasm(bytes.fromhex("ffd0"),0x401000))
        self.assertEqual(flow(ins,0x400000,0x20000,{})["classification"],"indirect_unresolved")
    def test_utility_focus_pointers(self):
        import pefile
        path = ROOT / UTILITY
        pe = pefile.PE(str(path))
        try:
            focus = utility_focus(path, pe)
            self.assertEqual(len(focus), 17)
            self.assertEqual(len(set(focus)), 17)
            self.assertIn((0x774d, 0x4154), focus)
        finally:
            pe.close()
if __name__=="__main__": unittest.main()
