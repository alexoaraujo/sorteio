import unittest
from tools.vb6_tiporodada_dispatch_audit import EXPECTED_LABELS,CALLS
class TipoRodadaDispatchTests(unittest.TestCase):
 def test_numeric_label_map(self):
  self.assertEqual(EXPECTED_LABELS,{0:'Teste',1:'Especial',2:'Padrão',3:'Prêmio Garantido',4:'Especial (Prêmio Garantido)'})
 def test_dispatch_callsite_count(self):
  self.assertEqual(len(CALLS),4)
 def test_two_distinct_internal_vtable_offsets(self):
  self.assertEqual({v for v in CALLS.values()},{0x784,0x794})
if __name__=='__main__':unittest.main()
