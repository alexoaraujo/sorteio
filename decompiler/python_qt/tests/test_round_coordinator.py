"""Testes isolados do coordenador; fakes em memória, sem banco ou autorização real."""
import unittest
from datetime import datetime, timezone

from python_qt.round_coordinator import RoundCoordinator
from python_qt.sorteio_domain import DrawResult, RoundState


class FakeClock:
    def server_now(self):
        return datetime(2026, 12, 21, tzinfo=timezone.utc)


class FakeAuthorization:
    def __init__(self, error=None):
        self.error = error
        self.calls = []

    def require_authorized(self, franchise_id, server_now):
        self.calls.append((franchise_id, server_now))
        if self.error:
            raise self.error


class FakeRepository:
    def __init__(self, draw_result=None, prepare_error=None):
        self.draw_result = draw_result or DrawResult(1, 0, None, False)
        self.prepare_error = prepare_error
        self.calls = []

    def prepare_round(self, schedule_id):
        self.calls.append(("prepare", schedule_id))
        if self.prepare_error:
            raise self.prepare_error
        return 73

    def execute_draw(self, command):
        self.calls.append(("draw", command))
        return self.draw_result

    def pause_round(self, round_id):
        self.calls.append(("pause", round_id))

    def resume_round(self, round_id):
        self.calls.append(("resume", round_id))

    def cancel_round(self, round_id):
        self.calls.append(("cancel", round_id))

    def finalize_round(self, round_id):
        self.calls.append(("finalize", round_id))


class RoundCoordinatorTests(unittest.TestCase):
    def make_coordinator(self, authorization=None, repository=None):
        authorization = authorization or FakeAuthorization()
        repository = repository or FakeRepository()
        coordinator = RoundCoordinator(authorization, FakeClock(), repository)
        coordinator.configuration_loaded()
        return coordinator, authorization, repository

    def reach_drawing(self, coordinator):
        coordinator.start(franchise_id=4, schedule_id=9)
        coordinator.schedule_reached()
        coordinator.confirm_drawing_started()

    def test_authorization_failure_prevents_any_repository_write(self):
        auth = FakeAuthorization(PermissionError("not authorized"))
        coordinator, _, repository = self.make_coordinator(authorization=auth)
        with self.assertRaises(PermissionError):
            coordinator.start(4, 9)
        self.assertEqual(repository.calls, [])
        self.assertEqual(coordinator.machine.state, RoundState.READY)

    def test_start_and_draw_lifecycle(self):
        coordinator, auth, repository = self.make_coordinator()
        self.reach_drawing(coordinator)
        self.assertEqual(coordinator.round_id, 73)
        self.assertEqual(coordinator.machine.state, RoundState.DRAWING)
        result = coordinator.execute_draw(12)
        self.assertFalse(result.round_finished)
        self.assertEqual(len(auth.calls), 1)
        self.assertEqual(repository.calls[0], ("prepare", 9))
        self.assertEqual(repository.calls[1][0], "draw")

    def test_pause_resume_cancel_confirmed(self):
        coordinator, _, repository = self.make_coordinator()
        self.reach_drawing(coordinator)
        coordinator.pause()
        self.assertEqual(coordinator.machine.state, RoundState.PAUSED)
        coordinator.resume()
        self.assertEqual(coordinator.machine.state, RoundState.DRAWING)
        coordinator.cancel()
        self.assertEqual(coordinator.machine.state, RoundState.FINISHED)
        self.assertEqual([call[0] for call in repository.calls], ["prepare", "pause", "resume", "cancel"])

    def test_reject_pause_before_drawing_without_repository_call(self):
        coordinator, _, repository = self.make_coordinator()
        with self.assertRaises(RuntimeError):
            coordinator.pause()
        self.assertEqual(repository.calls, [])

    def test_prepare_failure_moves_machine_to_error(self):
        repository = FakeRepository(prepare_error=RuntimeError("repository unavailable"))
        coordinator, _, _ = self.make_coordinator(repository=repository)
        with self.assertRaises(RuntimeError):
            coordinator.start(4, 9)
        self.assertEqual(coordinator.machine.state, RoundState.ERROR)

    def test_finished_draw_finalizes(self):
        repository = FakeRepository(draw_result=DrawResult(2, 0, "fixture", True))
        coordinator, _, repository = self.make_coordinator(repository=repository)
        self.reach_drawing(coordinator)
        coordinator.execute_draw(33)
        self.assertEqual(coordinator.machine.state, RoundState.FINISHED)
        self.assertEqual(repository.calls[-1], ("finalize", 73))


if __name__ == "__main__":
    unittest.main()
