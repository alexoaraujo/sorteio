"""Estrutura observada de SortearTodasBolas, sem emular rtcRandomNext.

O índice aleatório é injetado até que o mapeamento numérico do RNG VB6
seja confirmado de forma independente.
"""
from collections.abc import Callable

BALL_COUNT = 90


class LegacyBallSequence:
    def __init__(self, balls: list[str]) -> None:
        self._balls = balls
        self.draw_count = 0
        self.current_ball: str | None = None

    @classmethod
    def create(cls, choose_one_based_index: Callable[[int], int]) -> "LegacyBallSequence":
        """Inicializa '1'..'90' e aplica trocas descendentes.

        O seletor recebe i e retorna um índice de base 1 no intervalo [1, i].
        Não é um gerador aleatório nem uma implementação de rtcRandomNext.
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
        if self.draw_count >= 32767:
            raise OverflowError("overflow de Integer VB6 (16 bits)")
        self.draw_count += 1
        if not 1 <= self.draw_count <= BALL_COUNT:
            raise IndexError("QtBolaSorteada ultrapassou o limite de 90 elementos")
        self.current_ball = self._balls[self.draw_count - 1]
        return self.current_ball
