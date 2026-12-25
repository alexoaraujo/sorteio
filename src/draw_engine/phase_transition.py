"""Pure game-phase transition model derived from sp_SORTEIO_Ganhadores."""
from __future__ import annotations
from dataclasses import dataclass
from typing import Iterable

END_PHASE = 255

class PhaseTransitionError(ValueError):
    pass

@dataclass(frozen=True)
class GameAction:
    code: int
    order: int
    played: bool

@dataclass(frozen=True)
class PhaseTransition:
    status: int
    cd_jogada: int
    fim_rodada: bool
    mark_played_code: int | None

def decide_phase_transition(current_status: int,
                            has_winner: bool,
                            actions: Iterable[GameAction]) -> PhaseTransition:
    """Choose the next unplayed non-255 action by Ordem, never by numeric code.

    This is a pure decision function. Persistence and event idempotency belong
    to the transactional application service, not this helper.
    """
    if type(current_status) is not int:
        raise PhaseTransitionError("current status must be an integer")
    values = list(actions)
    if any(type(a.code) is not int or type(a.order) is not int or
           type(a.played) is not bool for a in values):
        raise PhaseTransitionError("actions require integer code/order and boolean played")
    orders = [a.order for a in values]
    if len(orders) != len(set(orders)):
        raise PhaseTransitionError("action order must be unique for deterministic transition")
    if any(a.code < 0 for a in values):
        raise PhaseTransitionError("action codes must be non-negative")
    if not has_winner:
        return PhaseTransition(current_status, current_status, False, None)
    pending = sorted((a for a in values if not a.played and a.code != END_PHASE),
                     key=lambda a: a.order)
    if pending:
        next_action = pending[0]
        return PhaseTransition(next_action.code, next_action.code, False, next_action.code)
    return PhaseTransition(END_PHASE, END_PHASE, True, END_PHASE)
