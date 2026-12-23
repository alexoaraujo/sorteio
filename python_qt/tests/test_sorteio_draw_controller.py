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

    with pytest.raises(TypeError, match="DrawResult"):
        # The typed coordinator contract is DrawResult; a malformed adapter
        # is rejected before any panel update.
        controller.draw(10)

    assert surface.panel_state.marked_numbers == set()


def test_real_round_coordinator_confirms_before_panel_presentation(app):
    from datetime import datetime, timezone

    from python_qt.round_coordinator import RoundCoordinator
    from python_qt.sorteio_domain import RoundState

    class Clock:
        def server_now(self):
            return datetime(2026, 12, 22, tzinfo=timezone.utc)

    class Authorization:
        def require_authorized(self, franchise_id, server_now):
            assert franchise_id == 4
            assert server_now == datetime(2026, 12, 22, tzinfo=timezone.utc)

    class Repository:
        def __init__(self):
            self.calls = []

        def prepare_round(self, schedule_id):
            self.calls.append(("prepare", schedule_id))
            return 73

        def execute_draw(self, command):
            self.calls.append(("draw", command.ball_value))
            return DrawResult(91, 0, None, False)

    surface = make_surface()
    repository = Repository()
    coordinator = RoundCoordinator(Authorization(), Clock(), repository)
    coordinator.configuration_loaded()
    coordinator.start(franchise_id=4, schedule_id=9)
    coordinator.schedule_reached()
    coordinator.confirm_drawing_started()

    result = SorteioDrawPresentationController(coordinator, surface).draw(28)

    assert result.play_id == 91
    assert coordinator.machine.state is RoundState.DRAWING
    assert repository.calls == [("prepare", 9), ("draw", 28)]
    assert surface.panel_state.current_number == 28
    assert surface.panel_state.marked_numbers == {28}


def test_real_round_coordinator_failure_leaves_panel_unchanged(app):
    from datetime import datetime, timezone

    from python_qt.round_coordinator import RoundCoordinator
    from python_qt.sorteio_domain import RoundState

    class Clock:
        def server_now(self):
            return datetime(2026, 12, 22, tzinfo=timezone.utc)

    class Authorization:
        def require_authorized(self, franchise_id, server_now):
            return None

    class Repository:
        def prepare_round(self, schedule_id):
            return 73

        def execute_draw(self, command):
            raise RuntimeError("ADO indisponível")

    surface = make_surface()
    coordinator = RoundCoordinator(Authorization(), Clock(), Repository())
    coordinator.configuration_loaded()
    coordinator.start(franchise_id=4, schedule_id=9)
    coordinator.schedule_reached()
    coordinator.confirm_drawing_started()

    with pytest.raises(RuntimeError, match="ADO indisponível"):
        SorteioDrawPresentationController(coordinator, surface).draw(28)

    assert coordinator.machine.state is RoundState.ERROR
    assert surface.panel_state.current_number is None
    assert surface.panel_state.marked_numbers == set()
