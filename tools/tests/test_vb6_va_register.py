import unittest
from tools.vb6_va_register import build
class VARegisterTests(unittest.TestCase):
 def test_joins_only_by_va_and_keeps_provenance(self):
  listing={"procedures":[{"object":"F","signature":"Sub A()","address":"47A770","address_source":"signature_comment","line_start":1},{"object":"F","signature":"Sub B()","address":"47A800","address_source":"procedure_name","line_start":2}]}
  cg=[{"procedure_va":"0047A770","target_va":"0047A800","kind":"rel32"}]
  ml=[{"kind":"native_jmp","target_va":"0047A800","form":"F","manifest_name":"B"},{"kind":"other","target_va":"0047A770"}]
  r=build(listing,cg,ml); rows={x["va"]:x for x in r["rows"]}
  self.assertEqual(rows["0047A770"]["callgraph_source_edges"],1)
  self.assertEqual(rows["0047A800"]["callgraph_target_edges"],1)
  self.assertEqual(rows["0047A800"]["methodlink_native_jmp_rows"],1)
  self.assertEqual(rows["0047A800"]["evidence_status"],"LISTING_HEURISTIC_ADDRESS")
 def test_empty(self):
  self.assertEqual(build({"procedures":[]},[],[])["rows"],[])
if __name__=="__main__":unittest.main()
