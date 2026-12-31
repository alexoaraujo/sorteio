"""Static ADO COM member contracts recovered from the legacy VB6 executable.

This module is descriptive metadata only. It does not create COM objects,
open recordsets, execute SQL, or connect to a database.
"""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class AdoMemberContract:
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
        "Connection15",
        "00000515-0000-0010-8000-00AA006D2EA4",
        "Execute",
        0x40,
        0x0006,
        "method",
        4,
        "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15",
        "0000050E-0000-0010-8000-00AA006D2EA4",
        "Source",
        0x70,
        0x03F3,
        "property_put",
        1,
        "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15",
        "0000050E-0000-0010-8000-00AA006D2EA4",
        "Open",
        0xA0,
        0x03FE,
        "method",
        5,
        "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15",
        "0000050E-0000-0010-8000-00AA006D2EA4",
        "Filter",
        0xC0,
        0x0406,
        "property_put",
        1,
        "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL",
    ),
    AdoMemberContract(
        "Recordset15",
        "0000050E-0000-0010-8000-00AA006D2EA4",
        "EOF",
        0x50,
        0x03EE,
        "property_get",
        0,
        "ADO_25_RECEPTORES_V2; ADO_25_CALLS_PE_V2; ADO_25_VTABLE_INTEGRAL",
    ),
)


def get_ado_member(interface: str, member: str) -> AdoMemberContract:
    for contract in ADO_MEMBER_CONTRACTS:
        if contract.interface == interface and contract.member == member:
            return contract
    raise KeyError(f"membro ADO não catalogado: {interface}.{member}")


def validate_ado_member_contracts() -> None:
    keys = [(item.interface, item.member) for item in ADO_MEMBER_CONTRACTS]
    if len(keys) != len(set(keys)):
        raise ValueError("contrato ADO duplicado")
    for item in ADO_MEMBER_CONTRACTS:
        if not item.iid or item.slot < 0 or item.dispid < 0 or item.argument_count < 0:
            raise ValueError(f"contrato ADO inválido: {item.interface}.{item.member}")
        if item.invocation not in {"method", "property_get", "property_put"}:
            raise ValueError(f"invocation inválida: {item.interface}.{item.member}")
