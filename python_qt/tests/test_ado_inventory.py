import unittest

from python_qt.ado_contracts import Direction
from python_qt.ado_inventory import ADO_CALL_SITES, ADO_COMMANDS, CommandType, get_command, validate_call_site_coverage, validate_command_inventory


class AdoInventoryTests(unittest.TestCase):
    def test_inventory_contains_sixteen_command_binders(self):
        self.assertEqual(len(ADO_COMMANDS), 16)

    def test_all_command_kinds_are_typed_enum_values(self):
        from python_qt.ado_inventory import CommandType
        self.assertTrue(all(isinstance(command.command_type, CommandType) for command in ADO_COMMANDS))

    def test_parameterless_recordset_queries_are_present(self):
        for name in ("rsAcompProgramacao", "rsQtJogadorRodada", "rsInfoRodadaAtual"):
            with self.subTest(name=name):
                command = get_command(name)
                self.assertEqual(command.parameters, ())
                self.assertEqual(command.command_type, 1)


    def test_programming_monitoring_query_projects_advance_sale_flag(self):
        command = get_command("rsAcompProgramacao")
        self.assertIn("Fl_HabilitarVendaAntecipada", command.command_text)
        self.assertIn("Fl_HabilitarPreVenda", command.command_text)
        self.assertIn("Data > getDate()", command.command_text)
        self.assertIn("Situacao <> 2", command.command_text)

    def test_server_date_query_keeps_unknown_command_type(self):
        command = get_command("Dt_Servidor")
        self.assertEqual(command.command_type, 0)
        self.assertEqual(command.parameters, ())

    def test_programming_status_update_is_adcmdtext(self):
        command = get_command("sp_AtualizaSituacaoProgramacao")
        self.assertIs(command.command_type, CommandType.TEXT)
        self.assertEqual(command.command_text, "UPDATE Programacao SET Situacao = ? WHERE Data = ?")
        self.assertEqual([p.name for p in command.parameters], ["Situacao", "Data"])

    def test_round_status_context_is_inline_sql_not_stored_procedure(self):
        command = get_command("sp_AtuStatusRodada")
        self.assertEqual(command.command_type, 1)
        self.assertTrue(command.command_text.startswith("Update Rodadas Set StatusRodada"))

    def test_cartela_purchase_context_and_command_text_differ(self):
        command = get_command("sp_CompraCartelas")
        self.assertEqual(command.command_type, 4)
        self.assertEqual(command.command_text, "sp_EfetivaCompraCartelas")

    def test_pause_and_status_queries_have_parameterized_recordset_binders(self):
        self.assertEqual(get_command("rsPausa").command_type, 1)
        self.assertEqual(get_command("VerStatusRodada").command_type, 1)
        for name in ("rsPausa", "VerStatusRodada"):
            with self.subTest(name=name):
                self.assertEqual(get_command(name).parameters[0].name, "ID_Rodada")

    def test_config_procedure_uses_input_output_parameters(self):
        command = get_command("sp_AtuInfoRodada_Config")
        self.assertEqual([p.direction for p in command.parameters], [Direction.INPUT_OUTPUT] * 3)
        self.assertEqual([p.ado_type for p in command.parameters], ["adDate", "adInteger", "adInteger"])

    def test_status_procedure_parameter_order_and_types(self):
        command = get_command("sp_AtuStatusRodada")
        self.assertEqual(
            [(p.name, p.ado_type, p.direction) for p in command.parameters],
            [
                ("StatusRodada", "adTinyInt", Direction.INPUT),
                ("Fl_Interrompida", "adInteger", Direction.INPUT),
                ("ID_Rodada", "adInteger", Direction.INPUT),
            ],
        )

    def test_single_id_procedures_keep_one_integer_input(self):
        for name in ("sp_FinalizaRodada", "sp_InterrompeRodada", "sp_RestartaVendaRodada", "sp_AtuTempoRodada"):
            with self.subTest(name=name):
                command = get_command(name)
                self.assertEqual(len(command.parameters), 1)
                self.assertEqual(command.parameters[0].name, "ID_Rodada")
                self.assertEqual(command.parameters[0].ado_type, "adInteger")
                self.assertEqual(command.parameters[0].direction, Direction.INPUT)

    def test_call_site_coverage_matches_all_binders(self):
        validate_call_site_coverage()
        self.assertEqual(set(ADO_CALL_SITES), {command.context for command in ADO_COMMANDS})

    def test_sorteio_execute_and_recordset_open_call_sites_are_exact(self):
        self.assertEqual(
            ADO_CALL_SITES["sp_SORTEIO"].command_execute,
            ("0x0049FC95", "0x004A08EB"),
        )
        self.assertEqual(
            ADO_CALL_SITES["rsPausa"].recordset_open,
            ("0x004A2C9D",),
        )
        self.assertEqual(
            ADO_CALL_SITES["Dt_Servidor"].recordset_open,
            ("0x004A211A",),
        )

    def test_inventory_validation_detects_drift(self):
        command = get_command("sp_NovaRodada")
        validate_command_inventory(command)
        altered = type(command)(
            command.context, command.command_text, command.command_type, command.binder_va,
            tuple(reversed(command.parameters)), command.evidence
        )
        with self.assertRaises(ValueError):
            validate_command_inventory(altered)


if __name__ == "__main__":
    unittest.main()
