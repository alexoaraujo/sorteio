"""Modelo de domínio de rodadas independente de Qt/SQL.

Não implementa sorteio aleatório nem autenticação/licenciamento. A autorização
legítima é uma dependência externa obrigatória do coordenador.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from datetime import datetime
from decimal import Decimal
from enum import Enum, auto
from typing import Optional
from uuid import UUID, uuid4


class RoundState(Enum):
    WAITING_CONFIGURATION = auto()
    READY = auto()
    PREPARING = auto()
    WAITING_SCHEDULE = auto()
    COUNTDOWN = auto()
    DRAWING = auto()
    PAUSED = auto()
    CANCELLING = auto()
    FINALIZING = auto()
    FINISHED = auto()
    ERROR = auto()


class RoundEvent(Enum):
    CONFIGURATION_LOADED = auto()
    START_REQUESTED = auto()
    ROUND_PREPARED = auto()
    SCHEDULE_REACHED = auto()
    DRAW_CONFIRMED = auto()
    PAUSE_CONFIRMED = auto()
    RESUME_CONFIRMED = auto()
    CANCEL_REQUESTED = auto()
    CANCEL_CONFIRMED = auto()
    DRAW_FINISHED = auto()
    FINALIZATION_CONFIRMED = auto()
    FAILED = auto()


class InvalidTransition(RuntimeError):
    pass


@dataclass(frozen=True)
class RoundContext:
    round_id: Optional[int] = None
    scheduled_at: Optional[datetime] = None
    server_now: Optional[datetime] = None
    ticket_price: Decimal = Decimal("0.00")
    accumulated_prize: Decimal = Decimal("0.00")
    correlation_id: UUID = field(default_factory=uuid4)


_TRANSITIONS = {
    (RoundState.WAITING_CONFIGURATION, RoundEvent.CONFIGURATION_LOADED): RoundState.READY,
    (RoundState.READY, RoundEvent.START_REQUESTED): RoundState.PREPARING,
    (RoundState.PREPARING, RoundEvent.ROUND_PREPARED): RoundState.WAITING_SCHEDULE,
    (RoundState.WAITING_SCHEDULE, RoundEvent.SCHEDULE_REACHED): RoundState.COUNTDOWN,
    (RoundState.COUNTDOWN, RoundEvent.DRAW_CONFIRMED): RoundState.DRAWING,
    (RoundState.DRAWING, RoundEvent.PAUSE_CONFIRMED): RoundState.PAUSED,
    (RoundState.PAUSED, RoundEvent.RESUME_CONFIRMED): RoundState.DRAWING,
    (RoundState.DRAWING, RoundEvent.CANCEL_REQUESTED): RoundState.CANCELLING,
    (RoundState.PAUSED, RoundEvent.CANCEL_REQUESTED): RoundState.CANCELLING,
    (RoundState.CANCELLING, RoundEvent.CANCEL_CONFIRMED): RoundState.FINISHED,
    (RoundState.DRAWING, RoundEvent.DRAW_FINISHED): RoundState.FINALIZING,
    (RoundState.FINALIZING, RoundEvent.FINALIZATION_CONFIRMED): RoundState.FINISHED,
}


@dataclass
class RoundStateMachine:
    state: RoundState = RoundState.WAITING_CONFIGURATION
    history: list[tuple[RoundState, RoundEvent, RoundState]] = field(default_factory=list)

    def apply(self, event: RoundEvent) -> RoundState:
        if event is RoundEvent.FAILED:
            if self.state in (RoundState.FINISHED, RoundState.WAITING_CONFIGURATION):
                raise InvalidTransition(f"Falha não permitida no estado {self.state.name}")
            old = self.state
            self.state = RoundState.ERROR
            self.history.append((old, event, self.state))
            return self.state
        target = _TRANSITIONS.get((self.state, event))
        if target is None:
            raise InvalidTransition(f"Evento {event.name} inválido em {self.state.name}")
        old = self.state
        self.state = target
        self.history.append((old, event, target))
        return target


@dataclass(frozen=True)
class DrawCommand:
    round_id: int
    ball_value: int
    cancel_requested: bool = False

    def __post_init__(self) -> None:
        if type(self.round_id) is not int or self.round_id <= 0:
            raise ValueError("ID_Rodada deve ser inteiro positivo")
        if type(self.ball_value) is not int or not 1 <= self.ball_value <= 90:
            raise ValueError("Bola sorteada deve ser inteiro entre 1 e 90")
        if type(self.cancel_requested) is not bool:
            raise TypeError("cancel_requested deve ser Boolean")



@dataclass(frozen=True)
class DrawResult:
    play_id: Optional[int]
    players_to_complete: int
    card_reference: Optional[str]
    round_finished: bool

    def __post_init__(self) -> None:
        if self.play_id is not None and (type(self.play_id) is not int or self.play_id <= 0):
            raise ValueError("play_id deve ser None ou inteiro positivo")
        if type(self.players_to_complete) is not int or self.players_to_complete < 0:
            raise ValueError("players_to_complete deve ser inteiro não negativo")
        if self.card_reference is not None and not isinstance(self.card_reference, str):
            raise TypeError("card_reference deve ser None ou texto")
        if type(self.round_finished) is not bool:
            raise TypeError("round_finished deve ser Boolean")


def validate_money(value: Decimal) -> Decimal:
    if not value.is_finite() or value < 0:
        raise ValueError("Valor monetário deve ser finito e não negativo")
    return value.quantize(Decimal("0.01"))
