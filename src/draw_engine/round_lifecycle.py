"""Pure effect plans for legacy round lifecycle operations.

This module models observed SQL effects only. It performs no persistence and
does not infer whether an operation is allowed from the current round state.
"""
from __future__ import annotations

from dataclasses import dataclass

CANCELLED_STATUS = 254
CLOSED_STATUS = 255
SALES_STATUS = 1
FINAL_PROGRAM_SITUATION = 4
FINALIZATION_SENTINEL = 255
RESTARTED_ACTION_CODES = (10, 12)
CANCEL_AUDIT_FIELDS = (
    "ID_Rodada",
    "Dt_Cancelamento",
    "Cd_Usuario",
    "Motivo",
)


@dataclass(frozen=True)
class RoundLifecyclePlan:
    """Describes effects without executing them.

    A None value means that the corresponding field is not changed by the
    observed operation. This distinction matters because status 255 is used
    both by normal completion and by interruption, with different side effects.
    """

    operation: str
    status_value: int | None
    interrupted_value: bool | None
    set_finished_at: bool
    presale_enabled_value: bool | None
    mark_all_actions_except_255_played: bool
    reset_action_codes_to_pending: tuple[int, ...]
    program_situation_value: int | None
    cancellation_audit_fields: tuple[str, ...]


def cancel_round_plan() -> RoundLifecyclePlan:
    """Observed dbo.sp_CancelaRodada behavior.

    Sets status 254 and inserts Rodadas_Canceladas audit fields. It does not
    directly change Fl_Interrompida, Dt_FimRodada, pre-sale, or action flags.
    """
    return RoundLifecyclePlan(
        operation="CANCEL",
        status_value=CANCELLED_STATUS,
        interrupted_value=None,
        set_finished_at=False,
        presale_enabled_value=None,
        mark_all_actions_except_255_played=False,
        reset_action_codes_to_pending=(),
        program_situation_value=None,
        cancellation_audit_fields=CANCEL_AUDIT_FIELDS,
    )


def interrupt_round_plan() -> RoundLifecyclePlan:
    """Observed dbo.sp_InterrompeRodada behavior."""
    return RoundLifecyclePlan(
        operation="INTERRUPT",
        status_value=CLOSED_STATUS,
        interrupted_value=True,
        set_finished_at=True,
        presale_enabled_value=False,
        mark_all_actions_except_255_played=True,
        reset_action_codes_to_pending=(),
        program_situation_value=None,
        cancellation_audit_fields=(),
    )


def restart_sales_plan() -> RoundLifecyclePlan:
    """Observed dbo.sp_RestartaVendaRodada behavior."""
    return RoundLifecyclePlan(
        operation="RESTART_SALES",
        status_value=SALES_STATUS,
        interrupted_value=False,
        set_finished_at=False,
        presale_enabled_value=None,
        mark_all_actions_except_255_played=False,
        reset_action_codes_to_pending=RESTARTED_ACTION_CODES,
        program_situation_value=None,
        cancellation_audit_fields=(),
    )


def finalize_round_plan() -> RoundLifecyclePlan:
    """Observed dbo.sp_FinalizaRodada effects.

    The procedure itself does not set StatusRodada or Fl_Interrompida. The
    preceding winner procedure controls the status transition to 255.
    """
    return RoundLifecyclePlan(
        operation="FINALIZE",
        status_value=None,
        interrupted_value=None,
        set_finished_at=True,
        presale_enabled_value=None,
        mark_all_actions_except_255_played=True,
        reset_action_codes_to_pending=(),
        program_situation_value=FINAL_PROGRAM_SITUATION,
        cancellation_audit_fields=(),
    )
