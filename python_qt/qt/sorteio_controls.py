"""Composição dos controles ActiveX no host frmSorteioRandomico.

As posições externas foram recuperadas do formulário VB6 e permanecem em
twips. A superfície mantém somente o estado visual dos controles; não executa
SQL, timers, sorteio, autorização ou transições do ciclo operacional.
"""
from __future__ import annotations

from PySide6.QtCore import QRect
from PySide6.QtWidgets import QWidget

from python_qt.qt.active_x_widgets import (
    BallPanelWidget,
    PanelPalette,
    TicketPalette,
    TicketWidget,
    twips_to_pixels,
)
from python_qt.active_x_state import BallPanelState, TicketState


FORM_CLIENT_SIZE_TWIPS = (8265, 5775)
PANEL_HOST_RECT_TWIPS = (2280, 600, 3930, 2460)
TICKET_HOST_RECT_TWIPS = (3255, 3255, 1965, 1155)


def _host_rect(values: tuple[int, int, int, int], dpi_x: float, dpi_y: float) -> QRect:
    left, top, width, height = values
    return QRect(
        twips_to_pixels(left, dpi_x),
        twips_to_pixels(top, dpi_y),
        twips_to_pixels(width, dpi_x),
        twips_to_pixels(height, dpi_y),
    )


class SorteioControlsSurface(QWidget):
    """Host visual Painel/Cartela com operações explícitas de apresentação."""

    def __init__(
        self,
        ticket_palette: TicketPalette,
        panel_state: BallPanelState | None = None,
        ticket_state: TicketState | None = None,
        panel_palette: PanelPalette | None = None,
        *,
        dpi_x: float | None = None,
        dpi_y: float | None = None,
        parent: QWidget | None = None,
    ) -> None:
        super().__init__(parent)
        self.dpi_x = float(dpi_x or self.logicalDpiX())
        self.dpi_y = float(dpi_y or self.logicalDpiY())
        width, height = FORM_CLIENT_SIZE_TWIPS
        self.setFixedSize(
            twips_to_pixels(width, self.dpi_x),
            twips_to_pixels(height, self.dpi_y),
        )
        self._panel_state = panel_state if panel_state is not None else BallPanelState()
        self._ticket_state = ticket_state if ticket_state is not None else TicketState()
        self.panel = BallPanelWidget(
            self._panel_state,
            panel_palette,
            dpi_x=self.dpi_x,
            dpi_y=self.dpi_y,
            parent=self,
        )
        self.panel.setGeometry(
            _host_rect(PANEL_HOST_RECT_TWIPS, self.dpi_x, self.dpi_y)
        )
        self.ticket = TicketWidget(
            ticket_palette,
            self._ticket_state,
            dpi_x=self.dpi_x,
            dpi_y=self.dpi_y,
            parent=self,
        )
        self.ticket.setGeometry(
            _host_rect(TICKET_HOST_RECT_TWIPS, self.dpi_x, self.dpi_y)
        )

    @property
    def panel_state(self) -> BallPanelState:
        """Estado visual atual do painel; não representa estado persistido."""
        return self._panel_state

    @property
    def ticket_state(self) -> TicketState:
        """Último snapshot visual da cartela."""
        return self._ticket_state

    def set_panel_state(self, state: BallPanelState) -> None:
        self._panel_state = state
        self.panel.set_state(state)

    def set_ticket_state(self, state: TicketState) -> None:
        self._ticket_state = state
        self.ticket.set_state(state)

    def mark_ball(self, number: int) -> None:
        """Atualiza a apresentação após o chamador confirmar uma bola."""
        self._panel_state.mark(number)
        self.panel.set_state(self._panel_state)

    def unmark_ball(self, number: int) -> None:
        """Remove somente o destaque visual da bola indicada."""
        self._panel_state.unmark(number)
        self.panel.set_state(self._panel_state)

    def reset_panel(self) -> None:
        """Restaura o painel visual; não cancela nem finaliza uma rodada."""
        self._panel_state.reset()
        self.panel.set_state(self._panel_state)
