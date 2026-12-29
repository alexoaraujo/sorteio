import unittest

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

    def test_unknown_operation_rejected(self):
        repository = RoundLifecycleRepository("not-used-in-unit-tests")
        with self.assertRaises(ValueError):
            repository._execute("invented", 1)


if __name__ == "__main__":
    unittest.main()
