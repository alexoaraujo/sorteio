import unittest
from tools.vb6_rodadas_ddl_sql_crosswalk_audit import parse_schema
from pathlib import Path
class RodadasDdlSqlCrosswalkTests(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.fixture=Path('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-995-RODADAS-DBBINGO-DDL-REFERENCE-20270102.sql')
  cls.schema=parse_schema(cls.fixture)
 def test_identity_primary_key(self):
  self.assertEqual(self.schema['primary_key'],'ID_Rodada')
  self.assertTrue(self.schema['columns']['ID_Rodada']['identity'])
  self.assertEqual(self.schema['columns']['ID_Rodada']['type'],'int')
 def test_money_field_nullability(self):
  for name in ['Vl_Linha','Vl_Bingo','Vl_Acumulado']:
   self.assertEqual(self.schema['columns'][name]['type'],'money')
   self.assertFalse(self.schema['columns'][name]['nullable'])
  for name in ['Vl_IR','Vl_Meta','Vl_Clube','Vl_ReceitaBruta']:
   self.assertEqual(self.schema['columns'][name]['type'],'money')
   self.assertTrue(self.schema['columns'][name]['nullable'])
 def test_defaults_and_typoflag(self):
  self.assertEqual(self.schema['defaults']['TipoRodada']['value'],'0')
  self.assertEqual(self.schema['defaults']['Fl_Interrompida']['value'],'0')
  self.assertEqual(self.schema['tp_flag']['base_type'],'smallint')
 def test_full_table_reference_shape(self):
  self.assertEqual(len(self.schema['columns']),38)
  self.assertEqual(self.schema['default_count'],22)
if __name__=='__main__':unittest.main()
