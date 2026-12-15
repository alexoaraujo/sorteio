import unittest
from dsx_schema_crosswalk import command_contract

SCHEMA = {
    "rodadas": {"name":"Rodadas","columns":{"id_rodada","statusrodada","vl_cartela","vl_serie","qt_bolamaxima","tiposerie","qt_cartjogador"}},
    "rodada_jogadas": {"name":"Rodada_Jogadas","columns":{"id_rodada","cd_jogada","ordem","fl_jogou"}},
    "cadjogada": {"name":"CadJogada","columns":{"cd_jogada","descricao"}},
    "ganhadoresrodada": {"name":"GanhadoresRodada","columns":{"id_rodada","cd_jogada","cd_jogador","cd_cartela"}},
    "prevenda": {"name":"PreVenda","columns":{"cd_prevenda","ordem","cd_jogador","qt_cartela"}}
}
class SchemaCrosswalkTests(unittest.TestCase):
    def test_join_and_qualified_columns(self):
        row={"command_dispid":"000004D6","command":"qryBuscaJogoRodada","kind":"SQL",
             "recordset_dispid":"00000583","placeholder_count":"1",
             "sql_text":"Select Rodada_Jogadas.ID_Rodada,Rodada_Jogadas.Cd_Jogada,CadJogada.Descricao,Rodada_Jogadas.Ordem From Rodada_Jogadas left Join CadJogada ON Rodada_Jogadas.Cd_Jogada = CadJogada.Cd_Jogada Where Rodada_Jogadas.ID_Rodada = ? and Rodada_Jogadas.Fl_Jogou = 0 Order By Rodada_Jogadas.Ordem"}
        result=command_contract(row,SCHEMA)
        self.assertEqual(result["status"],"SQL_SCHEMA_MATCHED")
        self.assertEqual(result["tables"],["Rodada_Jogadas","CadJogada"])
        self.assertEqual(result["missing_qualified_columns"],[])
    def test_update_insert_delete(self):
        rows=[
          {"command_dispid":"1","command":"update","kind":"SQL","recordset_dispid":"FFFFFFFF","placeholder_count":"3","sql_text":"Update Rodadas Set Vl_Cartela = ?, Vl_Serie = ? Where ID_Rodada = ?"},
          {"command_dispid":"2","command":"insert","kind":"SQL","recordset_dispid":"FFFFFFFF","placeholder_count":"4","sql_text":"Insert Into GanhadoresRodada (ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela) VALUES (?,?,?,?)"},
          {"command_dispid":"3","command":"delete","kind":"SQL","recordset_dispid":"FFFFFFFF","placeholder_count":"0","sql_text":"Delete From PreVenda Where Cd_PreVenda = 0"}
        ]
        for row in rows:
            self.assertEqual(command_contract(row,SCHEMA)["status"],"SQL_SCHEMA_MATCHED")
    def test_missing_column_is_not_promoted(self):
        row={"command_dispid":"4","command":"bad","kind":"SQL","recordset_dispid":"FFFFFFFF",
             "placeholder_count":"0","sql_text":"Update Rodadas Set ColumnThatDoesNotExist = 1"}
        result=command_contract(row,SCHEMA)
        self.assertEqual(result["status"],"SQL_SCHEMA_MISMATCH")
        self.assertEqual(len(result["missing_dml_columns"]),1)
    def test_stored_procedure_is_signature_only(self):
        row={"command_dispid":"5","command":"sp_NovaRodada","kind":"SP","recordset_dispid":"FFFFFFFF",
             "placeholder_count":"3","sql_text":"{? = CALL dbo.sp_NovaRodada( ?, ?) }","stored_procedure":"dbo.sp_NovaRodada"}
        result=command_contract(row,SCHEMA)
        self.assertEqual(result["status"],"PROCEDURE_SIGNATURE_ONLY_BODY_ABSENT_FROM_MDF")
        self.assertFalse(result["procedure_body_in_mdf"])
if __name__=="__main__":
    unittest.main()
