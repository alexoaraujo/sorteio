"""Sequência 1..90 baseada no laço de Fisher–Yates observado no VB6.

O gerador aleatório é injetável. random.Random NÃO é equivalente ao runtime
VB6 Rnd/Randomize; paridade bit a bit depende de uma implementação validada
do gerador legado e não é alegada aqui.
"""
from __future__ import annotations

from dataclasses import dataclass
from random import Random
from typing import Protocol


class RandomSource(Protocol):
    def randrange(self, stop: int) -> int: ...


def embaralhar_90(rng: RandomSource | None = None) -> tuple[int, ...]:
    source = rng if rng is not None else Random()
    bolas = list(range(1, 91))
    for i in range(90, 0, -1):
        # VB6: j = Fix(i * Rnd()) + 1 (1..i); Python index is 0..i-1.
        j = source.randrange(i)
        bolas[i - 1], bolas[j] = bolas[j], bolas[i - 1]
    return tuple(bolas)


@dataclass
class ConsumidorBolas:
    sequencia: tuple[int, ...]
    posicao: int = 0

    def __post_init__(self) -> None:
        if len(self.sequencia) != 90 or set(self.sequencia) != set(range(1, 91)):
            raise ValueError("A sequência deve ser uma permutação de 1..90")
        if not 0 <= self.posicao <= 90:
            raise ValueError("Posição inicial fora dos limites")

    @classmethod
    def nova(cls, rng: RandomSource | None = None) -> "ConsumidorBolas":
        return cls(embaralhar_90(rng))

    def proxima(self) -> int:
        if self.posicao >= 90:
            raise StopIteration("As 90 bolas já foram consumidas")
        bola = self.sequencia[self.posicao]
        self.posicao += 1
        return bola

    @property
    def restantes(self) -> int:
        return 90 - self.posicao
