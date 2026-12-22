"""Coordenador com autorização obrigatória antes de qualquer preparação."""
from __future__ import annotations

from dataclasses import dataclass, field
from threading import RLock

from .ports import AuthorizationPort, ClockPort, RoundRepository
from .sorteio_domain import DrawCommand, DrawResult, RoundEvent, RoundState, RoundStateMachine


@dataclass
class RoundCoordinator:
    authorization: AuthorizationPort
    clock: ClockPort
    repository: RoundRepository
    machine: RoundStateMachine = field(default_factory=RoundStateMachine)
    round_id: int | None = None
    _lock: RLock = field(default_factory=RLock, repr=False)

    def configuration_loaded(self) -> None:
        with self._lock:
            self.machine.apply(RoundEvent.CONFIGURATION_LOADED)

    def start(self, franchise_id: int, schedule_id: int) -> int:
        with self._lock:
            self.authorization.require_authorized(franchise_id, self.clock.server_now())
            self.machine.apply(RoundEvent.START_REQUESTED)
            try:
                prepared_id = self.repository.prepare_round(schedule_id)
                if type(prepared_id) is not int or prepared_id <= 0:
                    raise ValueError("O repositório retornou ID_Rodada inválido.")
                self.round_id = prepared_id
                self.machine.apply(RoundEvent.ROUND_PREPARED)
                return prepared_id
            except Exception:
                self.machine.apply(RoundEvent.FAILED)
                raise

    def schedule_reached(self) -> None:
        with self._lock:
            self.machine.apply(RoundEvent.SCHEDULE_REACHED)

    def confirm_drawing_started(self) -> None:
        with self._lock:
            self.machine.apply(RoundEvent.DRAW_CONFIRMED)

    def execute_draw(self, ball_value: int) -> DrawResult:
        with self._lock:
            if self.machine.state is not RoundState.DRAWING or self.round_id is None:
                raise RuntimeError("Não existe sorteio ativo")
            # Validate caller input before entering the infrastructure-failure path.
            # An invalid ball must not poison an otherwise active round.
            command = DrawCommand(self.round_id, ball_value)
            try:
                result = self.repository.execute_draw(command)
                if not isinstance(result, DrawResult):
                    raise TypeError("O repositório deve retornar DrawResult.")
                if type(result.round_finished) is not bool:
                    raise TypeError("DrawResult.round_finished deve ser Boolean.")
                if result.round_finished:
                    self.machine.apply(RoundEvent.DRAW_FINISHED)
                    self.repository.finalize_round(self.round_id)
                    self.machine.apply(RoundEvent.FINALIZATION_CONFIRMED)
                return result
            except Exception:
                self.machine.apply(RoundEvent.FAILED)
                raise

    def pause(self) -> None:
        with self._lock:
            if self.machine.state is not RoundState.DRAWING or self.round_id is None:
                raise RuntimeError("A rodada não está em execução")
            try:
                self.repository.pause_round(self.round_id)
                self.machine.apply(RoundEvent.PAUSE_CONFIRMED)
            except Exception:
                self.machine.apply(RoundEvent.FAILED)
                raise

    def resume(self) -> None:
        with self._lock:
            if self.machine.state is not RoundState.PAUSED or self.round_id is None:
                raise RuntimeError("A rodada não está pausada")
            try:
                self.repository.resume_round(self.round_id)
                self.machine.apply(RoundEvent.RESUME_CONFIRMED)
            except Exception:
                self.machine.apply(RoundEvent.FAILED)
                raise

    def cancel(self) -> None:
        with self._lock:
            if self.machine.state not in (RoundState.DRAWING, RoundState.PAUSED) or self.round_id is None:
                raise RuntimeError("A rodada não pode ser cancelada neste estado")
            try:
                self.machine.apply(RoundEvent.CANCEL_REQUESTED)
                self.repository.cancel_round(self.round_id)
                self.machine.apply(RoundEvent.CANCEL_CONFIRMED)
            except Exception:
                self.machine.apply(RoundEvent.FAILED)
                raise
