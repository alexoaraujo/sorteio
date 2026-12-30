"""Adapters for the observed dbBingo round lifecycle procedures.

The stored procedures remain the sole owners of business rules and DML.
This module does not reproduce their table updates in application code.

Evidence boundary (AUD-663/AUD-664): VB6 VA 0x004A3EE0 in Rotinas contains
``sp_FinalizaRodada``; VA 0x004AA570 contains ``sp_InterrompeRodada``.
The restart-sale binder is also correlated: VA 0x004AAF50 is
``Rotinas.Proc_14_10_4AAF50`` and contains ``sp_RestartaVendaRodada``.
All three ADO inventory entries record ID_Rodada/adInteger/Input/size 4. The restart-sale call site is conditional; arg_C is documented as a signed Int16 zero/nonzero guard, but its business meaning remains unresolved. Exact COM dispatch contracts remain unresolved.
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

        # autocommit=True is an adapter implementation choice that avoids
        # adding an outer client transaction. It does not establish the legacy
        # VB6 transaction boundary; that still requires the original SQL/COM
        # execution path and server-side procedure source.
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
