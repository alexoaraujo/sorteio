"""Inventário estrutural estático de basSenhaMes/frmSenhaMes.

Metadados derivados de INVENTARIO_ESTRUTURAL_SENHA.csv.
Não contém implementação do algoritmo de autorização.
"""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True)
class ProcedureRecord:
    module: str
    entry_va: str
    export_name: str
    ret_va: str
    stack_cleanup_bytes: int
    observed_arg_slots: int
    listing_instructions: int
    listing_calls: int
    has_error_handler: bool


BASSENHAMES_PROCEDURES = (
    ProcedureRecord("basSenhaMes.bas", "00489B40", "Proc_8_0_489B40", "0048D1D4", 12, 3, 3329, 364, True),
    ProcedureRecord("basSenhaMes.bas", "0048D1E0", "Proc_8_1_48D1E0", "0048D720", 8, 2, 344, 47, True),
    ProcedureRecord("basSenhaMes.bas", "0048D730", "Proc_8_2_48D730", "0048DDC3", 4, 1, 397, 46, True),
    ProcedureRecord("basSenhaMes.bas", "0048DDD0", "Proc_8_3_48DDD0", "0048F495", 8, 2, 1276, 150, True),
    ProcedureRecord("basSenhaMes.bas", "0048F4B0", "Proc_8_4_48F4B0", "0048F840", 12, 3, 244, 30, True),
    ProcedureRecord("basSenhaMes.bas", "0048F850", "Proc_8_5_48F850", "0048FE8E", 12, 2, 394, 42, True),
    ProcedureRecord("basSenhaMes.bas", "0048FEA0", "Proc_8_6_48FEA0", "004902B5", 0, 0, 272, 36, True),
)

FRMSENHAMES_EVENTS = {
    "Form_Load": "00490700",
    "cmdOK_Click": "004902C0",
    "Proc_9_2_490AB0": "00490AB0",
}


def validate_inventory() -> None:
    """Falha se houver endereço duplicado ou metadado estrutural impossível."""
    entries = [item.entry_va for item in BASSENHAMES_PROCEDURES]
    names = [item.export_name for item in BASSENHAMES_PROCEDURES]
    if len(entries) != len(set(entries)):
        raise ValueError("endereço de entrada duplicado")
    if len(names) != len(set(names)):
        raise ValueError("nome de procedimento duplicado")
    for item in BASSENHAMES_PROCEDURES:
        if item.listing_instructions <= 0 or item.listing_calls < 0:
            raise ValueError(f"contagem inválida em {item.export_name}")
        if item.stack_cleanup_bytes < 0 or item.observed_arg_slots < 0:
            raise ValueError(f"contrato de pilha inválido em {item.export_name}")
