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


@dataclass(frozen=True)
class AdoMemberContract:
    """Static COM/ADO member contract recovered from vtable + IID + typelib."""

    interface: str
    iid: str
    member: str
    slot: int
    dispid: int
    invocation: str
    argument_count: int
    evidence: str


ADO_MEMBER_CONTRACTS = (
    AdoMemberContract(
        "Connection15", "00000515-0000-0010-8000-00AA006D2EA4",
        "Execute", 0x40, 0x0006, "method", 4,
        "ADO_25_RECEPTORES_V2 + ADO_25_CALLS_PE_V2 + ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15", "0000050E-0000-0010-8000-00AA006D2EA4",
        "Source", 0x70, 0x03F3, "property_put", 1,
        "ADO_25_RECEPTORES_V2 + ADO_25_CALLS_PE_V2 + ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15", "0000050E-0000-0010-8000-00AA006D2EA4",
        "Open", 0xA0, 0x03FE, "method", 5,
        "ADO_25_RECEPTORES_V2 + ADO_25_CALLS_PE_V2 + ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15", "0000050E-0000-0010-8000-00AA006D2EA4",
        "Filter", 0xC0, 0x03F5, "property_put", 1,
        "ADO_25_RECEPTORES_V2 + ADO_25_CALLS_PE_V2 + ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15", "0000050E-0000-0010-8000-00AA006D2EA4",
        "EOF", 0x50, 0x03FA, "property_get", 0,
        "ADO_25_RECEPTORES_V2 + ADO_25_CALLS_PE_V2 + ADO_25_VTABLE_INTEGRAL",
    ),
)


def get_ado_member(interface: str, member: str) -> AdoMemberContract:
    """Return a statically documented ADO member; never invokes COM."""
    for contract in ADO_MEMBER_CONTRACTS:
        if contract.interface == interface and contract.member == member:
            return contract
    raise KeyError(f"membro ADO não catalogado: {interface}.{member}")


def validate_ado_member_contracts() -> None:
    """Reject duplicate interface/member entries and invalid slot metadata."""
    keys = [(item.interface, item.member) for item in ADO_MEMBER_CONTRACTS]
    if len(keys) != len(set(keys)):
        raise ValueError("contrato ADO duplicado")
    for item in ADO_MEMBER_CONTRACTS:
        if not item.iid or item.slot < 0 or item.dispid < 0 or item.argument_count < 0:
            raise ValueError(f"contrato ADO inválido: {item.interface}.{item.member}")
        if item.invocation not in {"method", "property_get", "property_put"}:
            raise ValueError(f"invocation inválida: {item.interface}.{item.member}")
