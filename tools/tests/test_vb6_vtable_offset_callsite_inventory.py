import unittest
from tools.vb6_vtable_offset_callsite_inventory import inventory

class VtableOffsetCallsiteInventoryTests(unittest.TestCase):
    def test_matches_exact_offset_and_case_insensitive_register(self):
        sample = """004DA9A3: ff 92 b8 02 00 00 call DWORD PTR [edx+0x2b8]
004DA9A9: 85 c0 test eax,eax
004DA9AF: ff 91 b8 02 00 00 call DWORD PTR [ecx+0x2B8]
004DA9B5: ff 91 b0 02 00 00 call DWORD PTR [ecx+0x2b0]
004DA9BB: e8 00 00 00 00 call 0x4da9c0
"""
        report=inventory(sample,0x2b8)
        self.assertEqual(report["candidate_call_count"],2)
        self.assertEqual([x["call_va"] for x in report["candidate_calls"]],["004DA9A3","004DA9AF"])
        self.assertEqual(report["candidate_calls"][0]["receiver_register"],"edx")
        self.assertIn("member identity unresolved",report["candidate_calls"][0]["classification"])

    def test_ignores_other_offsets_and_non_call_instructions(self):
        sample="""00400000: 8b 82 b8 02 00 00 mov eax,DWORD PTR [edx+0x2b8]
00400006: ff 90 bc 02 00 00 call DWORD PTR [eax+0x2bc]
"""
        self.assertEqual(inventory(sample,0x2b8)["candidate_call_count"],0)

if __name__ == "__main__":
    unittest.main()
