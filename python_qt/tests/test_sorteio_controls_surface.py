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
    assert "qss" not in surface.panel.labels[44].styleSheet().lower()
    assert "#FFFFFF" in surface.panel.labels[44].styleSheet()
    assert surface.ticket.title.text() == "Cartela 7"
    assert surface.ticket.labels[11].text() == "1"
    assert surface.panel_state is panel_state
    assert surface.ticket_state is ticket_state


def test_surface_mark_unmark_and_reset_are_presentation_only(app):
    surface = SorteioControlsSurface(ticket_palette=palette(), dpi_x=96, dpi_y=96)

    surface.mark_ball(12)
    assert surface.panel_state.current_number == 12
    assert surface.panel_state.marked_numbers == {12}
    assert "#FFFFFF" in surface.panel.labels[12].styleSheet()

    surface.mark_ball(87)
    assert surface.panel_state.previous_number == 12
    assert surface.panel_state.current_number == 87
    assert surface.panel_state.marked_numbers == {12, 87}

    surface.unmark_ball(12)
    assert surface.panel_state.current_number == 87
    assert surface.panel_state.marked_numbers == {87}
    assert "#C0C0C0" in surface.panel.labels[12].styleSheet()

    surface.reset_panel()
    assert surface.panel_state.current_number is None
    assert surface.panel_state.previous_number is None
    assert surface.panel_state.marked_numbers == set()
    assert "#C0C0C0" in surface.panel.labels[87].styleSheet()


def test_surface_rejects_invalid_ball_without_changing_panel(app):
    surface = SorteioControlsSurface(ticket_palette=palette(), dpi_x=96, dpi_y=96)
    with pytest.raises(ValueError):
        surface.mark_ball(91)
    assert surface.panel_state.marked_numbers == set()
