"""Reprodução estática do RNG e da seed inicial de MSVBVM60 6.00.9782.

O construtor padrão usa 0x00050000, confirmado no caminho de criação do
contexto; um DWORD explícito continua disponível para testes controlados.
"""
from __future__ import annotations

import math
import struct

STATE_MASK = 0x00FFFFFF
DEFAULT_INITIAL_STATE = 0x00050000
STATE_MULTIPLIER_NEGATIVE = 0x0002BC03
STATE_INCREMENT_NEGATIVE = 0xFFC39EC3
SINGLE_SCALE = 1.0 / 16_777_216.0


def _to_single(value: float) -> float:
    try:
        return struct.unpack("<f", struct.pack("<f", float(value)))[0]
    except (OverflowError, struct.error) as exc:
        raise ValueError("valor não representável como Single") from exc


class LegacyVb6Random:
    """LCG de 24 bits e seed padrão observados no runtime VB6."""

    def __init__(self, initial_state: int = DEFAULT_INITIAL_STATE) -> None:
        if isinstance(initial_state, bool) or not isinstance(initial_state, int):
            raise TypeError("initial_state deve ser int")
        if not 0 <= initial_state <= 0xFFFFFFFF:
            raise ValueError("initial_state deve caber em DWORD")
        self._state = initial_state

    @property
    def state(self) -> int:
        """DWORD bruto correspondente ao campo [state+4]."""
        return self._state

    def randomize_from_timer_single(self, timer_seconds: float) -> None:
        """Randomize sem argumento: mistura Timer já arredondado para Single."""
        timer = _to_single(timer_seconds)
        if not math.isfinite(timer) or not 0.0 <= timer <= 86400.0:
            raise ValueError("Timer deve ser Single finito no intervalo [0, 86400]")
        bits = struct.unpack("<I", struct.pack("<f", timer))[0]
        mixed16 = ((bits >> 16) ^ (bits & 0xFFFF)) & 0xFFFF
        self._state = (self._state & 0xFF0000FF) | (mixed16 << 8)

    def randomize_from_time_of_day(
        self, hour: int, minute: int, second: int, millisecond: int
    ) -> None:
        """Calcula segundos desde meia-noite e converte para Single."""
        parts = (hour, minute, second, millisecond)
        if any(isinstance(v, bool) or not isinstance(v, int) for v in parts):
            raise TypeError("os componentes de horário devem ser inteiros")
        if not (0 <= hour <= 23 and 0 <= minute <= 59 and
                0 <= second <= 59 and 0 <= millisecond <= 999):
            raise ValueError("horário fora do domínio SYSTEMTIME")
        timer = hour * 3600.0 + minute * 60.0 + second + millisecond / 1000.0
        self.randomize_from_timer_single(timer)

    def next_single(self) -> float:
        """rtcRandomNext sem argumento: avança LCG e retorna state / 2^24."""
        self._state = (
            STATE_INCREMENT_NEGATIVE - self._state * STATE_MULTIPLIER_NEGATIVE
        ) & STATE_MASK
        return _to_single(self._state * SINGLE_SCALE)

    def create_shuffled_ball_sequence(self):
        """Usa o RNG atual nas 90 trocas descendentes.

        Para reproduzir SortearTodasBolas, aplique randomize_from_time_of_day
        com o Timer capturado antes de criar a sequência.
        """
        from .ball_sequence import LegacyBallSequence, map_random_single_to_one_based_index

        return LegacyBallSequence.create(
            lambda i: map_random_single_to_one_based_index(i, self.next_single())
        )
