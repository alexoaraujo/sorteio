import unittest

from python_qt.senha_mes_structure import (
    BASSENHAMES_PROCEDURES,
    FRMSENHAMES_EVENTS,
    validate_inventory,
)
from python_qt.senha_mes_ui import SenhaMesFormModel, SenhaMesSubmission


class SenhaMesStructureTests(unittest.TestCase):
    def test_seven_static_procedures_are_catalogued(self):
        validate_inventory()
        self.assertEqual(len(BASSENHAMES_PROCEDURES), 7)
        self.assertEqual(BASSENHAMES_PROCEDURES[0].entry_va, "00489B40")
        self.assertEqual(BASSENHAMES_PROCEDURES[-1].entry_va, "0048FEA0")

    def test_form_event_addresses_are_catalogued(self):
        self.assertEqual(FRMSENHAMES_EVENTS["cmdOK_Click"], "004902C0")
        self.assertEqual(FRMSENHAMES_EVENTS["Form_Load"], "00490700")

    def test_caption_tracks_attempt_number(self):
        self.assertEqual(SenhaMesFormModel().caption, "Senha do Mês")
        self.assertEqual(
            SenhaMesFormModel(tentativa=2).caption,
            "Senha do Mês (2ª tentativa)",
        )

    def test_submit_only_transfers_input_and_closes(self):
        form = SenhaMesFormModel()
        form.set_text("valor-de-teste")
        submitted = form.submit()
        self.assertEqual(submitted, SenhaMesSubmission("valor-de-teste"))
        self.assertTrue(form.closed)
        self.assertEqual(form.text, "")
        with self.assertRaises(RuntimeError):
            form.set_text("novo valor")

    def test_cancel_discards_input(self):
        form = SenhaMesFormModel()
        form.set_text("valor-sintetico")
        form.cancel()
        self.assertTrue(form.closed)
        self.assertEqual(form.text, "")

    def test_invalid_attempt_number_is_rejected(self):
        with self.assertRaises(ValueError):
            SenhaMesFormModel(tentativa=0)


if __name__ == "__main__":
    unittest.main()
