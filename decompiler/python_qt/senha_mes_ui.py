"""Modelo de apresentação não operacional para a antiga frmSenhaMes.

Este módulo apenas modela o ciclo de vida da janela e a entrega do texto
ao serviço de autorização legítimo. Não gera, deriva, valida ou persiste
credenciais e não registra o texto digitado.
"""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class SenhaMesSubmission:
    value: str


class SenhaMesFormModel:
    """Estado mínimo da tela VB6 frmSenhaMes, independente de Qt."""

    def __init__(self, tentativa: int = 1) -> None:
        if tentativa < 1:
            raise ValueError("tentativa deve ser positiva")
        self.tentativa = tentativa
        self.text = ""
        self.closed = False

    @property
    def caption(self) -> str:
        if self.tentativa > 1:
            return f"Senha do Mês ({self.tentativa}ª tentativa)"
        return "Senha do Mês"

    def set_text(self, value: str) -> None:
        self._ensure_open()
        self.text = value

    def submit(self) -> SenhaMesSubmission:
        """Entrega o valor ao chamador; nenhuma decisão de autorização é tomada."""
        self._ensure_open()
        result = SenhaMesSubmission(self.text)
        self.text = ""
        self.closed = True
        return result

    def cancel(self) -> None:
        self._ensure_open()
        self.text = ""
        self.closed = True

    def _ensure_open(self) -> None:
        if self.closed:
            raise RuntimeError("formulário já encerrado")
