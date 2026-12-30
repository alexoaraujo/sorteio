"""Pure contract recovered from the legacy IniciaRodada VB6 routine.

The cmdPlay_Click dialog branches pass WORD -1 for the interrupted-sale path
and WORD 0 for the new-round path. No database access occurs in this module.
"""
from __future__ import annotations


CONTINUE_INTERRUPTED_SALE: int = -1
START_NEW_ROUND: int = 0

# Observed local ByRef output values: initial -1 at 004BA9F2; explicit
# failure writes 0 at 004BAE20; early exit 004BABD8 preserves initial -1.
INITIAL_BYREF_OUTPUT: int = -1
EXPLICIT_FAILURE_BYREF_OUTPUT: int = 0
SLOT_7C0_FALSE_EARLY_EXIT_OUTPUT: int = -1


def should_enter_existing_round_path(arg_c: int, latest_round_id: int, form_round_id: int) -> bool:
    """Mirror (Not arg_C) And (latestRoundId = formRoundId) for a VB6 WORD."""
    if isinstance(arg_c, bool) or not isinstance(arg_c, int):
        raise TypeError("arg_c deve ser WORD inteiro")
    if not -32768 <= arg_c <= 32767:
        raise ValueError("arg_c fora do intervalo WORD signed")
    if isinstance(latest_round_id, bool) or not isinstance(latest_round_id, int):
        raise TypeError("latest_round_id deve ser int")
    if isinstance(form_round_id, bool) or not isinstance(form_round_id, int):
        raise TypeError("form_round_id deve ser int")
    if not -(2**31) <= latest_round_id <= 2**31 - 1:
        raise ValueError("latest_round_id fora do intervalo signed SQL INT")
    if not -(2**31) <= form_round_id <= 2**31 - 1:
        raise ValueError("form_round_id fora do intervalo signed SQL INT")

    not_arg_c = (~arg_c) & 0xFFFF
    not_arg_c_boolean = not_arg_c != 0
    same_round = latest_round_id == form_round_id
    # Bitwise &, rather than short-circuit and, mirrors the recovered VB
    # Variant And after both operands have been evaluated.
    return bool(not_arg_c_boolean & same_round)


def should_call_sp_nova_rodada(arg_c: int, slot_7c0_result: bool) -> bool:
    """Mirror arg_C == 0 And slot(Me+7C0), without naming the slot's meaning."""
    if isinstance(arg_c, bool) or not isinstance(arg_c, int):
        raise TypeError("arg_c deve ser WORD inteiro")
    if not -32768 <= arg_c <= 32767:
        raise ValueError("arg_c fora do intervalo WORD signed")
    if not isinstance(slot_7c0_result, bool):
        raise TypeError("slot_7c0_result deve ser bool")
    return bool((arg_c == 0) & slot_7c0_result)
