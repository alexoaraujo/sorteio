import unittest
from tools.vb6_rodadas_all_builder_formula_audit import METHODS
class RodadasAllBuilderFormulaTests(unittest.TestCase):
 def test_all_eight_methods_are_covered(self):
  self.assertEqual(len(METHODS),8)
 def test_total_native_fmul_count(self):
  self.assertEqual(sum(len(x['fmul']) for x in METHODS.values()),56)
 def test_four_standard_and_four_guaranteed(self):
  self.assertEqual(sum(x['kind']=='standard' for x in METHODS.values()),4)
  self.assertEqual(sum(x['kind']=='guaranteed' for x in METHODS.values()),4)
 def test_forty_currency_bstr_conversions_are_expected(self):
  self.assertEqual(sum(len(x['field_slots']) for x in METHODS.values()),40)
 def test_guaranteed_methods_have_floor_checks(self):
  self.assertTrue(all(x['clamp'] for x in METHODS.values() if x['kind']=='guaranteed'))
 def test_standard_input_provenance_is_query_derived(self):
  for x in METHODS.values():
   if x['kind']=='standard':
    self.assertIn('Qt_Cartelas * Vl_Cartela',x['base'])
    self.assertIn('Rodada_Config.Vl_Acumulado',x['state'])
 def test_guaranteed_inputs_are_rodada_config_and_derived_base(self):
  for x in METHODS.values():
   if x['kind']=='guaranteed':
    self.assertIn('Qt_Cartelas * Vl_Cartela',x['base'])
    self.assertIn('Rodada_Config.Vl_Acumulado',x['state'])
 def test_active_direct_helpers_are_29_and_33(self):
  self.assertEqual([p for p,x in METHODS.items() if p in ('Proc_15_29_4C4800','Proc_15_33_4CA3A0')],['Proc_15_29_4C4800','Proc_15_33_4CA3A0'])
if __name__=='__main__':unittest.main()
