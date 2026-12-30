import sys
import types
import unittest
from unittest.mock import MagicMock, patch

from sorteio_frame_4d0750.lifecycle_repository import PROCEDURES, RoundLifecycleRepository


class RoundLifecycleContractTests(unittest.TestCase):
    def test_only_three_observed_lifecycle_procedures_are_exposed(self):
        self.assertEqual(
            PROCEDURES,
            {
                "finalize": "dbo.sp_FinalizaRodada",
                "restart_sale": "dbo.sp_RestartaVendaRodada",
                "interrupt": "dbo.sp_InterrompeRodada",
            },
        )

    def test_connection_string_required(self):
        with self.assertRaises(ValueError):
            RoundLifecycleRepository(" ")

    def test_invalid_id_rejected_before_database_import(self):
        repository = RoundLifecycleRepository("not-used-in-unit-tests")
        for invalid in (True, "12", 1.5):
            with self.subTest(invalid=invalid), self.assertRaises(TypeError):
                repository.finalize_round(invalid)

    def test_sql_int_bounds(self):
        repository = RoundLifecycleRepository("not-used-in-unit-tests")
        for invalid in (-(2**31) - 1, 2**31):
            with self.subTest(invalid=invalid), self.assertRaises(ValueError):
                repository.finalize_round(invalid)

    def test_unknown_operation_rejected(self):
        repository = RoundLifecycleRepository("not-used-in-unit-tests")
        with self.assertRaises(ValueError):
            repository._execute("invented", 1)

    def test_execute_failure_still_closes_cursor_and_connection(self):
        cursor = MagicMock()
        cursor.execute.side_effect = RuntimeError("provider failure")
        connection = MagicMock()
        connection.cursor.return_value = cursor
        fake_pyodbc = types.SimpleNamespace(connect=MagicMock(return_value=connection))
        repository = RoundLifecycleRepository("isolated-test-only")

        with patch.dict(sys.modules, {"pyodbc": fake_pyodbc}):
            with self.assertRaisesRegex(RuntimeError, "provider failure"):
                repository.finalize_round(10)

        cursor.close.assert_called_once_with()
        connection.close.assert_called_once_with()

    def test_each_method_calls_only_its_allowlisted_procedure(self):
        cursor = MagicMock()
        cursor.rowcount = 1
        connection = MagicMock()
        connection.__enter__.return_value = connection
        connection.cursor.return_value = cursor
        fake_pyodbc = types.SimpleNamespace(connect=MagicMock(return_value=connection))
        repository = RoundLifecycleRepository("isolated-test-only")

        with patch.dict(sys.modules, {"pyodbc": fake_pyodbc}):
            self.assertEqual(repository.finalize_round(10), 1)
            self.assertEqual(repository.restart_sale(11), 1)
            self.assertEqual(repository.interrupt_round(12), 1)

        self.assertEqual(fake_pyodbc.connect.call_count, 3)
        self.assertEqual(cursor.close.call_count, 3)
        self.assertEqual(connection.close.call_count, 3)
        self.assertEqual(
            [call.args for call in cursor.execute.call_args_list],
            [
                ("{CALL dbo.sp_FinalizaRodada (?)}", 10),
                ("{CALL dbo.sp_RestartaVendaRodada (?)}", 11),
                ("{CALL dbo.sp_InterrompeRodada (?)}", 12),
            ],
        )
        self.assertEqual(
            [call.kwargs for call in fake_pyodbc.connect.call_args_list],
            [{"autocommit": True}] * 3,
        )


if __name__ == "__main__":
    unittest.main()
