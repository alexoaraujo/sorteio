import unittest
from tools.vb6_source_reconstruction_readiness import build

class SourceReadinessTests(unittest.TestCase):
    def test_flags_com_and_error_wrapper_candidates_separately(self):
        listing={"procedures":[
            {"object":"frmA","signature":"Private Sub A()","address":"401000","body":"Unknown_VTable_Call[eax+54h]\nDispID_583"},
            {"object":"frmA","signature":"Private Sub B()","address":"402000","body":"Proc_004D89D0(x)\nPropBag.ReadProperty(x)\ncall Exit Sub"},
            {"object":"frmA","signature":"Private Sub C()","address":"403000","body":"x = 1"}]}
        result=build(listing,[])
        tiers={r["signature"]:r["reconstruction_tier"] for r in result["rows"]}
        self.assertEqual(tiers["Private Sub A()"],"COM_DISPATCH_UNRESOLVED")
        self.assertEqual(tiers["Private Sub B()"],"ERROR_WRAPPER_ONLY_CANDIDATE")
        self.assertEqual(tiers["Private Sub C()"],"LOWER_COM_DEPENDENCY_MANUAL_REVIEW")
    def test_priority_profiles_match_normalized_addresses(self):
        listing={"procedures":[{"object":"frmA","signature":"Private Sub A()","address":"401000","body":"x = 1"}]}
        profiles=[{"procedure_start_va":"00401000","callee_abi_status":"PARTIAL"}]
        row=build(listing,profiles)["rows"][0]
        self.assertTrue(row["priority_profile"])
        self.assertEqual(row["priority_profile_status"],"PARTIAL")
if __name__=="__main__": unittest.main()
