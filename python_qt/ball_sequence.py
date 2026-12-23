"""Sequência 1..90 por Fisher–Yates; RNG Python não replica VB6 Rnd."""
from __future__ import annotations
import random

class BallSequence:
    def __init__(self, rng: random.Random | None = None) -> None:
        self._rng = rng or random.Random()
        self._balls: list[int] = []
        self._position = 0

    def reset(self) -> None:
        self._balls = list(range(1, 91))
        for i in range(len(self._balls), 1, -1):
            j = self._rng.randrange(i)  # 0 <= j < i
            self._balls[i - 1], self._balls[j] = self._balls[j], self._balls[i - 1]
        self._position = 0

    @property
    def drawn_count(self) -> int:
        return self._position

    @property
    def remaining_count(self) -> int:
        return len(self._balls) - self._position

    def draw(self) -> int:
        if not self._balls:
            raise RuntimeError("Sequência não inicializada; chame reset().")
        if self._position >= len(self._balls):
            raise StopIteration("As 90 bolas já foram consumidas.")
        value = self._balls[self._position]
        self._position += 1
        return value

    def snapshot(self) -> tuple[int, ...]:
        return tuple(self._balls)
