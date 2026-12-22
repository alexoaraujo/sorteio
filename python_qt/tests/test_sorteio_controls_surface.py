import pytest

pytest.importorskip("PySide6")

from PySide6.QtWidgets import QApplication

from python_qt.active_x_state import BallPanelState, TicketState
from python_qt.qt.active_x_widgets import TicketPalette
from python_qt.qt.sorteio_controls import SorteioControlsSurface


@pytest.fixture(scope="module")
def app():
    instance = QApplication.instance() or QApplication([])
    yield instance


def palette():
    return TicketPalette(
        "#111111", "#FFFFC0", "#000000", "#FFFFFF",
        "#FFFFFF", "#008000", "#000000", "#FFFF00",
    )


def test_surface_reproduces_host_form_positions_and_sizes(app):
    surface = SorteioControlsSurface(ticket_palette=palette(), dpi_x=96, dpi_y=96)
    assert surface.size().width() == 551
    assert surface.size().height() == 385
    assert surface.panel.geometry().x() == 152
    assert surface.panel.geometry().y() == 40
    assert surface.panel.geometry().width() == 262
    assert surface.panel.geometry().height() == 164
    assert surface.ticket.geometry().x() == 217
    assert surface.ticket.geometry().y() == 217
    assert surface.ticket.geometry().width() == 131
    assert surface.ticket.geometry().height() == 77


def test_surface_updates_both_control_states(app):
    surface = SorteioControlsSurface(ticket_palette=palette(), dpi_x=96, dpi_y=96)
    panel_state = BallPanelState()
    panel_state.mark(44)
    ticket_state = TicketState(
        numbers=tuple(str(n) for n in range(1, 16)),
        mask=0b1111,
        title="Cartela 7",
    )
    surface.set_panel_state(panel_state)
    surface.set_ticket_state(ticket_state)
    assert "#FFFFFF" in surface.panel.labels[44].styleSheet()
    assert surface.ticket.title.text() == "Cartela 7"
    assert surface.ticket.labels[11].text() == "1"
