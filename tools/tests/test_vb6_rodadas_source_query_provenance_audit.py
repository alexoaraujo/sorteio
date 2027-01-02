from pathlib import Path
import unittest
from tools.vb6_rodadas_source_query_provenance_audit import audit
ROOT=Path(__file__).resolve().parents[2]
def f(rel):return ROOT/rel
class RodadasSourceQueryProvenanceTests(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.result=audit(
   f('Sorteio/Sorteio.exe'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-986-RODADAS-VTABLE-REGISTRATION-20270102.json'),
   f('Sorteio/decompile/Sorteio.txt'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-988-ALL-EIGHT-RODADAS-BUILDER-FORMULAS-20270102.json'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-995-RODADAS-DBBINGO-DDL-REFERENCE-20270102.sql'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-996-RODADA-CONFIG-DDL-REFERENCE-20270102.sql'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-996-ADO-RECORDSET-SOURCE-OPEN-TYPELIB-REFERENCE-20270102.json'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-943-RECORDSET-CLASS-DESCRIPTOR-TYPELIB-EVIDENCE.json'),
   f('reconstruction/dbBingo-schema-manifest.json'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-960-FRMSORTEIORANDOMICO-VTABLE-FIELD70-20270102.json'),
   f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-957-ME-FIELD70-COMMANDTEXT-20270102.json'))
 def test_all_eight_queries_and_source_calls(self):
  self.assertEqual(self.result['status'],'EIGHT_RODADAS_SOURCE_QUERIES_AND_INPUT_PROVENANCE_RECONCILED')
  self.assertEqual(self.result['counts']['builders'],8)
  self.assertEqual(self.result['counts']['source_property_put_calls'],20)
  self.assertEqual(self.result['counts']['source_property_get_calls'],12)
  self.assertEqual(self.result['counts']['recordset_open_calls'],8)
 def test_standard_base_and_accumulator_origins(self):
  q=self.result['source_query_families']['standard']
  self.assertIn('Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada',q)
  self.assertIn('(Select Vl_Acumulado From Rodada_Config)',q)
  self.assertIn('not dbo.Rodadas.Vl_Acumulado',self.result['field_origin_conclusions']['A'])
 def test_guaranteed_query_reads_config_floors(self):
  q=self.result['source_query_families']['guaranteed']
  self.assertIn('Select Vl_Linha, Vl_Bingo, Vl_Acumulado',q)
  self.assertIn('From Rodada_Config',q)
  self.assertIn('Rodada_Config.Vl_Linha',self.result['field_origin_conclusions']['LI'])
  self.assertIn('Rodada_Config.Vl_Bingo',self.result['field_origin_conclusions']['BI'])
 def test_config_schema_exposes_cardinality_and_null_risks(self):
  c=self.result['ddl_crosswalk']['Rodada_Config']
  self.assertFalse(c['primary_key_present'])
  self.assertFalse(c['unique_constraint_present'])
  self.assertTrue(c['Vl_Acumulado']['nullable'])
  self.assertTrue(c['Vl_Linha']['nullable'])
  self.assertTrue(c['Vl_Bingo']['nullable'])
  self.assertGreaterEqual(len(self.result['runtime_risks']),3)
 def test_physical_rodadas_accumulator_is_not_formula_input(self):
  self.assertIn('not dbo.Rodadas.Vl_Acumulado',self.result['field_origin_conclusions']['A'])
if __name__=='__main__':unittest.main()

