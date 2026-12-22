"""Composição dos controles ActiveX no host frmSorteioRandomico.

As posições externas foram recuperadas do formulário VB6 e permanecem em
twips. Este widget não implementa botões, persistência, timers ou autorização.
"""
from __future__ import annotations

from PySide6.QtCore import QRect
from PySide6.QtWidgets import QWidget

from python_qt.qt.active_x_widgets import (
    BallPanelWidget,
    PanelPalette,
    TicketPalette,
    TicketWidget,
)
from python_qt.active_x_layout import twips_to_pixels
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
    """Reproduz somente a composição espacial Painel/Cartela do formulário."""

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
        self.panel = BallPanelWidget(
            panel_state,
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
            ticket_state,
            dpi_x=self.dpi_x,
            dpi_y=self.dpi_y,
            parent=self,
        )
        self.ticket.setGeometry(
            _host_rect(TICKET_HOST_RECT_TWIPS, self.dpi_x, self.dpi_y)
        )

    def set_panel_state(self, state: BallPanelState) -> None:
        self.panel.set_state(state)

    def set_ticket_state(self, state: TicketState) -> None:
        self.ticket.set_state(state)
