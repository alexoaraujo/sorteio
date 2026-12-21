import unittest
from decimal import Decimal

from python_qt.sorteio_domain import (
    InvalidTransition,
    RoundEvent,
    RoundState,
    RoundStateMachine,
    validate_money,
)


class StateMachineTests(unittest.TestCase):
    def test_happy_path_to_drawing(self):
        machine = RoundStateMachine()
        self.assertEqual(machine.apply(RoundEvent.CONFIGURATION_LOADED), RoundState.READY)
        self.assertEqual(machine.apply(RoundEvent.START_REQUESTED), RoundState.PREPARING)
        self.assertEqual(machine.apply(RoundEvent.ROUND_PREPARED), RoundState.WAITING_SCHEDULE)
        self.assertEqual(machine.apply(RoundEvent.SCHEDULE_REACHED), RoundState.COUNTDOWN)
        self.assertEqual(machine.apply(RoundEvent.DRAW_CONFIRMED), RoundState.DRAWING)

    def test_pause_resume(self):
        machine = RoundStateMachine(state=RoundState.DRAWING)
        machine.apply(RoundEvent.PAUSE_CONFIRMED)
        self.assertEqual(machine.apply(RoundEvent.RESUME_CONFIRMED), RoundState.DRAWING)

    def test_reject_invalid_transition(self):
        machine = RoundStateMachine()
        with self.assertRaises(InvalidTransition):
            machine.apply(RoundEvent.DRAW_CONFIRMED)

    def test_money_validation(self):
        self.assertEqual(validate_money(Decimal("12.3")), Decimal("12.30"))
        with self.assertRaises(ValueError):
            validate_money(Decimal("-1"))


if __name__ == "__main__":
    unittest.main()
