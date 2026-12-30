import unittest
from dataclasses import FrozenInstanceError

from round_lifecycle import (
    CANCELLED_STATUS,
    CLOSED_STATUS,
    FINAL_PROGRAM_SITUATION,
    SALES_STATUS,
    cancel_round_plan,
    finalize_round_plan,
    interrupt_round_plan,
    restart_sales_plan,
)


class RoundLifecyclePlanTests(unittest.TestCase):
    def test_cancel_is_status_254_with_audit_and_no_interruption_mutation(self):
        plan = cancel_round_plan()
        self.assertEqual(plan.operation, "CANCEL")
        self.assertEqual(plan.status_value, CANCELLED_STATUS)
        self.assertEqual(plan.status_value, 254)
        self.assertIsNone(plan.interrupted_value)
        self.assertFalse(plan.set_finished_at)
        self.assertEqual(
            plan.cancellation_audit_fields,
            ("ID_Rodada", "Dt_Cancelamento", "Cd_Usuario", "Motivo"),
        )
        self.assertFalse(plan.mark_all_actions_except_255_played)

    def test_interrupt_is_255_with_interruption_flag_and_end_timestamp(self):
        plan = interrupt_round_plan()
        self.assertEqual(plan.operation, "INTERRUPT")
        self.assertEqual(plan.status_value, CLOSED_STATUS)
        self.assertEqual(plan.status_value, 255)
        self.assertIs(plan.interrupted_value, True)
        self.assertTrue(plan.set_finished_at)
        self.assertIs(plan.presale_enabled_value, False)
        self.assertTrue(plan.mark_all_actions_except_255_played)
        self.assertEqual(plan.cancellation_audit_fields, ())

    def test_restart_sales_returns_to_status_1_and_reopens_only_10_and_12(self):
        plan = restart_sales_plan()
        self.assertEqual(plan.operation, "RESTART_SALES")
        self.assertEqual(plan.status_value, SALES_STATUS)
        self.assertEqual(plan.status_value, 1)
        self.assertIs(plan.interrupted_value, False)
        self.assertEqual(plan.reset_action_codes_to_pending, (10, 12))
        self.assertIsNone(plan.presale_enabled_value)
        self.assertFalse(plan.set_finished_at)

    def test_finalize_does_not_itself_write_status_or_interruption_flag(self):
        plan = finalize_round_plan()
        self.assertEqual(plan.operation, "FINALIZE")
        self.assertIsNone(plan.status_value)
        self.assertIsNone(plan.interrupted_value)
        self.assertTrue(plan.set_finished_at)
        self.assertTrue(plan.mark_all_actions_except_255_played)
        self.assertEqual(plan.program_situation_value, FINAL_PROGRAM_SITUATION)
        self.assertEqual(plan.program_situation_value, 4)

    def test_status_255_does_not_identify_interrupt_by_itself(self):
        interrupted = interrupt_round_plan()
        finalized = finalize_round_plan()
        self.assertEqual(interrupted.status_value, 255)
        self.assertIsNone(finalized.status_value)
        self.assertIs(interrupted.interrupted_value, True)
        self.assertIsNone(finalized.interrupted_value)

    def test_cancel_and_interrupt_are_distinct_operations(self):
        cancel = cancel_round_plan()
        interrupt = interrupt_round_plan()
        self.assertNotEqual(cancel.operation, interrupt.operation)
        self.assertNotEqual(cancel.status_value, interrupt.status_value)
        self.assertTrue(cancel.cancellation_audit_fields)
        self.assertFalse(interrupt.cancellation_audit_fields)

    def test_restart_does_not_claim_to_reenable_presale(self):
        plan = restart_sales_plan()
        self.assertIsNone(plan.presale_enabled_value)

    def test_all_plans_are_immutable_effect_descriptions(self):
        plan = cancel_round_plan()
        with self.assertRaises(FrozenInstanceError):
            plan.status_value = 1


if __name__ == "__main__":
    unittest.main(verbosity=2)
