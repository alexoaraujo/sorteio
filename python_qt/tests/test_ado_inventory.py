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

    def test_static_com_ado_member_contracts(self):
        from python_qt.ado_contracts import (
            ADO_MEMBER_CONTRACTS,
            get_ado_member,
            validate_ado_member_contracts,
        )

        validate_ado_member_contracts()
        self.assertEqual(len(ADO_MEMBER_CONTRACTS), 11)
        self.assertEqual(
            (get_ado_member("Connection15", "Execute").slot,
             get_ado_member("Connection15", "Execute").dispid,
             get_ado_member("Connection15", "Execute").argument_count),
            (0x40, 0x0006, 4),
        )
        self.assertEqual(
            (get_ado_member("Recordset15", "Source").slot,
             get_ado_member("Recordset15", "Source").invocation),
            (0x70, "property_put"),
        )
        self.assertEqual(
            (get_ado_member("Recordset15", "Open").slot,
             get_ado_member("Recordset15", "Open").argument_count),
            (0xA0, 5),
        )
        self.assertEqual(
            (get_ado_member("Recordset15", "Filter").slot,
             get_ado_member("Recordset15", "Filter").dispid),
            (0xC0, 0x0406),
        )
        self.assertEqual(
            (get_ado_member("Recordset15", "EOF").slot,
             get_ado_member("Recordset15", "EOF").dispid,
             get_ado_member("Recordset15", "EOF").argument_count),
            (0x50, 0x03EE, 1),
        )
        self.assertEqual(get_ado_member("Recordset15", "AddNew").slot, 0x78)
        self.assertEqual(
            get_ado_member("Recordset15", "Collect", slot=0xFC).invocation,
            "property_get",
        )
        self.assertEqual(
            get_ado_member("Recordset15", "Collect", slot=0x100).invocation,
            "property_put",
        )
        self.assertEqual(get_ado_member("Recordset15", "Update").slot, 0xAC)
        self.assertEqual(get_ado_member("Recordset15", "Sort").slot, 0xD4)
        with self.assertRaises(ValueError):
            get_ado_member("Recordset15", "Collect")
        with self.assertRaises(KeyError):
            get_ado_member("Connection15", "Open")


if __name__ == "__main__":
    unittest.main()
