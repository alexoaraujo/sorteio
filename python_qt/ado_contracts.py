"""Contrato ADO observado estaticamente em qryBINGO.bas.

Os valores e direções abaixo foram recuperados da rotina Proc_11_0_49EF10
(VA 0x0049EF10). Não executa SQL nem depende de conexão.
"""
from __future__ import annotations

from dataclasses import dataclass
from enum import Enum


class Direction(str, Enum):
    INPUT = "input"
    OUTPUT = "output"
    INPUT_OUTPUT = "input_output"


@dataclass(frozen=True)
class ParameterSpec:
    name: str
    ado_type: str
    direction: Direction
    size: int = 0
    note: str = ""


SP_SORTEIO_PARAMETERS = (
    ParameterSpec("ID_Rodada", "adInteger", Direction.INPUT,
                  note="arg_8; valor de 32 bits; qryBINGO.bas 0x0049F1B1–0x0049F207"),
    ParameterSpec("BolaSorteada", "adUnsignedTinyInt", Direction.INPUT,
                  note="arg_C; byte; qryBINGO.bas 0x0049F331–0x0049F387"),
    ParameterSpec("Fl_Cancelar", "adInteger", Direction.INPUT,
                  note="arg_10; palavra; qryBINGO.bas 0x0049F4B1–0x0049F509"),
    ParameterSpec("Cd_Jogada", "adInteger", Direction.OUTPUT,
                  note="arg_14; qryBINGO.bas 0x0049F63F–0x0049F697"),
    ParameterSpec("Qt_JogadoresParaBater", "adInteger", Direction.OUTPUT,
                  note="arg_18; qryBINGO.bas 0x0049F7C1–0x0049F819"),
    ParameterSpec("Cartela", "adVarChar", Direction.OUTPUT, size=255,
                  note="arg_1C; qryBINGO.bas 0x0049F943–0x0049F99F"),
    ParameterSpec("FimRodada", "adInteger", Direction.OUTPUT,
                  note="arg_20; qryBINGO.bas 0x0049FAC9–0x0049FB21; divergência com SQL smallint"),
)
