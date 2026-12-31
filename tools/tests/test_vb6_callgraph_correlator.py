import unittest
from tools.vb6_callgraph_correlator import correlate

class CallGraphTests(unittest.TestCase):
    def test_exact_va_and_edge_kind_preserved(self):
        listing={"procedures":[{"object":"F","signature":"Sub A()","address":"47A770","address_source":"signature_comment","line_start":1},{"object":"F","signature":"Sub B()","address":"0047FC00","address_source":"procedure_name","line_start":8}]}
        edges=[{"procedure_va":"0047A770","call_va":"0047A800","target_va":"0047FC00","kind":"me_slot","slot":"00000708","basis":"anchored"},{"procedure_va":"0047A770","call_va":"0047A900","target_va":"004D89D0","kind":"rel32"}]
        r=correlate(listing,edges)
        self.assertEqual(r["statistics"]["edge_rows"],2)
        self.assertEqual(r["statistics"]["source_exact_rows"],2)
        self.assertEqual(r["statistics"]["target_exact_rows"],1)
        self.assertEqual(r["rows"][0]["kind"],"me_slot")
        self.assertEqual(r["rows"][0]["target_matches"][0]["address_source"],"procedure_name")
    def test_no_inference_from_names(self):
        r=correlate({"procedures":[{"signature":"Sub Foo()","address":"0047A770"}]},[{"procedure_va":"0047A771","target_va":"0047A772","kind":"rel32"}])
        self.assertEqual(r["rows"][0]["source_status"],"SOURCE_VA_NOT_IN_LISTING")
        self.assertEqual(r["rows"][0]["target_status"],"TARGET_VA_NOT_IN_LISTING")

if __name__=="__main__": unittest.main()
