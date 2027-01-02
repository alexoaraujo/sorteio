import unittest
from tools.vb6_all_rodadas_symbolic_sql_audit import build_sql
class AllRodadasSymbolicSqlTests(unittest.TestCase):
 def test_standard_template_serializes_seven_fields_and_id(self):
  fields=['Vl_Linha','Vl_Bingo','Vl_Acumulado','Vl_IR','Vl_Meta','Vl_Clube','Vl_ReceitaBruta']
  formulas={x:'FORMULA_'+x for x in fields}
  template='UPDATE Rodadas SET Vl_Linha = <currency_1>, Vl_Bingo = <currency_2>,  Vl_Acumulado = <currency_3>, Vl_IR = <currency_4>, Vl_Meta = <currency_5>, Vl_Clube = <currency_6>, Vl_ReceitaBruta = <currency_7> Where Id_Rodada = <ID_Rodada>'
  out=build_sql(template,fields,formulas)
  self.assertEqual(out.count('rtcReplace(__vbaStrCy('),7)
  self.assertTrue(out.endswith('Where Id_Rodada = __vbaStrI4(Me+0x70)'))
 def test_guaranteed_template_serializes_three_fields(self):
  fields=['Vl_Linha','Vl_Bingo','Vl_Acumulado'];formulas={x:'FORMULA_'+x for x in fields}
  template='UPDATE Rodadas SET Vl_Linha = <currency_1>, Vl_Bingo = <currency_2>,  Vl_Acumulado = <currency_3> Where Id_Rodada = <ID_Rodada>'
  out=build_sql(template,fields,formulas)
  self.assertEqual(out.count('rtcReplace(__vbaStrCy('),3)
  self.assertIn('FORMULA_Vl_Acumulado',out)
 def test_rejects_missing_placeholder(self):
  with self.assertRaises(ValueError):build_sql('UPDATE Rodadas SET x=1',['Vl_Linha'],{'Vl_Linha':'1'})
if __name__=='__main__':unittest.main()
