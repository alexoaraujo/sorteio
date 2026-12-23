"""Testes de contrato para um repositório em memória.

O fake define apenas semântica de teste do novo Protocol RoundRepository.
Não reproduz SQL Server/VB6 e não deve ser usado em produção.
"""
from __future__ import annotations

from copy import deepcopy
import unittest

from python_qt.sorteio_domain import DrawCommand, DrawResult


class FakeRoundRepository:
    """Fake transacional, isolado em memória e com falha de commit injetável."""

    def __init__(self):
        self.rounds = {}
        self.draws = {}
        self._next_round_id = 1
        self._next_play_id = 1
        self.fail_next_commit = False

    def _atomic(self, operation):
        snapshot = (
            deepcopy(self.rounds),
            deepcopy(self.draws),
            self._next_round_id,
            self._next_play_id,
        )
        try:
            result = operation()
            if self.fail_next_commit:
                self.fail_next_commit = False
                raise RuntimeError("falha sintética antes do commit")
            return result
        except Exception:
            (
                self.rounds,
                self.draws,
                self._next_round_id,
                self._next_play_id,
            ) = snapshot
            raise

    def prepare_round(self, schedule_id: int) -> int:
        if schedule_id <= 0:
            raise ValueError("schedule_id deve ser positivo")

        def operation():
            round_id = self._next_round_id
            self._next_round_id += 1
            self.rounds[round_id] = {
                "schedule_id": schedule_id,
                "state": "ready",
            }
            self.draws[round_id] = []
            return round_id

        return self._atomic(operation)

    def execute_draw(self, command: DrawCommand) -> DrawResult:
        def operation():
            row = self.rounds[command.round_id]
            if row["state"] not in ("ready", "drawing"):
                raise RuntimeError("rodada não aceita operação de sorteio")
            play_id = self._next_play_id
            self._next_play_id += 1
            self.draws[command.round_id].append(
                {"play_id": play_id, "ball_value": command.ball_value}
            )
            row["state"] = "drawing"
            return DrawResult(
                play_id=play_id,
                players_to_complete=0,
                card_reference="SYNTHETIC",
                round_finished=False,
            )

        return self._atomic(operation)

    def pause_round(self, round_id: int) -> None:
        self._set_state(round_id, "drawing", "paused")

    def resume_round(self, round_id: int) -> None:
        self._set_state(round_id, "paused", "drawing")

    def cancel_round(self, round_id: int) -> None:
        def operation():
            row = self.rounds[round_id]
            if row["state"] == "cancelled":
                return
            if row["state"] not in ("drawing", "paused"):
                raise RuntimeError("rodada só pode ser cancelada durante execução ou pausa")
            row["state"] = "cancelled"

        self._atomic(operation)

    def finalize_round(self, round_id: int) -> None:
        def operation():
            row = self.rounds[round_id]
            if row["state"] == "finished":
                return
            if row["state"] != "drawing":
                raise RuntimeError("rodada só pode ser finalizada após iniciar o sorteio")
            row["state"] = "finished"

        self._atomic(operation)

    def _set_state(self, round_id: int, expected: str, target: str) -> None:
        def operation():
            row = self.rounds[round_id]
            if row["state"] != expected:
                raise RuntimeError(
                    f"estado esperado {expected}, encontrado {row['state']}"
                )
            row["state"] = target

        self._atomic(operation)


class RoundRepositoryContractTests(unittest.TestCase):
    def setUp(self):
        self.repository = FakeRoundRepository()
        for method in (
            "prepare_round", "execute_draw", "pause_round",
            "resume_round", "cancel_round", "finalize_round",
        ):
            self.assertTrue(callable(getattr(self.repository, method)))

    def test_prepare_returns_distinct_ids(self):
        first = self.repository.prepare_round(10)
        second = self.repository.prepare_round(11)
        self.assertNotEqual(first, second)
        self.assertEqual(self.repository.rounds[first]["state"], "ready")

    def test_draw_records_synthetic_command_and_result(self):
        round_id = self.repository.prepare_round(10)
        result = self.repository.execute_draw(DrawCommand(round_id, 7))
        self.assertEqual(result, DrawResult(1, 0, "SYNTHETIC", False))
        self.assertEqual(
            self.repository.draws[round_id],
            [{"play_id": 1, "ball_value": 7}],
        )

    def test_pause_resume_lifecycle(self):
        round_id = self.repository.prepare_round(10)
        self.repository.execute_draw(DrawCommand(round_id, 12))
        self.repository.pause_round(round_id)
        self.assertEqual(self.repository.rounds[round_id]["state"], "paused")
        self.repository.resume_round(round_id)
        self.assertEqual(self.repository.rounds[round_id]["state"], "drawing")

    def test_cancel_is_idempotent_and_terminal(self):
        round_id = self.repository.prepare_round(10)
        self.repository.execute_draw(DrawCommand(round_id, 5))
        self.repository.cancel_round(round_id)
        self.repository.cancel_round(round_id)
        self.assertEqual(self.repository.rounds[round_id]["state"], "cancelled")
        with self.assertRaises(RuntimeError):
            self.repository.finalize_round(round_id)

    def test_finalize_is_terminal(self):
        round_id = self.repository.prepare_round(10)
        self.repository.execute_draw(DrawCommand(round_id, 8))
        self.repository.finalize_round(round_id)
        self.repository.finalize_round(round_id)
        self.assertEqual(self.repository.rounds[round_id]["state"], "finished")
        with self.assertRaises(RuntimeError):
            self.repository.cancel_round(round_id)

    def test_cancel_and_finalize_reject_unstarted_round(self):
        round_id = self.repository.prepare_round(10)
        before = deepcopy(self.repository.rounds)
        with self.assertRaisesRegex(RuntimeError, "cancelada"):
            self.repository.cancel_round(round_id)
        with self.assertRaisesRegex(RuntimeError, "finalizada"):
            self.repository.finalize_round(round_id)
        self.assertEqual(self.repository.rounds, before)

    def test_failed_commit_rolls_back_all_mutations(self):
        round_id = self.repository.prepare_round(10)
        before_rounds = deepcopy(self.repository.rounds)
        before_draws = deepcopy(self.repository.draws)
        self.repository.fail_next_commit = True
        with self.assertRaisesRegex(RuntimeError, "falha sintética"):
            self.repository.execute_draw(DrawCommand(round_id, 23))
        self.assertEqual(self.repository.rounds, before_rounds)
        self.assertEqual(self.repository.draws, before_draws)
        self.assertEqual(self.repository._next_play_id, 1)

    def test_unknown_round_does_not_mutate_repository(self):
        before = deepcopy(self.repository.rounds)
        with self.assertRaises(KeyError):
            self.repository.cancel_round(999)
        self.assertEqual(self.repository.rounds, before)


if __name__ == "__main__":
    unittest.main()
