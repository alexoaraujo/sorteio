"""Tests for the proposed v2 persistence boundary (no SQL adapter)."""
from dataclasses import FrozenInstanceError
from uuid import uuid4
import unittest

from python_qt.ports import (
    CommandContext,
    OperationReceipt,
    VersionedRoundRepository,
)


class VersionedRepositoryPortTests(unittest.TestCase):
    def test_command_context_is_stable_and_immutable(self):
        context = CommandContext(uuid4(), uuid4(), expected_version=4)
        self.assertEqual(context.expected_version, 4)
        with self.assertRaises(FrozenInstanceError):
            context.expected_version = 5

    def test_command_context_rejects_negative_version(self):
        with self.assertRaisesRegex(ValueError, "não pode ser negativo"):
            CommandContext(uuid4(), uuid4(), expected_version=-1)

    def test_operation_receipt_exposes_replay_status(self):
        operation_id = uuid4()
        correlation_id = uuid4()
        receipt = OperationReceipt(
            operation_id, correlation_id, round_id=12,
            aggregate_version=9, replayed=True,
        )
        self.assertEqual(receipt.operation_id, operation_id)
        self.assertEqual(receipt.round_id, 12)
        self.assertTrue(receipt.replayed)

    def test_versioned_protocol_declares_all_mutating_operations(self):
        for method in (
            "prepare_round", "execute_draw", "pause_round",
            "resume_round", "cancel_round", "finalize_round",
        ):
            self.assertTrue(callable(getattr(VersionedRoundRepository, method)))


if __name__ == "__main__":
    unittest.main()
