"""Adapters for the observed dbBingo round lifecycle procedures.

The stored procedures remain the sole owners of business rules and DML.
This module does not reproduce their table updates in application code.
"""
from __future__ import annotations

from typing import Final

PROCEDURES: Final[dict[str, str]] = {
    "finalize": "dbo.sp_FinalizaRodada",
    "restart_sale": "dbo.sp_RestartaVendaRodada",
    "interrupt": "dbo.sp_InterrompeRodada",
}


class RoundLifecycleRepository:
    def __init__(self, connection_string: str) -> None:
        if not isinstance(connection_string, str) or not connection_string.strip():
            raise ValueError("connection_string não pode ser vazia")
        self._connection_string = connection_string

    def _execute(self, operation: str, id_rodada: int) -> int:
        if operation not in PROCEDURES:
            raise ValueError("operação de ciclo de vida desconhecida")
        if isinstance(id_rodada, bool) or not isinstance(id_rodada, int):
            raise TypeError("id_rodada deve ser int")

        import pyodbc

        with pyodbc.connect(self._connection_string, autocommit=True) as connection:
            cursor = connection.cursor()
            cursor.execute(f"{{CALL {PROCEDURES[operation]} (?)}}", id_rodada)
            return int(cursor.rowcount)

    def finalize_round(self, id_rodada: int) -> int:
        return self._execute("finalize", id_rodada)

    def restart_sale(self, id_rodada: int) -> int:
        return self._execute("restart_sale", id_rodada)

    def interrupt_round(self, id_rodada: int) -> int:
        return self._execute("interrupt", id_rodada)
