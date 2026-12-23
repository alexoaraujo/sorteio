"""Modelo conservador do ciclo operacional de rodada.

Base: frmSorteioRandomico.frm e REVISAO_CICLO_METADADOS.md.
Este módulo representa somente estado em memória. Não executa SQL,
timers, COM/OCX, mensagens ou chamadas de autorização.
"""
from __future__ import annotations
from dataclasses import dataclass
from enum import Enum
from typing import Callable


class Phase(str, Enum):
    IDLE = "idle"
    WAITING = "waiting"
    ROUND_RUNNING = "round_running"
    DRAWING = "drawing"
    PAUSE_PENDING = "pause_pending"
    PAUSED = "paused"
    INTERRUPTED = "interrupted"
    FINALIZED = "finalized"


@dataclass
class RoundState:
    phase: Phase = Phase.IDLE
    fl_aguardando_inicio: bool = True
    fl_rodada_em_andamento: bool = False
    fl_sorteio_em_andamento: bool = False
    fl_primeira_rodada: bool = False
    fl_pausa: bool = False
    round_id: int | None = None
    programming_id: int | None = None

    def validate(self) -> None:
        if self.fl_sorteio_em_andamento and not self.fl_rodada_em_andamento:
            raise ValueError("Sorteio em andamento exige rodada em andamento.")
        if self.phase in (Phase.ROUND_RUNNING, Phase.DRAWING, Phase.PAUSE_PENDING, Phase.PAUSED):
            if not self.fl_rodada_em_andamento:
                raise ValueError("Fase ativa exige Fl_RodadaEmAndamento.")
        if self.phase == Phase.DRAWING and not self.fl_sorteio_em_andamento:
            raise ValueError("Fase DRAWING exige Fl_SorteioEmAndamento.")
        if self.phase == Phase.PAUSED and not self.fl_pausa:
            raise ValueError("Fase PAUSED exige Fl_Pausa.")


class RoundStateMachine:
    """Transições explícitas, sem efeitos externos implícitos."""

    def __init__(self, state: RoundState | None = None) -> None:
        self.state = state or RoundState()
        self.state.validate()

    def begin_round(self, *, accepted: bool, has_programming: bool,
                    initialize: Callable[[], tuple[bool, int | None, int | None]] | None = None) -> bool:
        """Inicia nova rodada somente após confirmação e inicializador autorizado.

        initialize devolve (sucesso, round_id, programming_id). Ele deve ser
        fornecido pela camada de serviço; não se conecta ao banco aqui.
        """
        s = self.state
        if s.fl_rodada_em_andamento:
            raise RuntimeError("Use resume_round para uma rodada já ativa.")
        if not has_programming or not accepted or initialize is None:
            return False
        ok, round_id, programming_id = initialize()
        if not ok:
            return False
        s.fl_aguardando_inicio = False
        s.fl_rodada_em_andamento = True
        s.fl_sorteio_em_andamento = False
        s.fl_primeira_rodada = True
        s.fl_pausa = False
        s.round_id = round_id
        s.programming_id = programming_id
        s.phase = Phase.ROUND_RUNNING
        s.validate()
        return True

    def resume_round(self, *, accepted: bool = True) -> bool:
        s = self.state
        if not s.fl_rodada_em_andamento:
            raise RuntimeError("Não há rodada ativa para retomar.")
        if not accepted:
            return False
        s.fl_pausa = False
        s.phase = Phase.DRAWING if s.fl_sorteio_em_andamento else Phase.ROUND_RUNNING
        s.validate()
        return True

    def request_pause_after_current_round(self) -> None:
        s = self.state
        if not s.fl_rodada_em_andamento:
            raise RuntimeError("Não há rodada ativa para solicitar pausa.")
        s.fl_pausa = True
        s.phase = Phase.PAUSE_PENDING
        s.validate()

    def start_drawing(self) -> None:
        s = self.state
        if not s.fl_rodada_em_andamento:
            raise RuntimeError("Não é possível sortear sem rodada ativa.")
        if s.fl_pausa:
            raise RuntimeError("Pausa solicitada: não iniciar novo ciclo de sorteio.")
        s.fl_sorteio_em_andamento = True
        s.phase = Phase.DRAWING
        s.validate()

    def finish_current_round(self) -> None:
        """Fecha o ciclo atual; aplica pausa pendente antes de novo sorteio."""
        s = self.state
        if not s.fl_rodada_em_andamento:
            raise RuntimeError("Não há rodada ativa.")
        s.fl_sorteio_em_andamento = False
        if s.fl_pausa:
            s.phase = Phase.PAUSED
        else:
            s.phase = Phase.ROUND_RUNNING
        s.validate()

    def interrupt(self, *, confirmed: bool) -> bool:
        """Reflete os flags pós-confirmação; persistência fica fora deste modelo."""
        if not confirmed:
            return False
        s = self.state
        s.fl_aguardando_inicio = True
        s.fl_rodada_em_andamento = False
        s.fl_sorteio_em_andamento = False
        s.fl_pausa = False
        s.phase = Phase.INTERRUPTED
        s.validate()
        return True

    def finalize(self) -> None:
        s = self.state
        if not s.fl_rodada_em_andamento:
            raise RuntimeError("Não há rodada ativa para finalizar.")
        s.fl_aguardando_inicio = True
        s.fl_rodada_em_andamento = False
        s.fl_sorteio_em_andamento = False
        s.fl_pausa = False
        s.phase = Phase.FINALIZED
        s.validate()
