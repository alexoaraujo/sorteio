import unittest

from sorteio_frame_4d0750.repository import CALL_SQL, SorteioRepository


class RepositoryContractTests(unittest.TestCase):
    def test_sql_calls_only_observed_procedure_and_outputs(self):
        self.assertIn("EXEC dbo.sp_SORTEIO", CALL_SQL)
        self.assertIn("@BolaSorteada = ?", CALL_SQL)
        self.assertIn("@Cd_Jogada = @Cd_Jogada OUTPUT", CALL_SQL)
        self.assertIn("@FimRodada = @FimRodada OUTPUT", CALL_SQL)
        self.assertNotIn("INSERT INTO", CALL_SQL.upper())
        self.assertNotIn("UPDATE ", CALL_SQL.upper())

    def test_connection_string_required(self):
        with self.assertRaises(ValueError):
            SorteioRepository(" ")


if __name__ == "__main__":
    unittest.main()
