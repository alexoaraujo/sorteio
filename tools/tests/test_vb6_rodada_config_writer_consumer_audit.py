import unittest
from pathlib import Path
from tools.vb6_rodada_config_writer_consumer_audit import audit
ROOT=Path(__file__).resolve().parents[2]
def f(x):return ROOT/x
class RodadaConfigWriterConsumerTests(unittest.TestCase):
 @classmethod
 def setUpClass(cls):
  cls.r=audit(f('Sorteio/Sorteio.exe'),f('reconstruction/sorteio_vb6/frmConfigGeralRodada.frm'),f('Sorteio/decompile/Sorteio.txt'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-998-RODADA-CONFIG-STORED-PROCEDURE-REFERENCE-20270102.sql'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-998-RODADA-CONFIG-SOURCE-MANIFEST-20270102.json'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-995-RODADAS-DBBINGO-DDL-REFERENCE-20270102.sql'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-996-RODADA-CONFIG-DDL-REFERENCE-20270102.sql'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-996-RODADAS-RECORDSET-SOURCE-QUERY-PROVENANCE-20270102.json'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-997-RODADA-CONFIG-ACCUMULATOR-SYNC-20270102.json'),f('decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-989-TIPORODADA-FORMULA-DISPATCH-20270102.json'))
 def test_ui_writer_covers_all_configuration_fields(self):
  self.assertEqual(len(self.r['ui_writer']['field_order']),13)
  self.assertEqual(len(self.r['ui_writer']['currency_fields']),6)
  self.assertFalse(self.r['ui_writer']['where_clause_present'])
  self.assertEqual(self.r['ui_writer']['connection_execute']['execute_callsite_va'],'0x0047CC08')
  self.assertEqual(self.r['ui_writer']['connection_execute']['vtable_byte_offset'],'0x40')
  self.assertEqual(self.r['ui_writer']['connection_execute']['command_text_push_va'],'0x0047CBF8')
  self.assertEqual(self.r['ui_writer']['post_execute_form_refresh']['callsite_va'],'0x0047CF81')
  self.assertEqual(self.r['ui_writer']['post_execute_form_refresh']['method'],'AtuInfoRodada')
  self.assertEqual(self.r['ui_writer']['command_text_final_writer']['callsite_va'],'0x0047CB21')
  self.assertEqual(self.r['ui_writer']['command_text_final_writer']['helper'],'__vbaStrMove')
 def test_scheduled_program_updates_floor_values_but_not_accumulator(self):
  x=self.r['stored_procedure_writers']['sp_AtuInfoRodada_Config']
  self.assertIn('Vl_Linha',x['updates'])
  self.assertIn('Vl_Bingo',x['updates'])
  self.assertFalse(x['updates_Vl_Acumulado'])
 def test_jackpot_resets_accumulator(self):
  self.assertIn('@BolaNum <= @Qt_BolaMaxima',self.r['stored_procedure_writers']['sp_SORTEIO_Ganhadores']['condition'])
 def test_new_round_reads_config_and_seeds_accumulator(self):
  x=self.r['consumers']['sp_NovaRodada']
  self.assertTrue(x['inserts_Vl_Acumulado'])
  self.assertEqual(x['zeroes_Vl_Acumulado_for_tipo_rodada'],[0,1])
 def test_in_sale_update_does_not_persist_accumulator(self):
  self.assertFalse(self.r['consumers']['sp_AtuConfigRodadaEmVenda']['writes_Vl_Acumulado_to_existing_round'])
 def test_singleton_assumption_is_not_enforced_by_ddl(self):
  self.assertFalse(self.r['singleton_model']['ddl_primary_key'])
  self.assertFalse(self.r['singleton_model']['ddl_unique_constraint'])
  self.assertEqual(self.r['singleton_model']['insert_into_Rodada_Config_in_fixture'],0)
if __name__=='__main__':unittest.main()
