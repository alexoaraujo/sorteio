import unittest
from tools.vb6_connection15_execute_sql_fragment_audit import extract_sql_fragments
class ConnectionExecuteSqlFragmentsTests(unittest.TestCase):
 def test_extracts_sql_fragments(self):
  source='Public Sub Demo() '+chr(39)+'401000\nloc_00401010: var_20 = "UPDATE Rodada SET Status ="\nloc_00401020: Unknown_VTable_Call[eax+40h]\nEnd Sub'
  rows=["call_va,interface,member,status"]+[f"{0x401020+i*0x10:08X},Connection15,Execute,confirmed" for i in range(17)]
  report=extract_sql_fragments(source,"\n".join(rows))
  self.assertEqual(report["counts"]["connection15_execute_calls"],17)
  self.assertEqual(report["calls"][0]["sql_literal_fragments"],["UPDATE Rodada SET Status ="])
 def test_rejects_incomplete_inventory(self):
  with self.assertRaisesRegex(ValueError,"expected 17"):
   extract_sql_fragments("","call_va,interface,member\n00401020,Connection15,Execute")
if __name__=="__main__":unittest.main()
