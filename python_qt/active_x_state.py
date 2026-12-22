"""Estado puro dos dois controles ActiveX próprios, sem Qt ou COM.

A cartela preserva o vetor BSTR de 15 posições e decodifica a máscara Integer
segundo o mapa de bits comprovado no loop nativo do OCX. O painel modela somente
a bola atual/anterior e o reset documentados.
"""
from __future__ import annotations

from dataclasses import dataclass, field


@dataclass(frozen=True, slots=True)
class TicketState:
    """Entradas recuperadas de NumerosCartela e máscara visual de 15 bits."""

    numbers: tuple[str, ...] = ()
    mask: int = 0
    title: str | None = None

    def __post_init__(self) -> None:
        if not isinstance(self.numbers, tuple):
            raise TypeError("O vetor da cartela deve ser uma tupla imutável.")
        if len(self.numbers) not in (0, 15):
            raise ValueError("A cartela deve conter zero ou quinze posições.")
        if any(not isinstance(value, str) for value in self.numbers):
            raise TypeError("Cada posição da cartela deve ser texto.")
        if type(self.mask) is not int:
            raise TypeError("A máscara deve preservar o tipo Integer como int.")
        if not -32768 <= self.mask <= 32767:
            raise ValueError("A máscara excede o intervalo do Integer VB6 (16 bits).")
        if self.title is not None and not isinstance(self.title, str):
            raise TypeError("O título deve ser texto ou None.")

    @property
    def selected_positions(self) -> tuple[bool, ...]:
        """Bits 0..14 mapeiam, em ordem, lblNum(11..15, 21..25, 31..35)."""
        return tuple(bool(self.mask & (1 << bit)) for bit in range(15))

    @property
    def armed_groups(self) -> tuple[bool, bool, bool]:
        """Grupo de cinco é armado visualmente quando há 4 ou 5 bits ativos."""
        selected = self.selected_positions
        return tuple(
            sum(selected[start : start + 5]) >= 4
            for start in (0, 5, 10)
        )

    @property
    def armed_positions(self) -> tuple[bool, ...]:
        """Posições não marcadas restantes em grupos que atingiram 4/5."""
        selected = self.selected_positions
        groups = self.armed_groups
        return tuple(
            groups[index // 5] and not selected[index]
            for index in range(15)
        )


@dataclass
class BallPanelState:
    """Estado lógico mínimo do painel de 90 bolas."""

    current_number: int | None = None
    previous_number: int | None = None
    labels: tuple[str, ...] = field(
        default_factory=lambda: tuple(f"{number:02d}" for number in range(1, 91))
    )
    marked_numbers: set[int] = field(default_factory=set)

    def __post_init__(self) -> None:
        if self.labels != tuple(f"{number:02d}" for number in range(1, 91)):
            raise ValueError("O painel deve preservar os 90 rótulos de 01 a 90.")
        for value in (self.current_number, self.previous_number):
            if value is not None and (type(value) is not int or not 1 <= value <= 90):
                raise ValueError("Número de bola deve estar entre 1 e 90.")
        if not isinstance(self.marked_numbers, set):
            raise TypeError("O conjunto de bolas marcadas deve ser mutável.")
        if any(type(value) is not int or not 1 <= value <= 90 for value in self.marked_numbers):
            raise ValueError("Número marcado deve estar entre 1 e 90.")

    def mark(self, number: int) -> None:
        if type(number) is not int or not 1 <= number <= 90:
            raise ValueError("Número de bola deve estar entre 1 e 90.")
        self.previous_number = self.current_number
        self.current_number = number
        self.marked_numbers.add(number)

    def unmark(self, number: int) -> None:
        """Bola(False): restaura uma célula sem alterar o ponteiro de última bola."""
        if type(number) is not int or not 1 <= number <= 90:
            raise ValueError("Número de bola deve estar entre 1 e 90.")
        self.marked_numbers.discard(number)

    def style_for(self, number: int) -> str:
        """Estado lógico de cor: current, marked ou unmarked."""
        if type(number) is not int or not 1 <= number <= 90:
            raise ValueError("Número de bola deve estar entre 1 e 90.")
        if number not in self.marked_numbers:
            return "unmarked"
        return "current" if number == self.current_number else "marked"

    def reset(self) -> None:
        """ZeraPainel: limpa destaques e ponteiro; captions fixos são preservados."""
        self.current_number = None
        self.previous_number = None
        self.marked_numbers.clear()
