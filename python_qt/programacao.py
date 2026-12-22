"""Regras puras de programação recuperadas do formulário VB6."""
from __future__ import annotations
from dataclasses import dataclass, replace
from datetime import datetime, timedelta
from typing import Iterable, Sequence
import re

CAMPOS_PROGRAMACAO = ("Data", "Vl_Cartela", "Vl_Serie", "Vl_Linha", "Vl_Bingo", "Qt_BolaMaxima", "TipoSerie", "Qt_CartJogador", "TipoRodada", "Fl_HabilitarPreVenda", "Situacao")
INTERVALO_MINIMO_INCONSISTENCIA_SEGUNDOS = 420
# CDate("00:00:00") no VB6 é a data OLE zero (30/12/1899), não
# qualquer data civil cujo horário seja meia-noite.
DATA_VB6_ZERO = datetime(1899, 12, 30)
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
    # Projeção da consulta rsAcompProgramacao; None representa NULL/ausência
    # de informação, sem presumir um default que o SQL não documenta.
    fl_habilitar_venda_antecipada: bool | None = None

def dentro_do_periodo(atual: datetime, final: datetime) -> bool:
    return atual <= final

def proximo_horario(atual: datetime, intervalo_minutos: int | float) -> datetime:
    # MS-VBAL DateAdd arredonda Number ao intervalo inteiro mais próximo.
    # Python round usa empate para o par; o caso exato de meio intervalo
    # ainda requer comparação diferencial com o runtime VB6.
    minutos_inteiros = round(intervalo_minutos)
    return atual + timedelta(minutes=minutos_inteiros)

def diferenca_inconsistente(anterior: datetime, atual: datetime, limite_segundos: int = 420) -> bool:
    # DateDiff("s") conta fronteiras de segundo, não trunca a duração total.
    # Remover microssegundos de cada extremo reproduz a diferença dos
    # componentes temporais inteiros, inclusive em intervalos negativos.
    anterior_segundo = anterior.replace(microsecond=0)
    atual_segundo = atual.replace(microsecond=0)
    delta = atual_segundo - anterior_segundo
    segundos = delta.days * 86400 + delta.seconds
    return segundos < limite_segundos

def avaliar_inconsistencias(registros: Sequence[Programacao]) -> list[Programacao]:
    saida, anterior = [], None
    for registro in registros:
        if anterior is None or anterior == DATA_VB6_ZERO:
            saida.append(registro)  # a rotina original pula e preserva a flag existente
        else:
            saida.append(replace(registro, fl_inconsistente=diferenca_inconsistente(anterior, registro.data)))
        anterior = registro.data
    return saida

def vb6_val(valor: str | int | float) -> float:
    """Aproxima Val do VB6: lê prefixo numérico e ignora o sufixo inválido.

    Suporta decimal com ponto, sinal, expoente, hexadecimal (&H) e octal (&O).
    A vírgula não é separador decimal para Val. Não substitui validação
    binária do runtime VB6; mantém a semântica relevante do formulário.
    """
    texto = str(valor).lstrip()
    if not texto:
        return 0.0
    sign = 1
    unsigned = texto
    if unsigned[:1] in ("+", "-"):
        if unsigned[0] == "-":
            sign = -1
        unsigned = unsigned[1:]
    if unsigned[:2].lower() == "&h":
        match = re.match(r"&[hH]([0-9A-Fa-f]+)", unsigned)
        return float(sign * int(match.group(1), 16)) if match else 0.0
    if unsigned[:2].lower() == "&o":
        match = re.match(r"&[oO]([0-7]+)", unsigned)
        return float(sign * int(match.group(1), 8)) if match else 0.0
    match = re.match(r"(?:\d+(?:\.\d*)?|\.\d+)(?:[Ee][+-]?\d+)?", unsigned)
    if not match:
        return 0.0
    try:
        return sign * float(match.group(0))
    except ValueError:
        return 0.0


def validar_quantidade_bolas(valor: str | int | float) -> float:
    """Valida os limites inclusivos 15..90 usando semântica prefixal de Val."""
    numero = vb6_val(valor)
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
