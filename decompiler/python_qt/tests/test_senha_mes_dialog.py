"""Runtime tests for the optional PySide6 frmSenhaMes dialog adapter.

These tests exercise only UI lifecycle and synthetic text transfer. They do
not implement or invoke any authorization provider.
"""
import os
import unittest

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")

from PySide6.QtWidgets import QApplication, QDialog, QLineEdit

from python_qt.senha_mes_dialog import SenhaMesDialog


class SenhaMesDialogTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.app = QApplication.instance() or QApplication([])

    def test_input_is_masked_and_submission_emits_synthetic_value(self):
        dialog = SenhaMesDialog(tentativa=2)
        emitted = []
        dialog.submission_ready.connect(emitted.append)

        self.assertEqual(dialog.windowTitle(), "Senha do Mês (2ª tentativa)")
        self.assertEqual(dialog.input.echoMode(), QLineEdit.EchoMode.Password)

        dialog.input.setText("synthetic-ui-test")
        dialog._submit()

        self.assertEqual(emitted, ["synthetic-ui-test"])
        self.assertEqual(dialog.input.text(), "")
        self.assertEqual(dialog.result(), QDialog.DialogCode.Accepted)
        self.assertTrue(dialog.model.closed)

    def test_cancel_discards_text_and_rejects_dialog(self):
        dialog = SenhaMesDialog()
        dialog.input.setText("discard-this-test-value")

        dialog._cancel()

        self.assertEqual(dialog.input.text(), "")
        self.assertEqual(dialog.result(), QDialog.DialogCode.Rejected)
        self.assertTrue(dialog.model.closed)

    def test_submit_closes_model_and_prevents_second_submission(self):
        dialog = SenhaMesDialog()
        dialog.input.setText("one-shot")
        dialog._submit()

        with self.assertRaises(RuntimeError):
            dialog._submit()


if __name__ == "__main__":
    unittest.main()
