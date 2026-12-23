import pytest

pytest.importorskip("PySide6")

from PySide6.QtWidgets import QApplication

from python_qt.active_x_state import BallPanelState
from python_qt.qt.active_x_widgets import TicketPalette
from python_qt.qt.sorteio_controls import SorteioControlsSurface
from python_qt.qt.sorteio_draw_controller import SorteioDrawPresentationController
from python_qt.sorteio_domain import DrawResult


@pytest.fixture(scope="module")
def app():
    instance = QApplication.instance() or QApplication([])
    yield instance


def make_surface():
    palette = TicketPalette(
        "#111111", "#FFFFC0", "#000000", "#FFFFFF",
        "#FFFFFF", "#008000", "#000000", "#FFFF00",
    )
    return SorteioControlsSurface(
        ticket_palette=palette,
        panel_state=BallPanelState(),
        dpi_x=96,
        dpi_y=96,
    )


def test_draw_marks_panel_only_after_coordinator_success(app):
    surface = make_surface()

    class Coordinator:
        def execute_draw(self, ball_value):
            assert ball_value == 28
            assert surface.panel_state.marked_numbers == set()
            return DrawResult(91, 0, None, False)

    result = SorteioDrawPresentationController(Coordinator(), surface).draw(28)

    assert result.play_id == 91
    assert surface.panel_state.marked_numbers == {28}
    assert surface.panel_state.current_number == 28


def test_failed_draw_does_not_change_visual_panel(app):
    surface = make_surface()

    class Coordinator:
        def execute_draw(self, ball_value):
            raise RuntimeError("persistência não confirmada")

    controller = SorteioDrawPresentationController(Coordinator(), surface)

    with pytest.raises(RuntimeError, match="persistência não confirmada"):
        controller.draw(64)

    assert surface.panel_state.marked_numbers == set()
    assert surface.panel_state.current_number is None


def test_controller_does_not_invent_a_result_or_swallow_coordinator_error(app):
    surface = make_surface()

    class Coordinator:
        def execute_draw(self, ball_value):
            return None

    controller = SorteioDrawPresentationController(Coordinator(), surface)

    with pytest.raises(AttributeError):
        # The typed coordinator contract is DrawResult; a malformed adapter
        # fails before any panel update because the invalid value is returned.
        controller.draw(10)

    assert surface.panel_state.marked_numbers == set()
