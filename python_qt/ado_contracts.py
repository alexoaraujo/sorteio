"""Contrato ADO estático de sp_SORTEIO; não executa comandos nem acessa banco."""
from __future__ import annotations
from dataclasses import dataclass
from enum import Enum


class Direction(Enum):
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
    ParameterSpec("ID_Rodada", "adInteger", Direction.INPUT, note="ID da rodada"),
    ParameterSpec("BolaSorteada", "adUnsignedTinyInt", Direction.INPUT, note="bola atual"),
    ParameterSpec("Fl_Cancelar", "adInteger", Direction.INPUT, note="VB6 fornece Variant Boolean; coerção provider/SQL pendente"),
    ParameterSpec("Cd_Jogada", "adInteger", Direction.OUTPUT, note="cliente copia para inteiro de 16 bits"),
    ParameterSpec("Qt_JogadoresParaBater", "adInteger", Direction.OUTPUT, note="cliente copia para inteiro de 16 bits"),
    ParameterSpec("Cartela", "adVarChar", Direction.OUTPUT, size=255, note="saída textual"),
    ParameterSpec("FimRodada", "adInteger", Direction.OUTPUT, note="cliente converte para Boolean"),
)


def validate_parameter_contract(actual: tuple[ParameterSpec, ...]) -> None:
    if actual != SP_SORTEIO_PARAMETERS:
        raise ValueError("Contrato ADO divergente do inventário estático")
