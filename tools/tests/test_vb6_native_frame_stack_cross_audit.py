import unittest
from tools.vb6_native_frame_stack_cross_audit import audit

def fixtures():
    frame={"status":"EBP_FRAME_EPILOGUE_INVENTORY_COMPLETED","range":{"start":"0x4DA960","end_exclusive":"0x4DA9F0"},"instruction_count":56,"frame_pointer_references":[{"offset":8}],"returns":[{"va":"0x004DA9E4","cleanup_bytes":4}]}
    fs={"status":"BOUNDED_FS_RESTORE_CFG_AUDIT_COMPLETED","range":dict(frame["range"]),"instruction_count":56,"returns":[{"va":"0x004DA9E4","restored_before_return":True}],"unresolved_edge_count":0,"all_reachable_returns_restore":True}
    stack={"status":"BOUNDED_ESP_EBP_STACK_AUDIT_COMPLETED","range":dict(frame["range"]),"instruction_count":56,"returns":[{"va":"0x004DA9E4","cleanup_immediate":4,"esp_delta_before_ret":0}],"unresolved_count":0,"stack_paths_fully_resolved":True}
    return frame,fs,stack

class NativeFrameStackCrossAuditTests(unittest.TestCase):
    def test_correlated_reports_pass(self):
        r=audit(*fixtures())
        self.assertEqual(r["status"],"CROSS_AUDIT_CORRELATION_COMPLETED")
        self.assertEqual(r["reachable_return_count"],1)
        self.assertEqual(r["error_count"],0)
    def test_range_mismatch_is_reported(self):
        f,s,k=fixtures(); k["range"]["end_exclusive"]="0x4DAA00"
        r=audit(f,s,k)
        self.assertIn("range_alignment",{x["check"] for x in r["errors"]})
    def test_return_address_mismatch_is_reported(self):
        f,s,k=fixtures(); k["returns"][0]["va"]="0x004DA9E8"
        r=audit(f,s,k)
        self.assertIn("return_address_alignment",{x["check"] for x in r["errors"]})
    def test_cleanup_mismatch_is_reported(self):
        f,s,k=fixtures(); k["returns"][0]["cleanup_immediate"]=8
        r=audit(f,s,k)
        self.assertIn("ret_cleanup_alignment",{x["check"] for x in r["errors"]})
    def test_nonzero_stack_delta_is_reported(self):
        f,s,k=fixtures(); k["returns"][0]["esp_delta_before_ret"]=-4
        r=audit(f,s,k)
        self.assertIn("esp_entry_delta_at_return",{x["check"] for x in r["errors"]})
    def test_unresolved_fs_or_stack_prevents_positive_correlation(self):
        f,s,k=fixtures(); s["unresolved_edge_count"]=1
        r=audit(f,s,k)
        self.assertIn("fs_unresolved_edges",{x["check"] for x in r["errors"]})
    def test_missing_ebp_plus_8_reference_is_reported(self):
        f,s,k=fixtures(); f["frame_pointer_references"]=[]
        r=audit(f,s,k)
        self.assertIn("ebp_positive_8_reference",{x["check"] for x in r["errors"]})
if __name__=="__main__": unittest.main()
