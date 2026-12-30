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


if __name__ == "__main__":
    unittest.main()
