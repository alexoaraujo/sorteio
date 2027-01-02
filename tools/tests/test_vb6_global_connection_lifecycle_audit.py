import unittest
from tools.vb6_global_connection_lifecycle_audit import parse_procedure_index,map_procedure,extract_procedure,CONNECTION15_IID

class GlobalConnectionAuditTests(unittest.TestCase):
 def test_maps_constructor_site_to_nearest_preceding_procedure(self):
  entries=parse_procedure_index("ProcA Address: 00401000\nProcB Address: 00402000\nProcC Address: 00403000")
  self.assertEqual(map_procedure(entries,0x00402500),"ProcB")
  self.assertEqual(map_procedure(entries,0x00400100),"(no preceding procedure index entry)")

 def test_extracts_named_helper_body(self):
  src="Public Sub Proc_X\n  GetSetting\nEnd Sub\nPublic Sub Proc_Y\n  SaveSetting\nEnd Sub"
  self.assertIn("GetSetting",extract_procedure(src,"Proc_X"))
  self.assertNotIn("SaveSetting",extract_procedure(src,"Proc_X"))

 def test_connection15_iid_is_stable(self):
  self.assertEqual(CONNECTION15_IID,"00000515-0000-0010-8000-00AA006D2EA4")

if __name__=="__main__":unittest.main()
