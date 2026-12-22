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
    def __init__(self, draw_result=None, prepare_error=None, finalize_error=None,
                 pause_error=None, resume_error=None, cancel_error=None):
        self.draw_result = draw_result or DrawResult(1, 0, None, False)
        self.prepare_error = prepare_error
        self.finalize_error = finalize_error
        self.pause_error = pause_error
        self.resume_error = resume_error
        self.cancel_error = cancel_error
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
        if self.pause_error:
            raise self.pause_error

    def resume_round(self, round_id):
        self.calls.append(("resume", round_id))
        if self.resume_error:
            raise self.resume_error

    def cancel_round(self, round_id):
        self.calls.append(("cancel", round_id))
        if self.cancel_error:
            raise self.cancel_error

    def finalize_round(self, round_id):
        self.calls.append(("finalize", round_id))
        if self.finalize_error:
            raise self.finalize_error


class RoundCoordinatorTests(unittest.TestCase):
    def make_coordinator(self, authorization=None, repository=None):
        auth = authorization or FakeAuthorization()
        repo = repository or FakeRepository()
        coordinator = RoundCoordinator(auth, FakeClock(), repo)
        coordinator.configuration_loaded()
        return coordinator, auth, repo

    def reach_drawing(self, coordinator):
        coordinator.start(franchise_id=4, schedule_id=9)
        coordinator.schedule_reached()
        coordinator.confirm_drawing_started()

    def test_authorization_failure_prevents_repository_write(self):
        auth = FakeAuthorization(PermissionError("not authorized"))
        coordinator, _, repo = self.make_coordinator(authorization=auth)
        with self.assertRaises(PermissionError):
            coordinator.start(4, 9)
        self.assertEqual(repo.calls, [])
        self.assertIs(coordinator.machine.state, RoundState.READY)

    def test_start_and_draw(self):
        coordinator, auth, repo = self.make_coordinator()
        self.reach_drawing(coordinator)
        result = coordinator.execute_draw(12)
        self.assertFalse(result.round_finished)
        self.assertEqual(coordinator.round_id, 73)
        self.assertEqual(len(auth.calls), 1)
        self.assertEqual([c[0] for c in repo.calls], ["prepare", "draw"])

    def test_pause_resume_cancel(self):
        coordinator, _, repo = self.make_coordinator()
        self.reach_drawing(coordinator)
        coordinator.pause()
        self.assertIs(coordinator.machine.state, RoundState.PAUSED)
        coordinator.resume()
        self.assertIs(coordinator.machine.state, RoundState.DRAWING)
        coordinator.cancel()
        self.assertIs(coordinator.machine.state, RoundState.FINISHED)
        self.assertEqual([c[0] for c in repo.calls], ["prepare", "pause", "resume", "cancel"])

    def test_pause_before_drawing_has_no_side_effect(self):
        coordinator, _, repo = self.make_coordinator()
        with self.assertRaises(RuntimeError):
            coordinator.pause()
        self.assertEqual(repo.calls, [])

    def test_prepare_failure_moves_to_error(self):
        coordinator, _, _ = self.make_coordinator(repository=FakeRepository(prepare_error=RuntimeError("offline")))
        with self.assertRaises(RuntimeError):
            coordinator.start(4, 9)
        self.assertIs(coordinator.machine.state, RoundState.ERROR)

    def test_invalid_prepared_round_id_is_rejected_before_state_is_published(self):
        class InvalidIdRepository(FakeRepository):
            def prepare_round(self, schedule_id):
                self.calls.append(("prepare", schedule_id))
                return 0

        coordinator, _, repo = self.make_coordinator(repository=InvalidIdRepository())
        with self.assertRaisesRegex(ValueError, "ID_Rodada inválido"):
            coordinator.start(4, 9)
        self.assertIs(coordinator.machine.state, RoundState.ERROR)
        self.assertIsNone(coordinator.round_id)
        self.assertEqual(repo.calls, [("prepare", 9)])

    def test_boolean_is_not_accepted_as_round_id(self):
        class BooleanIdRepository(FakeRepository):
            def prepare_round(self, schedule_id):
                self.calls.append(("prepare", schedule_id))
                return True

        coordinator, _, _ = self.make_coordinator(repository=BooleanIdRepository())
        with self.assertRaisesRegex(ValueError, "ID_Rodada inválido"):
            coordinator.start(4, 9)
        self.assertIsNone(coordinator.round_id)

    def test_repository_must_return_draw_result(self):
        class InvalidResultRepository(FakeRepository):
            def execute_draw(self, command):
                self.calls.append(("draw", command))
                return {"round_finished": False}

        repo = InvalidResultRepository()
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        with self.assertRaisesRegex(TypeError, "DrawResult"):
            coordinator.execute_draw(12)
        self.assertIs(coordinator.machine.state, RoundState.ERROR)
        self.assertEqual([call[0] for call in repo.calls], ["prepare", "draw"])

    def test_draw_finished_flag_must_be_strict_boolean(self):
        class InvalidFlagRepository(FakeRepository):
            def execute_draw(self, command):
                self.calls.append(("draw", command))
                return DrawResult(1, 0, None, 1)

        repo = InvalidFlagRepository()
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        with self.assertRaisesRegex(TypeError, "round_finished"):
            coordinator.execute_draw(12)
        self.assertIs(coordinator.machine.state, RoundState.ERROR)
        self.assertEqual([call[0] for call in repo.calls], ["prepare", "draw"])

    def test_invalid_ball_is_rejected_without_poisoning_active_round(self):
        repo = FakeRepository()
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        calls_before = list(repo.calls)

        with self.assertRaisesRegex(ValueError, "Bola sorteada"):
            coordinator.execute_draw(0)

        self.assertIs(coordinator.machine.state, RoundState.DRAWING)
        self.assertEqual(repo.calls, calls_before)

    def test_draw_repository_failure_moves_to_error_without_finalization(self):
        class FailingDrawRepository(FakeRepository):
            def execute_draw(self, command):
                self.calls.append(("draw", command))
                raise RuntimeError("draw failed")

        repo = FailingDrawRepository()
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        with self.assertRaisesRegex(RuntimeError, "draw failed"):
            coordinator.execute_draw(12)
        self.assertIs(coordinator.machine.state, RoundState.ERROR)
        self.assertEqual([call[0] for call in repo.calls], ["prepare", "draw"])

    def test_draw_result_rejects_invalid_domain_fields(self):
        invalid_values = [
            ((0, 0, None, False), ValueError),
            ((True, 0, None, False), ValueError),
            ((1, -1, None, False), ValueError),
            ((1, True, None, False), ValueError),
            ((1, 0, 123, False), TypeError),
            ((1, 0, None, 1), TypeError),
        ]
        for args, error in invalid_values:
            with self.subTest(args=args):
                with self.assertRaises(error):
                    DrawResult(*args)

    def test_draw_result_accepts_optional_play_and_card_reference(self):
        result = DrawResult(None, 0, None, False)
        self.assertIsNone(result.play_id)
        self.assertIsNone(result.card_reference)
    def test_finished_draw_finalizes(self):
        result = DrawResult(2, 0, "synthetic-card", True)
        coordinator, _, repo = self.make_coordinator(repository=FakeRepository(draw_result=result))
        self.reach_drawing(coordinator)
        coordinator.execute_draw(33)
        self.assertIs(coordinator.machine.state, RoundState.FINISHED)
        self.assertEqual(repo.calls[-1], ("finalize", 73))

    def test_finalize_failure_records_finalizing_then_error(self):
        result = DrawResult(2, 0, "synthetic-card", True)
        repo = FakeRepository(draw_result=result, finalize_error=RuntimeError("finalize failed"))
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)

        with self.assertRaisesRegex(RuntimeError, "finalize failed"):
            coordinator.execute_draw(33)

        self.assertEqual(
            coordinator.machine.history[-2:],
            [
                (RoundState.DRAWING, __import__("python_qt.sorteio_domain", fromlist=["RoundEvent"]).RoundEvent.DRAW_FINISHED, RoundState.FINALIZING),
                (RoundState.FINALIZING, __import__("python_qt.sorteio_domain", fromlist=["RoundEvent"]).RoundEvent.FAILED, RoundState.ERROR),
            ],
        )
        self.assertIsNot(coordinator.machine.state, RoundState.FINISHED)

    def test_finalize_failure_is_not_reported_as_finished(self):
        result = DrawResult(2, 0, "synthetic-card", True)
        repo = FakeRepository(draw_result=result, finalize_error=RuntimeError("finalize failed"))
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        with self.assertRaises(RuntimeError):
            coordinator.execute_draw(33)
        self.assertIs(coordinator.machine.state, RoundState.ERROR)

    def test_pause_failure_moves_to_error_without_publishing_paused_state(self):
        repo = FakeRepository(pause_error=RuntimeError("pause failed"))
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        with self.assertRaisesRegex(RuntimeError, "pause failed"):
            coordinator.pause()
        self.assertIs(coordinator.machine.state, RoundState.ERROR)
        self.assertEqual([call[0] for call in repo.calls], ["prepare", "pause"])

    def test_resume_failure_moves_to_error_without_publishing_drawing_state(self):
        repo = FakeRepository(resume_error=RuntimeError("resume failed"))
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        coordinator.pause()
        with self.assertRaisesRegex(RuntimeError, "resume failed"):
            coordinator.resume()
        self.assertIs(coordinator.machine.state, RoundState.ERROR)
        self.assertEqual([call[0] for call in repo.calls], ["prepare", "pause", "resume"])

    def test_cancel_failure_moves_to_error_without_publishing_finished_state(self):
        repo = FakeRepository(cancel_error=RuntimeError("cancel failed"))
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)
        with self.assertRaisesRegex(RuntimeError, "cancel failed"):
            coordinator.cancel()
        self.assertIs(coordinator.machine.state, RoundState.ERROR)
        self.assertEqual([call[0] for call in repo.calls], ["prepare", "cancel"])

    def test_repository_operations_are_serialized_while_draw_is_in_flight(self):
        import threading
        import time

        entered_draw = threading.Event()
        release_draw = threading.Event()
        pause_finished = threading.Event()

        class BlockingRepository(FakeRepository):
            def execute_draw(self, command):
                self.calls.append(("draw", command))
                entered_draw.set()
                if not release_draw.wait(timeout=2):
                    raise TimeoutError("test did not release draw")
                return self.draw_result

        repo = BlockingRepository()
        coordinator, _, _ = self.make_coordinator(repository=repo)
        self.reach_drawing(coordinator)

        draw_thread = threading.Thread(target=lambda: coordinator.execute_draw(12))
        draw_thread.start()
        self.assertTrue(entered_draw.wait(timeout=1), "draw did not enter repository")

        def pause_operation():
            coordinator.pause()
            pause_finished.set()

        pause_thread = threading.Thread(target=pause_operation)
        pause_thread.start()
        time.sleep(0.05)
        self.assertFalse(pause_finished.is_set(), "pause must wait for in-flight draw lock")

        release_draw.set()
        draw_thread.join(timeout=1)
        pause_thread.join(timeout=1)
        self.assertFalse(draw_thread.is_alive())
        self.assertFalse(pause_thread.is_alive())
        self.assertTrue(pause_finished.is_set())
        self.assertIs(coordinator.machine.state, RoundState.PAUSED)
        self.assertEqual([call[0] for call in repo.calls], ["prepare", "draw", "pause"])



if __name__ == "__main__":
    unittest.main()
