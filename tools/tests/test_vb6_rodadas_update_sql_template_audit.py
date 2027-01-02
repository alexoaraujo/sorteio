import unittest
from tools.vb6_rodadas_update_sql_template_audit import CALLS,FIELD_LITERALS,STATIC,parse_contexts
class RodadasUpdateTemplateHelpersTests(unittest.TestCase):
 def test_eight_call_sites_split_into_two_template_shapes(self):
  self.assertEqual(len(CALLS),8)
  self.assertEqual(list(CALLS.values()).count(7),4)
  self.assertEqual(list(CALLS.values()).count(3),4)
 def test_context_labels_and_named_callers_are_parsed(self):
  source='Public Sub Proc_15_24_4C1220\nfrm.Proc_15_29_4C4800(Me)\nEnd Sub\nPublic Sub Proc_15_29_4C4800\nctx = "CalcValoresPadraoSemIR"\nform = "frmSorteioRandomico"\nEnd Sub\n'
  got=parse_contexts(source)['Proc_15_29_4C4800']
  self.assertEqual(got['context_label'],'CalcValoresPadraoSemIR')
  self.assertEqual(got['owner_form'],'frmSorteioRandomico')
  self.assertEqual(got['direct_named_callers'],['Proc_15_24_4C1220'])
  self.assertEqual(got['named_callsite_lines'],[2])
 def test_field_literal_inventory(self):
  self.assertEqual(list(FIELD_LITERALS),['Vl_Linha','Vl_Bingo','Vl_Acumulado','Vl_IR','Vl_Meta','Vl_Clube','Vl_ReceitaBruta'])
  self.assertEqual(STATIC[0x004214E8],'UPDATE Rodadas SET Vl_Linha = ')
  self.assertEqual(STATIC[0x00421590],'Where Id_Rodada = ')
if __name__=='__main__':unittest.main()
