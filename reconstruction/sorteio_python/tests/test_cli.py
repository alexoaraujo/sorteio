import contextlib
import io
import os
import sys
import unittest
from types import SimpleNamespace
from unittest.mock import patch

from sorteio_frame_4d0750 import __main__ as cli


class CliOutputTests(unittest.TestCase):
    def test_register_output_does_not_include_cartela(self):
        repository = SimpleNamespace(
            register_ball=lambda round_id, ball, cancel: SimpleNamespace(
                cd_jogada=10,
                qt_jogadores_para_bater=2,
                fim_rodada=0,
                cartela="DADO-QUE-NAO-DEVE-SER-IMPRESSO",
            )
        )
        output = io.StringIO()
        with patch.object(sys, "argv", [
            "sorteio", "register-ball", "--round", "1",
            "--ball", "45", "--cancel", "0", "--confirm-write",
        ]), patch.dict(os.environ, {
            "SORTEIO_SQLSERVER_CONNECTION_STRING": "Driver=mock;"
        }), patch.object(cli, "SorteioRepository", return_value=repository):
            with contextlib.redirect_stdout(output):
                self.assertEqual(cli.main(), 0)

        self.assertNotIn("DADO-QUE-NAO-DEVE-SER-IMPRESSO", output.getvalue())
        self.assertNotIn("Cartela", output.getvalue())
        self.assertIn("Cd_Jogada=10", output.getvalue())


class CliWriteGateTests(unittest.TestCase):
    def test_missing_confirmation_blocks_repository_construction(self):
        with patch.object(sys, "argv", [
            "sorteio", "register-ball", "--round", "1", "--ball", "45"
        ]), patch.dict(os.environ, {
            "SORTEIO_SQLSERVER_CONNECTION_STRING": "Driver=mock;"
        }), patch.object(cli, "SorteioRepository") as repository:
            with self.assertRaises(SystemExit) as raised:
                cli.main()

        self.assertEqual(raised.exception.code, 2)
        repository.assert_not_called()

    def test_missing_connection_string_blocks_repository_construction(self):
        with patch.object(sys, "argv", [
            "sorteio", "register-ball", "--round", "1", "--ball", "45",
            "--confirm-write",
        ]), patch.dict(os.environ, {}, clear=True), patch.object(
            cli, "SorteioRepository"
        ) as repository:
            with self.assertRaises(SystemExit) as raised:
                cli.main()

        self.assertEqual(raised.exception.code, 2)
        repository.assert_not_called()


if __name__ == "__main__":
    unittest.main()
