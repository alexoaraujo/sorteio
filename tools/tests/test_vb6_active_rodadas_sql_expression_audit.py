import unittest
from tools.vb6_active_rodadas_sql_expression_audit import METHODS,GLOBAL_BSTR
class ActiveRodadasSqlExpressionTests(unittest.TestCase):
 def test_two_active_paths(self):
  self.assertEqual(set(METHODS),{'Proc_15_29_4C4800','Proc_15_33_4CA3A0'})
 def test_global_commandtext_slot(self):
  self.assertEqual(GLOBAL_BSTR,'0x004DC094')
 def test_standard_path_formula_field_order(self):
  self.assertEqual(list(METHODS['Proc_15_29_4C4800']['expressions']),['Vl_Linha','Vl_Bingo','Vl_Acumulado','Vl_IR','Vl_Meta','Vl_Clube','Vl_ReceitaBruta'])
 def test_active_standard_input_provenance(self):
  x=METHODS['Proc_15_29_4C4800']
  self.assertIn('Qt_Cartelas * Vl_Cartela',x['base'])
  self.assertIn('Rodada_Config.Vl_Acumulado',x['state'])
 def test_active_guaranteed_input_provenance(self):
  x=METHODS['Proc_15_33_4CA3A0']
  self.assertIn('Qt_Cartelas * Vl_Cartela',x['base'])
  self.assertIn('Rodada_Config.Vl_Acumulado',x['state'])
 def test_guaranteed_path_contains_floors(self):
  self.assertTrue(METHODS['Proc_15_33_4CA3A0']['expressions']['Vl_Linha'].startswith('MAX('))
  self.assertTrue(METHODS['Proc_15_33_4CA3A0']['expressions']['Vl_Bingo'].startswith('MAX('))
if __name__=='__main__':unittest.main()
