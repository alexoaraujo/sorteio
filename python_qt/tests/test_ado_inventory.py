import unittest

from python_qt.ado_contracts import Direction
from python_qt.ado_inventory import ADO_COMMANDS, get_command, validate_command_inventory


class AdoInventoryTests(unittest.TestCase):
    def test_inventory_contains_ten_recovered_commands(self):
        self.assertEqual(len(ADO_COMMANDS), 10)

    def test_sp_sorteio_matches_recovered_vb6_binder_contract(self):
        command = get_command("sp_SORTEIO")
        self.assertEqual(command.binder_va, "0x0049EF10")
        self.assertEqual(
            [(p.name, p.ado_type, p.direction, p.size) for p in command.parameters],
            [
                ("ID_Rodada", "adInteger", Direction.INPUT, 0),
                ("BolaSorteada", "adUnsignedTinyInt", Direction.INPUT, 0),
                ("Fl_Cancelar", "adInteger", Direction.INPUT, 0),
                ("Cd_Jogada", "adInteger", Direction.OUTPUT, 0),
                ("Qt_JogadoresParaBater", "adInteger", Direction.OUTPUT, 0),
                ("Cartela", "adVarChar", Direction.OUTPUT, 255),
                ("FimRodada", "adInteger", Direction.OUTPUT, 0),
            ],
        )

    def test_inline_programming_update_is_adcmdtext(self):
        command = get_command("UPDATE Programacao SET Situacao = ? WHERE Data = ?")
        self.assertEqual(command.command_type, 1)
        self.assertEqual([p.name for p in command.parameters], ["Situacao", "Data"])

    def test_config_procedure_uses_input_output_parameters(self):
        command = get_command("sp_AtuInfoRodada_Config")
        self.assertEqual([p.direction for p in command.parameters], [Direction.INPUT_OUTPUT] * 3)
        self.assertEqual([p.ado_type for p in command.parameters], ["adDate", "adInteger", "adInteger"])

    def test_round_status_update_is_adcmdtext_and_parameterized(self):
        command = get_command("UPDATE Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?")
        self.assertEqual(command.command_type, 1)
        self.assertEqual(
            [(p.name, p.ado_type, p.direction) for p in command.parameters],
            [
                ("StatusRodada", "adTinyInt", Direction.INPUT),
                ("Fl_Interrompida", "adInteger", Direction.INPUT),
                ("ID_Rodada", "adInteger", Direction.INPUT),
            ],
        )

    def test_sp_atu_status_rodada_is_not_a_command_text(self):
        with self.assertRaises(KeyError):
            get_command("sp_AtuStatusRodada")

    def test_single_id_procedures_keep_one_integer_input(self):
        for name in ("sp_FinalizaRodada", "sp_InterrompeRodada", "sp_RestartaVendaRodada", "sp_AtuTempoRodada"):
            with self.subTest(name=name):
                command = get_command(name)
                self.assertEqual(len(command.parameters), 1)
                self.assertEqual(command.parameters[0].name, "ID_Rodada")
                self.assertEqual(command.parameters[0].ado_type, "adInteger")
                self.assertEqual(command.parameters[0].direction, Direction.INPUT)

    def test_inventory_validation_detects_drift(self):
        command = get_command("sp_NovaRodada")
        validate_command_inventory(command)
        altered = type(command)(
            command.name, command.command_type, command.binder_va,
            tuple(reversed(command.parameters)), command.evidence
        )
        with self.assertRaises(ValueError):
            validate_command_inventory(altered)


if __name__ == "__main__":
    unittest.main()
