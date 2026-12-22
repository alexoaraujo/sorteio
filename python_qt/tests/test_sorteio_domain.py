import unittest
from decimal import Decimal

from python_qt.sorteio_domain import DrawCommand, InvalidTransition, RoundEvent, RoundState, RoundStateMachine, validate_money


class DomainStateTests(unittest.TestCase):
    def test_happy_path(self):
        machine = RoundStateMachine()
        for event, expected in (
            (RoundEvent.CONFIGURATION_LOADED, RoundState.READY),
            (RoundEvent.START_REQUESTED, RoundState.PREPARING),
            (RoundEvent.ROUND_PREPARED, RoundState.WAITING_SCHEDULE),
            (RoundEvent.SCHEDULE_REACHED, RoundState.COUNTDOWN),
            (RoundEvent.DRAW_CONFIRMED, RoundState.DRAWING),
        ):
            self.assertIs(machine.apply(event), expected)

    def test_pause_resume(self):
        machine = RoundStateMachine(state=RoundState.DRAWING)
        self.assertIs(machine.apply(RoundEvent.PAUSE_CONFIRMED), RoundState.PAUSED)
        self.assertIs(machine.apply(RoundEvent.RESUME_CONFIRMED), RoundState.DRAWING)

    def test_invalid_transition_is_rejected(self):
        with self.assertRaises(InvalidTransition):
            RoundStateMachine().apply(RoundEvent.DRAW_CONFIRMED)

    def test_money_validation(self):
        self.assertEqual(validate_money(Decimal("12.3")), Decimal("12.30"))
        with self.assertRaises(ValueError):
            validate_money(Decimal("-1"))
        with self.assertRaises(ValueError):
            validate_money(Decimal("NaN"))


if __name__ == "__main__":
    unittest.main()


    def test_draw_command_validates_ball_and_round(self):
        self.assertEqual(DrawCommand(1, 90).ball_value, 90)
        for round_id, ball in ((0, 1), (-1, 1), (1, 0), (1, 91), (True, 1), (1, 2.5)):
            with self.subTest(round_id=round_id, ball=ball):
                with self.assertRaises(ValueError):
                    DrawCommand(round_id, ball)

    def test_draw_command_requires_boolean_cancel_flag(self):
        with self.assertRaises(TypeError):
            DrawCommand(1, 1, 1)
