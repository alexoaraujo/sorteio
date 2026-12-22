"""Regras puras de programação recuperadas do formulário VB6."""
from __future__ import annotations
from dataclasses import dataclass, replace
from datetime import datetime, timedelta
from typing import Iterable, Sequence

CAMPOS_PROGRAMACAO = ("Data", "Vl_Cartela", "Vl_Serie", "Vl_Linha", "Vl_Bingo", "Qt_BolaMaxima", "TipoSerie", "Qt_CartJogador", "TipoRodada", "Fl_HabilitarPreVenda", "Situacao")
INTERVALO_MINIMO_INCONSISTENCIA_SEGUNDOS = 420
BOLA_MINIMA, BOLA_MAXIMA = 15, 90

@dataclass(frozen=True, slots=True)
class Programacao:
    data: datetime
    vl_cartela: object
    vl_serie: object
    vl_linha: object
    vl_bingo: object
    qt_bola_maxima: int
    tipo_serie: int
    qt_cart_jogador: int
    tipo_rodada: int
    fl_habilitar_pre_venda: bool = True
    situacao: int = 0
    fl_inconsistente: bool = False

def dentro_do_periodo(atual: datetime, final: datetime) -> bool:
    return atual <= final

def proximo_horario(atual: datetime, intervalo_minutos: int | float) -> datetime:
    return atual + timedelta(minutes=intervalo_minutos)

def diferenca_inconsistente(anterior: datetime, atual: datetime, limite_segundos: int = 420) -> bool:
    # DateDiff("s", anterior, atual) < 420; não usar diferença absoluta.
    return int((atual - anterior).total_seconds()) < limite_segundos

def avaliar_inconsistencias(registros: Sequence[Programacao]) -> list[Programacao]:
    saida, anterior = [], None
    for registro in registros:
        if anterior is None or anterior.time() == datetime.min.time():
            saida.append(registro)  # a rotina original pula e preserva a flag existente
        else:
            saida.append(replace(registro, fl_inconsistente=diferenca_inconsistente(anterior, registro.data)))
        anterior = registro.data
    return saida

def validar_quantidade_bolas(valor: str | int | float) -> int:
    # Faixa confirmada; conversão lexical é estrita até implementar Val do VB6.
    try:
        numero = int(str(valor).strip())
    except (TypeError, ValueError) as exc:
        raise ValueError("Quantidade de bolas deve ser um inteiro.") from exc
    if not BOLA_MINIMA <= numero <= BOLA_MAXIMA:
        raise ValueError("Quantidade de bolas deve estar entre 15 e 90.")
    return numero

def substituir_intervalo(existentes: Iterable[Programacao], novos: Iterable[Programacao], inicio: datetime, fim: datetime) -> list[Programacao]:
    """Substituição inclusiva em memória; não executa DELETE nem SQL."""
    if fim < inicio:
        raise ValueError("O fim do intervalo não pode anteceder o início.")
    mantidos = [r for r in existentes if not inicio <= r.data <= fim]
    adicionados = [r for r in novos if inicio <= r.data <= fim]
    return sorted([*mantidos, *adicionados], key=lambda r: r.data)
