import unittest

from sorteio_frame_4d0750.repository import CALL_SQL, SorteioRepository
from sorteio_frame_4d0750.vb6_compat import to_vb6_boolean, to_vb6_i2


class RepositoryContractTests(unittest.TestCase):
    def test_sql_calls_only_observed_procedure_and_outputs(self):
        self.assertIn("EXEC dbo.sp_SORTEIO", CALL_SQL)
        self.assertIn("@BolaSorteada = ?", CALL_SQL)
        self.assertIn("@Cd_Jogada = @Cd_Jogada OUTPUT", CALL_SQL)
        self.assertIn("@FimRodada = @FimRodada OUTPUT", CALL_SQL)
        self.assertNotIn("INSERT INTO", CALL_SQL.upper())
        self.assertNotIn("UPDATE ", CALL_SQL.upper())

    def test_vb6_i2_conversion_range(self):
        self.assertEqual(to_vb6_i2(32767), 32767)
        self.assertEqual(to_vb6_i2(-32768), -32768)
        with self.assertRaises(OverflowError):
            to_vb6_i2(32768)
        with self.assertRaises(OverflowError):
            to_vb6_i2(-32769)

    def test_vb6_boolean_conversion(self):
        self.assertFalse(to_vb6_boolean(0))
        self.assertTrue(to_vb6_boolean(-1))
        self.assertTrue(to_vb6_boolean(1))

    def test_sql_output_sentinels_from_recovered_procedure(self):
        import sys
        import types
        from collections import namedtuple
        from unittest.mock import MagicMock, patch

        Row = namedtuple("Row", "Cd_Jogada Qt_JogadoresParaBater Cartela FimRodada")
        cursor = MagicMock()
        cursor.execute.return_value.fetchone.return_value = Row(11, -1, "", -1)
        connection = MagicMock()
        connection.cursor.return_value = cursor
        fake_pyodbc = types.SimpleNamespace(connect=MagicMock(return_value=connection))
        repository = SorteioRepository("isolated-test-only")

        with patch.dict(sys.modules, {"pyodbc": fake_pyodbc}):
            result = repository.register_ball(10, 25)

        self.assertEqual(result.cd_jogada, 11)
        self.assertEqual(result.qt_jogadores_para_bater, -1)
        self.assertEqual(result.cartela, "")
        self.assertTrue(result.fim_rodada)
        cursor.close.assert_called_once_with()
        connection.close.assert_called_once_with()

    def test_connection_string_required(self):
        with self.assertRaises(ValueError):
            SorteioRepository(" ")

    def test_rejects_round_id_outside_sql_int_before_database_import(self):
        repository = SorteioRepository("not-used-in-unit-tests")
        for invalid in (-(2**31) - 1, 2**31):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                repository.register_ball(invalid, 1)


    def test_successful_call_closes_cursor_and_connection(self):
        import sys
        import types
        from unittest.mock import MagicMock, patch
        from collections import namedtuple

        Row = namedtuple("Row", "Cd_Jogada Qt_JogadoresParaBater Cartela FimRodada")
        cursor = MagicMock()
        cursor.execute.return_value.fetchone.return_value = Row(7, 2, "A1", 0)
        connection = MagicMock()
        fake_pyodbc = types.SimpleNamespace(connect=MagicMock(return_value=connection))
        connection.cursor.return_value = cursor
        repository = SorteioRepository("isolated-test-only")

        with patch.dict(sys.modules, {"pyodbc": fake_pyodbc}):
            result = repository.register_ball(10, 25)

        self.assertEqual(result.cd_jogada, 7)
        self.assertEqual(result.cartela, "A1")
        self.assertFalse(result.fim_rodada)
        cursor.close.assert_called_once_with()
        connection.close.assert_called_once_with()

    def test_execute_failure_still_closes_cursor_and_connection(self):
        import sys
        import types
        from unittest.mock import MagicMock, patch

        cursor = MagicMock()
        cursor.execute.side_effect = RuntimeError("provider failure")
        connection = MagicMock()
        connection.cursor.return_value = cursor
        fake_pyodbc = types.SimpleNamespace(connect=MagicMock(return_value=connection))
        repository = SorteioRepository("isolated-test-only")

        with patch.dict(sys.modules, {"pyodbc": fake_pyodbc}):
            with self.assertRaisesRegex(RuntimeError, "provider failure"):
                repository.register_ball(10, 25)

        cursor.close.assert_called_once_with()
        connection.close.assert_called_once_with()

    def test_rejects_invalid_ball_before_database_import(self):
        repository = SorteioRepository("not-used-in-unit-tests")
        with self.assertRaises(ValueError):
            repository.register_ball(1, 256)
        with self.assertRaises(TypeError):
            repository.register_ball(1, True)

    def test_rejects_cancel_flag_outside_sql_int_before_database_import(self):
        repository = SorteioRepository("not-used-in-unit-tests")
        for invalid in (-(2**31) - 1, 2**31):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                repository.register_ball(1, 1, invalid)

    def test_rejects_non_integer_cancel_flag_before_database_import(self):
        repository = SorteioRepository("not-used-in-unit-tests")
        for invalid in (True, "0", 0.5):
            with self.subTest(invalid=invalid), self.assertRaises(TypeError):
                repository.register_ball(1, 1, invalid)


if __name__ == "__main__":
    unittest.main()
