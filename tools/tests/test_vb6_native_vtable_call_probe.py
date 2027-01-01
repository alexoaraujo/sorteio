import unittest
from tools.vb6_native_vtable_call_probe import build

ASM="""004da9a0: 8b 16                   mov edx,DWORD PTR [esi]
004da9a2: 56                      push esi
004da9a3: ff 92 b8 02 00 00       call DWORD PTR [edx+0x2b8]
004da9a9: 85 c0                   test eax,eax
004da9ab: db e2                   fnclex
004da9ad: 7d 12                   jge 0x4da9c1
004da9e4: c2 04 00                ret 0x4
"""

class NativeVtableProbeTests(unittest.TestCase):
    def test_extracts_indirect_vtable_slot_and_hresult_shape(self):
        report=build(ASM,"004DA9A3")
        self.assertEqual(report["vtable_byte_offset"],"0x2B8")
        self.assertEqual(report["vtable_slot_index_if_4byte_entries"],174)
        self.assertEqual(report["receiver_register"],"edx")
        self.assertEqual(report["procedure_return_instruction"],"004da9e4: c2 04 00                ret 0x4")
        self.assertTrue(report["hresult_shape"]["test_eax_eax_observed"])
        self.assertTrue(report["hresult_shape"]["nonnegative_branch_observed"])
        self.assertEqual(report["resolution_status"],"NATIVE_INDIRECT_VTABLE_SLOT_CONFIRMED_MEMBER_NAME_AND_INTERFACE_UNRESOLVED")

    def test_rejects_non_call_target(self):
        with self.assertRaisesRegex(ValueError,"not a call"):
            build(ASM,"004DA9A0")

    def test_rejects_non_vtable_call(self):
        with self.assertRaisesRegex(ValueError,"not a recognized"):
            build("004da9a3: e8 00 00 00 00 call 0x4da9a8","004DA9A3")

if __name__=="__main__": unittest.main()
