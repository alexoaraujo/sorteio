"""Estrutura observada de SortearTodasBolas e mapeamento de índice VB6.

O algoritmo interno/estado de rtcRandomNext não é emulado aqui.
"""
from collections.abc import Callable
import math
import struct

BALL_COUNT = 90


def map_random_single_to_one_based_index(current_index: int, random_value: float) -> int:
    """Aplica Fix(Single(i) * r) + 1 para r no intervalo Single [0, 1).

    O produto usa float Python (binary64): é exato para o produto de dois
    operandos binary32 de até 24 bits de significando, como no intermediário x87.
    """
    if isinstance(current_index, bool) or not isinstance(current_index, int):
        raise TypeError("current_index deve ser int")
    if not 1 <= current_index <= BALL_COUNT:
        raise ValueError("current_index deve estar entre 1 e 90")
    if isinstance(random_value, bool) or not isinstance(random_value, (int, float)):
        raise TypeError("random_value deve ser numérico")
    value = float(random_value)
    if not math.isfinite(value):
        raise ValueError("random_value deve ser finito")
    try:
        single_value = struct.unpack("<f", struct.pack("<f", value))[0]
    except OverflowError as exc:
        raise ValueError("random_value não cabe em Single") from exc
    if not 0.0 <= single_value < 1.0:
        raise ValueError("random_value deve estar no intervalo Single [0, 1)")
    selected = math.trunc(float(current_index) * single_value) + 1
    if not 1 <= selected <= current_index:
        raise RuntimeError("o mapeamento RNG produziu índice fora do intervalo VB6")
    return selected


class LegacyBallSequence:
    def __init__(self, balls: list[str]) -> None:
        """Recebe uma permutação textual completa e isola-a de mutações externas."""
        if not isinstance(balls, list):
            raise TypeError("balls deve ser uma lista de strings")
        if len(balls) != BALL_COUNT:
            raise ValueError("balls deve conter exatamente 90 elementos")
        if any(not isinstance(ball, str) for ball in balls):
            raise TypeError("todos os elementos de balls devem ser strings")
        expected = {str(value) for value in range(1, BALL_COUNT + 1)}
        if set(balls) != expected:
            raise ValueError("balls deve ser uma permutação textual de '1' a '90'")
        self._balls = balls.copy()
        self._draw_count = 0
        self._current_ball: str | None = None

    @property
    def draw_count(self) -> int:
        """Contador VB6 de 16 bits, exposto somente para leitura."""
        return self._draw_count

    @property
    def current_ball(self) -> str | None:
        """Última bola lida, exposta somente para leitura."""
        return self._current_ball

    @classmethod
    def create(cls, choose_one_based_index: Callable[[int], int]) -> "LegacyBallSequence":
        """Inicializa '1'..'90' e aplica trocas descendentes.

        O seletor recebe i e retorna um índice de base 1 no intervalo [1, i].
        Pode usar map_random_single_to_one_based_index, mas não implementa
        o gerador/estado de rtcRandomNext.
        """
        if not callable(choose_one_based_index):
            raise TypeError("choose_one_based_index deve ser chamável")
        balls = [str(value) for value in range(1, BALL_COUNT + 1)]
        for i in range(BALL_COUNT, 0, -1):
            selected = choose_one_based_index(i)
            if isinstance(selected, bool) or not isinstance(selected, int):
                raise TypeError("o índice selecionado deve ser int")
            if not 1 <= selected <= i:
                raise ValueError(f"o índice selecionado deve estar entre 1 e {i}")
            balls[i - 1], balls[selected - 1] = balls[selected - 1], balls[i - 1]
        return cls(balls)

    def next_ball(self) -> str:
        """Incrementa antes de consultar o slot, como no frame 0x004D0750."""
        if self._draw_count >= 32767:
            raise OverflowError("overflow de Integer VB6 (16 bits)")
        self._draw_count += 1
        if not 1 <= self._draw_count <= BALL_COUNT:
            raise IndexError("QtBolaSorteada ultrapassou o limite de 90 elementos")
        current_ball = self._balls[self._draw_count - 1]
        self._current_ball = current_ball
        return current_ball
