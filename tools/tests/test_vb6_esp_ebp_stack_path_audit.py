import unittest
from tools.vb6_esp_ebp_stack_path_audit import audit

class EspEbpStackPathTests(unittest.TestCase):
    def test_balanced_push_pop_and_ret_cleanup_is_separate(self):
        src="""401000: 55 push ebp
401001: 89 e5 mov ebp,esp
401003: 83 ec 08 sub esp,0x8
401006: 83 c4 08 add esp,0x8
401009: 5d pop ebp
40100a: c2 04 00 ret 0x4
"""
        r=audit(src,0x401000,0x401020)
        self.assertEqual(r["return_stack_deltas"],[0])
        self.assertEqual(r["returns"][0]["cleanup_immediate"],4)
        self.assertEqual(r["returns"][0]["net_caller_stack_delta_after_ret"],8)
        self.assertTrue(r["stack_paths_fully_resolved"])
    def test_frame_pointer_restore(self):
        src="""401000: 55 push ebp
401001: 89 e5 mov ebp,esp
401003: 83 ec 14 sub esp,0x14
401006: 8b e5 mov esp,ebp
401008: 5d pop ebp
401009: c3 ret
"""
        r=audit(src,0x401000,0x401020)
        self.assertEqual(r["returns"][0]["esp_delta_before_ret"],0)
        self.assertEqual(r["unresolved_count"],0)
    def test_branch_preserves_distinct_stack_deltas(self):
        src="""401000: 85 c0 test eax,eax
401002: 75 04 jne 0x401008
401004: 50 push eax
401005: 58 pop eax
401006: 90 nop
401007: 90 nop
401008: c3 ret
"""
        r=audit(src,0x401000,0x401020)
        self.assertEqual(r["reachable_return_count"],1)
        self.assertEqual(r["return_stack_deltas"],[0])
    def test_unbalanced_branch_is_reported(self):
        src="""401000: 85 c0 test eax,eax
401002: 75 02 jne 0x401006
401004: 50 push eax
401005: 90 nop
401006: c3 ret
"""
        r=audit(src,0x401000,0x401020)
        self.assertEqual(r["return_stack_deltas"],[-4,0])
    def test_unknown_ebp_restore_blocks_complete_claim(self):
        src="""401000: 8b e5 mov esp,ebp
401002: c3 ret
"""
        r=audit(src,0x401000,0x401010)
        self.assertFalse(r["stack_paths_fully_resolved"])
        self.assertTrue(any(x["reason"]=="esp_from_unknown_ebp" for x in r["unresolved"]))
    def test_external_branch_is_unresolved(self):
        src="""401000: 75 10 jne 0x401020
401002: c3 ret
"""
        r=audit(src,0x401000,0x401010)
        self.assertFalse(r["stack_paths_fully_resolved"])
if __name__=="__main__": unittest.main()
