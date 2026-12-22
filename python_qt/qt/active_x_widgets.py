"""Widgets PySide6 para os dois ActiveX reconstruídos.

A geometria-fonte permanece em twips e é convertida pela DPI lógica da janela.
A paleta da cartela é injetada porque os OLE_COLOR persistidos ainda não foram
validados; o painel usa as cores explicitamente configuradas pelo formulário.
"""
from __future__ import annotations

from dataclasses import dataclass

from PySide6.QtCore import QRect, Qt
from PySide6.QtGui import QFont
from PySide6.QtWidgets import QFrame, QLabel, QWidget

from python_qt.active_x_layout import (
    BILHETE_CLIENT_SIZE_TWIPS,
    BILHETE_HEADER_RECT,
    BILHETE_LABEL_RECT,
    BILHETE_PANEL_RECT,
    BILHETE_TITLE_RECT,
    PAINEL_CLIENT_SIZE_TWIPS,
    bilhete_cells,
    painel_cells,
)
from python_qt.active_x_state import BallPanelState, TicketState


@dataclass(frozen=True, slots=True)
class PanelPalette:
    normal_number: str = "#C0C0C0"
    marked_number: str = "#FFFFFF"
    current_number: str = "#FFFFFF"


@dataclass(frozen=True, slots=True)
class TicketPalette:
    title_number: str
    title_background: str
    normal_number: str
    normal_background: str
    selected_number: str
    selected_background: str
    armed_number: str
    armed_background: str


def twips_to_pixels(value: int, dpi: float) -> int:
    """Converte twips em pixels lógicos usando a DPI efetiva da janela."""
    return round(value * dpi / 1440.0)


def _rect(rect, dpi_x: float, dpi_y: float) -> QRect:
    return QRect(
        twips_to_pixels(rect.left, dpi_x),
        twips_to_pixels(rect.top, dpi_y),
        twips_to_pixels(rect.width, dpi_x),
        twips_to_pixels(rect.height, dpi_y),
    )


class BallPanelWidget(QWidget):
    """Painel 10×9 com as 90 bolas e estado de destaque separado."""

    def __init__(
        self,
        state: BallPanelState | None = None,
        palette: PanelPalette | None = None,
        *,
        dpi_x: float | None = None,
        dpi_y: float | None = None,
        parent: QWidget | None = None,
    ) -> None:
        super().__init__(parent)
        self._dpi_x = float(dpi_x or self.logicalDpiX())
        self._dpi_y = float(dpi_y or self.logicalDpiY())
        self._palette = palette or PanelPalette()
        self._state = state or BallPanelState()
        self.labels: dict[int, QLabel] = {}
        width, height = PAINEL_CLIENT_SIZE_TWIPS
        self.setFixedSize(
            twips_to_pixels(width, self._dpi_x),
            twips_to_pixels(height, self._dpi_y),
        )
        font = QFont("Arial")
        font.setPointSizeF(9.75)
        font.setBold(True)
        for cell in painel_cells():
            label = QLabel(f"{cell.index:02d}", self)
            label.setGeometry(_rect(cell.rect, self._dpi_x, self._dpi_y))
            label.setAlignment(Qt.AlignmentFlag.AlignCenter)
            label.setFont(font)
            self.labels[cell.index] = label
        self.set_state(self._state)

    def set_state(self, state: BallPanelState) -> None:
        self._state = state
        for number, label in self.labels.items():
            style = state.style_for(number)
            if style == "current":
                color = self._palette.current_number
            elif style == "marked":
                color = self._palette.marked_number
            else:
                color = self._palette.normal_number
            label.setStyleSheet(f"color: {color}; background: transparent;")


class TicketWidget(QWidget):
    """Bilhete 3×5 com paleta explícita e geometria original do OCX."""

    def __init__(
        self,
        palette: TicketPalette,
        state: TicketState | None = None,
        *,
        dpi_x: float | None = None,
        dpi_y: float | None = None,
        parent: QWidget | None = None,
    ) -> None:
        super().__init__(parent)
        self._dpi_x = float(dpi_x or self.logicalDpiX())
        self._dpi_y = float(dpi_y or self.logicalDpiY())
        self._palette = palette
        self._state = state or TicketState()
        width, height = BILHETE_CLIENT_SIZE_TWIPS
        self.setFixedSize(
            twips_to_pixels(width, self._dpi_x),
            twips_to_pixels(height, self._dpi_y),
        )

        self.header = QFrame(self)
        self.header.setGeometry(_rect(BILHETE_HEADER_RECT, self._dpi_x, self._dpi_y))
        self.title = QLabel("Cartela Nº XXXXX", self.header)
        self.title.setGeometry(_rect(BILHETE_TITLE_RECT, self._dpi_x, self._dpi_y))
        self.title.setAlignment(Qt.AlignmentFlag.AlignCenter)
        title_font = QFont("Arial")
        title_font.setPointSizeF(8.25)
        title_font.setBold(True)
        self.title.setFont(title_font)

        self.panel = QFrame(self)
        self.panel.setGeometry(_rect(BILHETE_PANEL_RECT, self._dpi_x, self._dpi_y))
        self.cells: dict[int, QFrame] = {}
        self.labels: dict[int, QLabel] = {}
        number_font = QFont("Arial")
        number_font.setPointSizeF(12.0)
        number_font.setBold(True)
        for cell in bilhete_cells():
            frame = QFrame(self.panel)
            frame.setGeometry(_rect(cell.rect, self._dpi_x, self._dpi_y))
            label = QLabel("", frame)
            label.setGeometry(_rect(BILHETE_LABEL_RECT, self._dpi_x, self._dpi_y))
            label.setAlignment(Qt.AlignmentFlag.AlignCenter)
            label.setFont(number_font)
            self.cells[cell.index] = frame
            self.labels[cell.index] = label
        self.set_state(self._state)

    def set_state(self, state: TicketState) -> None:
        self._state = state
        self.title.setText("Cartela Nº XXXXX" if state.title is None else state.title)
        self.header.setStyleSheet(
            f"background-color: {self._palette.title_background};"
        )
        self.title.setStyleSheet(
            f"color: {self._palette.title_number}; background: transparent;"
        )
        selected = state.selected_positions
        armed = state.armed_positions
        values = state.numbers or ("",) * 15
        for position, cell in enumerate(bilhete_cells()):
            if selected[position]:
                number_color = self._palette.selected_number
                background = self._palette.selected_background
            elif armed[position]:
                number_color = self._palette.armed_number
                background = self._palette.armed_background
            else:
                number_color = self._palette.normal_number
                background = self._palette.normal_background
            self.labels[cell.index].setText(values[position])
            self.labels[cell.index].setStyleSheet(
                f"color: {number_color}; background: transparent;"
            )
            self.cells[cell.index].setStyleSheet(
                f"background-color: {background};"
            )
