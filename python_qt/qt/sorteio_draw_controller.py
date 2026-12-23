"""Orquestração mínima entre confirmação do domínio e apresentação Qt.

O painel só é atualizado depois que RoundCoordinator retorna com sucesso.
Este adaptador não chama repositório diretamente, não sorteia números, não
persiste dados e não substitui a autorização do coordenador.
"""
from __future__ import annotations

from typing import Protocol

from python_qt.sorteio_domain import DrawResult
from python_qt.qt.sorteio_controls import SorteioControlsSurface


class DrawCoordinatorPort(Protocol):
    def execute_draw(self, ball_value: int) -> DrawResult: ...


class SorteioDrawPresentationController:
    """Publica no painel apenas bolas aceitas pelo coordenador/repositório."""

    def __init__(
        self,
        coordinator: DrawCoordinatorPort,
        surface: SorteioControlsSurface,
    ) -> None:
        self._coordinator = coordinator
        self._surface = surface

    def draw(self, ball_value: int) -> DrawResult:
        """Executa o caso de uso e atualiza o painel após retorno confirmado.

        Exceções de validação, autorização, infraestrutura ou persistência são
        propagadas; nesse caso, nenhuma alteração visual é publicada.
        """
        result = self._coordinator.execute_draw(ball_value)
        if not isinstance(result, DrawResult):
            raise TypeError("O coordenador deve retornar DrawResult.")
        self._surface.mark_ball(ball_value)
        return result
