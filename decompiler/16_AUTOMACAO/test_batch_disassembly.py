import unittest
from unittest.mock import patch
import capstone as cs
from batch_disassembly import objdump_bytes, flow, check_python_toolchain, LOCK

class BatchTests(unittest.TestCase):
    def test_toolchain_distribution(self):
        result = check_python_toolchain()
        self.assertEqual(result["capstone"], LOCK["capstone"])
        with patch("batch_disassembly.version", return_value="0.0.0"):
            with self.assertRaisesRegex(ValueError, "distribution mismatch"):
                check_python_toolchain()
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
if __name__=="__main__": unittest.main()
