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
        if not isinstance(operation, str) or operation not in PROCEDURES:
            raise ValueError("operação de ciclo de vida desconhecida")
        if isinstance(id_rodada, bool) or not isinstance(id_rodada, int):
            raise TypeError("id_rodada deve ser int")
        if not -(2**31) <= id_rodada <= 2**31 - 1:
            raise ValueError("id_rodada fora do intervalo SQL INT")

        import pyodbc

        # No explicit client transaction is introduced. The procedure remains
        # responsible for its own SQL statements and server-side semantics.
        connection = pyodbc.connect(self._connection_string, autocommit=True)
        cursor = None
        try:
            cursor = connection.cursor()
            cursor.execute(f"{{CALL {PROCEDURES[operation]} (?)}}", id_rodada)
            return int(cursor.rowcount)
        finally:
            try:
                if cursor is not None:
                    cursor.close()
            finally:
                connection.close()

    def finalize_round(self, id_rodada: int) -> int:
        return self._execute("finalize", id_rodada)

    def restart_sale(self, id_rodada: int) -> int:
        return self._execute("restart_sale", id_rodada)

    def interrupt_round(self, id_rodada: int) -> int:
        return self._execute("interrupt", id_rodada)
