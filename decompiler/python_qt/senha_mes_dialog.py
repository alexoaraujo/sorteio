"""Diálogo PySide6 para coleta de entrada mensal; sem lógica de autorização."""
from __future__ import annotations

from PySide6.QtCore import Signal
from PySide6.QtWidgets import (
    QDialog,
    QDialogButtonBox,
    QLineEdit,
    QVBoxLayout,
)

from .senha_mes_ui import SenhaMesFormModel


class SenhaMesDialog(QDialog):
    """Equivalente visual mínimo de frmSenhaMes.

    A submissão apenas emite o texto ao chamador. O serviço autorizado
    permanece responsável por qualquer decisão; o diálogo não a reproduz.
    """

    submission_ready = Signal(str)

    def __init__(self, tentativa: int = 1, parent=None) -> None:
        super().__init__(parent)
        self.model = SenhaMesFormModel(tentativa)
        self.setWindowTitle(self.model.caption)
        self.setModal(True)

        self.input = QLineEdit(self)
        self.input.setEchoMode(QLineEdit.EchoMode.Password)
        self.input.setObjectName("txtSenha")

        self.buttons = QDialogButtonBox(
            QDialogButtonBox.StandardButton.Ok
            | QDialogButtonBox.StandardButton.Cancel,
            parent=self,
        )
        self.buttons.accepted.connect(self._submit)
        self.buttons.rejected.connect(self._cancel)

        layout = QVBoxLayout(self)
        layout.addWidget(self.input)
        layout.addWidget(self.buttons)

    def _submit(self) -> None:
        self.model.set_text(self.input.text())
        submission = self.model.submit()
        self.input.clear()
        self.submission_ready.emit(submission.value)
        self.accept()

    def _cancel(self) -> None:
        self.model.cancel()
        self.input.clear()
        self.reject()
