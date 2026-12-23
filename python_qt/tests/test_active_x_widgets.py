import pytest

pytest.importorskip("PySide6")

from PySide6.QtWidgets import QApplication

from python_qt.active_x_state import BallPanelState, TicketState
from python_qt.qt.active_x_widgets import (
    BallPanelWidget,
    PanelPalette,
    TicketPalette,
    TicketWidget,
    twips_to_pixels,
)


@pytest.fixture(scope="module")
def app():
    instance = QApplication.instance() or QApplication([])
    yield instance


def ticket_palette():
    return TicketPalette(
        title_number="#111111",
        title_background="#FFFFC0",
        normal_number="#000000",
        normal_background="#FFFFFF",
        selected_number="#FFFFFF",
        selected_background="#008000",
        armed_number="#000000",
        armed_background="#FFFF00",
    )


def test_twips_conversion_uses_supplied_dpi():
    assert twips_to_pixels(1440, 96) == 96
    assert twips_to_pixels(720, 120) == 60


def test_ball_panel_widget_builds_exactly_ninety_labels(app):
    widget = BallPanelWidget(dpi_x=96, dpi_y=96)
    assert widget.size().width() == 262
    assert widget.size().height() == 164
    assert len(widget.labels) == 90
    assert widget.labels[1].geometry().x() == 2
    assert widget.labels[1].geometry().y() == 2
    assert widget.labels[90].geometry().x() == 236
    assert widget.labels[90].geometry().y() == 146


def test_ball_panel_widget_renders_marked_and_current_state(app):
    state = BallPanelState()
    state.mark(12)
    state.mark(87)
    widget = BallPanelWidget(state, PanelPalette(), dpi_x=96, dpi_y=96)
    assert "#FFFFFF" in widget.labels[87].styleSheet()
    assert "#FFFFFF" in widget.labels[12].styleSheet()
    assert "#C0C0C0" in widget.labels[13].styleSheet()


def test_ticket_widget_uses_recovered_3_by_5_geometry(app):
    widget = TicketWidget(ticket_palette(), dpi_x=96, dpi_y=96)
    assert widget.size().width() == 131
    assert widget.size().height() == 77
    assert len(widget.cells) == 15
    assert list(widget.cells) == [11, 12, 13, 14, 15, 21, 22, 23, 24, 25, 31, 32, 33, 34, 35]
    assert widget.cells[11].geometry().x() == 0
    assert widget.cells[11].geometry().y() == 0
    assert widget.cells[35].geometry().x() == 104
    assert widget.cells[35].geometry().y() == 40


def test_ticket_widget_renders_mask_and_group_armed_cells(app):
    mask = sum(1 << bit for bit in range(4))
    state = TicketState(
        numbers=tuple(f"{number:02d}" for number in range(1, 16)),
        mask=mask,
        title="Cartela 123",
    )
    widget = TicketWidget(ticket_palette(), state, dpi_x=96, dpi_y=96)
    assert widget.title.text() == "Cartela 123"
    assert widget.labels[11].text() == "01"
    assert "#008000" in widget.cells[11].styleSheet()
    assert "#FFFF00" in widget.cells[15].styleSheet()
    assert "#FFFFFF" in widget.cells[15].styleSheet() or "transparent" in widget.labels[15].styleSheet()
def test_ticket_widget_preserves_explicitly_empty_bstr_title(app):
    state = TicketState(title="")
    widget = TicketWidget(ticket_palette(), state, dpi_x=96, dpi_y=96)
    assert widget.title.text() == ""


def test_ticket_widget_uses_fallback_only_when_title_is_absent(app):
    state = TicketState(title=None)
    widget = TicketWidget(ticket_palette(), state, dpi_x=96, dpi_y=96)
    assert widget.title.text() == "Cartela Nº XXXXX"

def test_ticket_widget_state_update_preserves_empty_title(app):
    widget = TicketWidget(ticket_palette(), TicketState(title="Cartela 1"), dpi_x=96, dpi_y=96)
    widget.set_state(TicketState(title=""))
    assert widget.title.text() == ""
    widget.set_state(TicketState(title=None))
    assert widget.title.text() == "Cartela Nº XXXXX"


def test_ball_panel_widget_unmark_restores_default_color(app):
    state = BallPanelState()
    state.mark(12)
    widget = BallPanelWidget(state, PanelPalette(), dpi_x=96, dpi_y=96)
    assert "#FFFFFF" in widget.labels[12].styleSheet()
    state.unmark(12)
    widget.set_state(state)
    assert "#C0C0C0" in widget.labels[12].styleSheet()