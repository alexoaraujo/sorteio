import unittest
from pathlib import Path
from tools.vb6_rodada_config_accumulator_sync_audit import audit
ROOT=Path(__file__).resolve().parents[2]
def f(x):return ROOT/x
class RodadaConfigAccumulatorSyncTests(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.r=audit(f('Sorteio/Sorteio.exe'),f('Sorteio/decompile/Sorteio.txt'),f('Sorteio/decompile/Sorteio.bas'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-951-ADO-CONNECTION15-TYPELIB-EVIDENCE.json'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-960-FRMSORTEIORANDOMICO-VTABLE-FIELD70-20270102.json'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-989-TIPORODADA-FORMULA-DISPATCH-20270102.json'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-995-RODADAS-DBBINGO-DDL-REFERENCE-20270102.sql'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-996-RODADA-CONFIG-DDL-REFERENCE-20270102.sql'))
 def test_update_writer_and_execute_callsite(self):
  self.assertEqual(self.r['status'],'RODADA_CONFIG_ACCUMULATOR_SYNC_WRITER_RECONCILED')
  self.assertEqual(self.r['execution']['callsite_va'],'0x004CD858')
  self.assertEqual(self.r['execution']['vtable_byte_offset'],'0x40')
 def test_type_2_and_3_only_gate(self):
  self.assertEqual([x['value'] for x in self.r['branch_gate']['executes_for']],[2,3])
  self.assertEqual([x['value'] for x in self.r['branch_gate']['bypasses_for']],[0,1,4])
 def test_update_copies_rodadas_to_config(self):
  self.assertEqual(self.r['write_semantics']['target'],'Rodada_Config.Vl_Acumulado')
  self.assertEqual(self.r['write_semantics']['source'],'Rodadas.Vl_Acumulado')
  self.assertFalse(self.r['write_semantics']['join_predicate_between_config_and_rodadas'])
 def test_rodadas_id_is_identity_primary_key_and_source_is_nonnull(self):
  d=self.r['ddl_contract']
  self.assertTrue(d['Rodadas.ID_Rodada']['identity'])
  self.assertEqual(d['Rodadas.primary_key_field'],'ID_Rodada')
  self.assertEqual(d['Rodadas.Vl_Acumulado']['default'],'0')
  self.assertFalse(d['Rodadas.Vl_Acumulado']['nullable'])
 def test_no_config_insert_literal_in_decompiled_bas(self):
  self.assertEqual(self.r['source_scan']['BAS_update_literal_count'],1)
  self.assertEqual(self.r['source_scan']['BAS_insert_into_Rodada_Config_literal_count'],0)
 def test_config_nullability_and_no_unique_key(self):
  self.assertTrue(self.r['ddl_contract']['Rodada_Config.Vl_Acumulado']['nullable'])
  self.assertFalse(self.r['ddl_contract']['Rodada_Config.primary_key'])
  self.assertFalse(self.r['ddl_contract']['Rodada_Config.unique_constraint'])
if __name__=='__main__':unittest.main()
