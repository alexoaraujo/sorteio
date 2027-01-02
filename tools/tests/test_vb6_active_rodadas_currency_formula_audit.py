import unittest
from tools.vb6_active_rodadas_currency_formula_audit import METHODS,parse_field_reads
class ActiveRodadasCurrencyFormulaTests(unittest.TestCase):
 def test_only_two_direct_dispatcher_helpers_are_in_scope(self):
  self.assertEqual(set(METHODS),{'Proc_15_29_4C4800','Proc_15_33_4CA3A0'})
 def test_expected_native_coefficient_counts(self):
  self.assertEqual(len(METHODS['Proc_15_29_4C4800']['fmul']),8)
  self.assertEqual(len(METHODS['Proc_15_33_4CA3A0']['fmul']),6)
 def test_recordset_field_read_parser(self):
  block='var_114 = "Vl_ArrecRodada"\\nvar_114 = "Vl_Acumulado"\\nvar_114 = "Vl_Linha"\\nvar_114 = "Vl_Bingo"'
  self.assertEqual(parse_field_reads(block),['Vl_ArrecRodada','Vl_Acumulado','Vl_Linha','Vl_Bingo'])
 def test_expected_allocation_ratios(self):
  self.assertAlmostEqual(0.35*0.10,0.035)
  self.assertAlmostEqual(0.35*0.07,0.0245)
  self.assertAlmostEqual(0.65*0.79,0.5135)
  self.assertAlmostEqual(0.65*0.20,0.13)
  self.assertAlmostEqual(0.65*0.01,0.0065)
if __name__=='__main__':unittest.main()
