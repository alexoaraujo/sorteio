import unittest
from tools.vb6_connection15_execute_sql_fragment_audit import extract_sql_fragments
class ConnectionExecuteSqlFragmentsTests(unittest.TestCase):
 def test_extracts_sql_fragments(self):
  lines=['Public Sub Demo() '+chr(39)+'401000','loc_00401010: var_20 = "UPDATE Rodada SET Status ="']
  rows=["call_va,interface,member,status"]
  for i in range(17):
   va=0x401020+i*0x10
   lines.append(f"loc_{va:08X}: Unknown_VTable_Call[eax+40h]")
   rows.append(f"{va:08X},Connection15,Execute,confirmed")
  lines.append("End Sub")
  report=extract_sql_fragments("\n".join(lines),"\n".join(rows))
  self.assertEqual(report["counts"]["connection15_execute_calls"],17)
  self.assertEqual(report["calls"][0]["sql_literal_fragments"],["UPDATE Rodada SET Status ="])
 def test_rejects_incomplete_inventory(self):
  with self.assertRaisesRegex(ValueError,"expected 17"):
   extract_sql_fragments("","call_va,interface,member\n00401020,Connection15,Execute")
if __name__=="__main__":unittest.main()
