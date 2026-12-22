"""Contratos de repositório e implementação em memória para testes."""
from __future__ import annotations
from datetime import datetime
from .programacao import Programacao


class InMemoryProgramacaoRepository:
    """Fake de teste. Não representa SQL Server nem oferece transação."""
    def __init__(self, registros=()):
        self.registros = list(registros)
        self.operations: list[tuple] = []

    def delete_interval(self, inicio: datetime, fim: datetime) -> None:
        self.operations.append(("delete", inicio, fim))
        self.registros = [r for r in self.registros if not inicio <= r.data <= fim]

    def insert(self, registro: Programacao) -> None:
        self.operations.append(("insert", registro.data))
        self.registros.append(registro)
