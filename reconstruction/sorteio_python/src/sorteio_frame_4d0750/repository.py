"""SQL Server adapter for the observed dbo.sp_SORTEIO contract.

Business rules remain in SQL Server. No table names or columns are guessed.
"""
from __future__ import annotations

from dataclasses import dataclass

from .vb6_compat import to_vb6_boolean, to_vb6_i2


CALL_SQL = """
DECLARE @Cd_Jogada int;
DECLARE @Qt_JogadoresParaBater int;
DECLARE @Cartela varchar(255);
DECLARE @FimRodada smallint;

EXEC dbo.sp_SORTEIO
    @Id_Rodada = ?,
    @BolaSorteada = ?,
    @Cancelar = ?,
    @Cd_Jogada = @Cd_Jogada OUTPUT,
    @Qt_JogadoresParaBater = @Qt_JogadoresParaBater OUTPUT,
    @Cartela = @Cartela OUTPUT,
    @FimRodada = @FimRodada OUTPUT;

SELECT
    @Cd_Jogada AS Cd_Jogada,
    @Qt_JogadoresParaBater AS Qt_JogadoresParaBater,
    @Cartela AS Cartela,
    @FimRodada AS FimRodada;
"""


@dataclass(frozen=True)
class SorteioResult:
    cd_jogada: int
    qt_jogadores_para_bater: int
    cartela: str
    fim_rodada: bool


class SorteioRepository:
    def __init__(self, connection_string: str) -> None:
        if not isinstance(connection_string, str) or not connection_string.strip():
            raise ValueError("connection_string não pode ser vazia")
        self._connection_string = connection_string

    def register_ball(self, id_rodada: int, bola_sorteada: int, cancelar: int = 0) -> SorteioResult:
        if isinstance(id_rodada, bool) or not isinstance(id_rodada, int):
            raise TypeError("id_rodada deve ser int")
        if not -(2**31) <= id_rodada <= 2**31 - 1:
            raise ValueError("id_rodada fora do intervalo SQL INT")
        if isinstance(bola_sorteada, bool) or not isinstance(bola_sorteada, int):
            raise TypeError("bola_sorteada deve ser int")
        if not 0 <= bola_sorteada <= 255:
            raise ValueError("bola_sorteada deve caber em SQL tinyint")
        if isinstance(cancelar, bool) or not isinstance(cancelar, int):
            raise TypeError("cancelar deve ser int")
        if not -(2**31) <= cancelar <= 2**31 - 1:
            raise ValueError("cancelar fora do intervalo SQL INT")

        import pyodbc

        # Avoid introducing an outer transaction whose semantics are not
        # evidenced in the legacy client.
        connection = pyodbc.connect(self._connection_string, autocommit=True)
        cursor = None
        try:
            cursor = connection.cursor()
            row = cursor.execute(
                CALL_SQL, id_rodada, bola_sorteada, cancelar
            ).fetchone()
            if row is None:
                raise RuntimeError("dbo.sp_SORTEIO não retornou a linha de saída")
            return SorteioResult(
                to_vb6_i2(row.Cd_Jogada),
                to_vb6_i2(row.Qt_JogadoresParaBater),
                "" if row.Cartela is None else str(row.Cartela),
                to_vb6_boolean(row.FimRodada),
            )
        finally:
            try:
                if cursor is not None:
                    cursor.close()
            finally:
                connection.close()
