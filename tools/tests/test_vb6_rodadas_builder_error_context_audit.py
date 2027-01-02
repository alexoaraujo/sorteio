import unittest
from tools.vb6_rodadas_builder_error_context_audit import NAMES
class RodadasBuilderErrorContextTests(unittest.TestCase):
 def test_eight_builder_error_contexts_are_covered(self):self.assertEqual(len(NAMES),8)
 def test_both_formula_families_are_covered(self):
  self.assertIn('CalcValoresPadraoOLD',NAMES.values())
  self.assertIn('CalcValoresPremioGarantido',NAMES.values())
 def test_expected_names_are_unique(self):self.assertEqual(len(set(NAMES.values())),8)
if __name__=='__main__':unittest.main()
