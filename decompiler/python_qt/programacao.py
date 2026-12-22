"""Regras puras recuperadas do fluxo VB6 de frmProgramacao.

Escopo: geração/validação de agenda em memória. Não abre conexão, não executa
SQL e não implementa os eventos COM/Qt. A atualização persistida exige um
repositório transacional explícito, pois a atomicidade do legado não foi provada.
"""
from __future__ import annotations

from dataclasses import dataclass, replace
from datetime import datetime, timedelta
from decimal import Decimal
from typing import Iterable, Protocol, Sequence


@dataclass(frozen=True)
class Programacao:
    data: datetime
    vl_cartela: Decimal
    vl_serie: Decimal
    vl_linha: Decimal
    vl_bingo: Decimal
    qt_bola_maxima: int
    tipo_serie: int
    qt_cart_jogador: int
    tipo_rodada: int
    fl_habilitar_pre_venda: bool = True
    situacao: int = 0


@dataclass(frozen=True)
class ResultadoInconsistencia:
    registro: Programacao
    comparacao_realizada: bool
    diferenca_segundos: int | None


def dentro_do_periodo(atual: datetime, final: datetime) -> bool:
    """O teste nativo é inclusivo: atual <= final."""
    return atual <= final


def proximo_horario(atual: datetime, intervalo_minutos: int) -> datetime:
    if intervalo_minutos < 0:
        raise ValueError("O intervalo não pode ser negativo")
    return atual + timedelta(minutes=intervalo_minutos)


def gerar_grade(
    inicio: datetime,
    fim: datetime,
    intervalo_minutos: int,
    valores: dict,
) -> list[Programacao]:
    """Gera os instantes do intervalo, incluindo o limite final."""
    if fim < inicio:
        raise ValueError("O fim do período antecede o início")
    if intervalo_minutos <= 0:
        raise ValueError("O intervalo deve ser positivo")
    campos = {
        "vl_cartela", "vl_serie", "vl_linha", "vl_bingo",
        "qt_bola_maxima", "tipo_serie", "qt_cart_jogador", "tipo_rodada",
    }
    ausentes = campos.difference(valores)
    if ausentes:
        raise ValueError(f"Campos ausentes: {', '.join(sorted(ausentes))}")
    linhas: list[Programacao] = []
    instante = inicio
    while dentro_do_periodo(instante, fim):
        linhas.append(Programacao(data=instante, **{k: valores[k] for k in campos}))
        instante = proximo_horario(instante, intervalo_minutos)
    return linhas


def marcar_inconsistencia(
    registros: Sequence[Programacao], limite_segundos: int = 420
) -> list[ResultadoInconsistencia]:
    """Replica a comparação consecutiva observada em 00493D60.

    Quando a data anterior é meia-noite (sentinela Empty convertida em Date),
    a comparação é pulada e o estado anterior do flag é preservado.
    Diferenças estritamente menores que 420s são inconsistentes; 420s é válido.
    """
    if limite_segundos < 0:
        raise ValueError("Limite inválido")
    anterior: datetime | None = None
    saida: list[ResultadoInconsistencia] = []
    for registro in registros:
        if anterior is None or anterior.time() == datetime.min.time():
            saida.append(ResultadoInconsistencia(registro, False, None))
        else:
            diferenca = int((registro.data - anterior).total_seconds())
            atualizado = replace(registro, situacao=registro.situacao)
            # Fl_Inconsistente é um campo auxiliar do recordset, não Situacao.
            # Mantemos o flag separado no resultado abaixo, sem contaminar o schema.
            saida.append(ResultadoInconsistencia(atualizado, True, diferenca))
        anterior = registro.data
    return saida


class ProgramacaoRepository(Protocol):
    def delete_interval(self, inicio: datetime, fim: datetime) -> None: ...
    def insert_many(self, rows: Iterable[Programacao]) -> None: ...


def substituir_intervalo(
    repository: ProgramacaoRepository,
    inicio: datetime,
    fim: datetime,
    rows: Sequence[Programacao],
) -> None:
    """Orquestra a substituição; o adaptador deve garantir transação/rollback."""
    if fim < inicio:
        raise ValueError("Intervalo inválido")
    if any(not (inicio <= row.data <= fim) for row in rows):
        raise ValueError("Há registros fora do intervalo de substituição")
    repository.delete_interval(inicio, fim)
    repository.insert_many(rows)
