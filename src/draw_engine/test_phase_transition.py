import unittest
from phase_transition import (
    END_PHASE, GameAction, PhaseTransitionError, decide_phase_transition
)

class PhaseTransitionTests(unittest.TestCase):
    def test_uses_order_not_numeric_action_code(self):
        actions = [
            GameAction(11, 20, False),
            GameAction(10, 10, True),
            GameAction(90, 30, False),
        ]
        result = decide_phase_transition(10, True, actions)
        self.assertEqual((result.status, result.cd_jogada), (11, 11))
        self.assertFalse(result.fim_rodada)
        self.assertEqual(result.mark_played_code, 11)

    def test_skips_played_actions_and_255_sentinel(self):
        actions = [
            GameAction(10, 1, True),
            GameAction(11, 2, False),
            GameAction(255, 3, False),
            GameAction(90, 4, False),
        ]
        result = decide_phase_transition(10, True, actions)
        self.assertEqual(result.status, 11)

    def test_no_winner_keeps_current_phase(self):
        result = decide_phase_transition(11, False, [GameAction(10, 1, False)])
        self.assertEqual((result.status, result.cd_jogada), (11, 11))
        self.assertFalse(result.fim_rodada)
        self.assertIsNone(result.mark_played_code)

    def test_no_pending_non_sentinel_action_finishes_round(self):
        actions = [GameAction(10, 1, True), GameAction(255, 2, False)]
        result = decide_phase_transition(11, True, actions)
        self.assertEqual((result.status, result.cd_jogada), (END_PHASE, END_PHASE))
        self.assertTrue(result.fim_rodada)
        self.assertEqual(result.mark_played_code, END_PHASE)

    def test_order_tie_rejected_to_avoid_nondeterministic_top_one(self):
        actions = [GameAction(10, 1, False), GameAction(11, 1, False)]
        with self.assertRaises(PhaseTransitionError):
            decide_phase_transition(10, True, actions)

    def test_invalid_action_shape_rejected(self):
        actions = [GameAction(10, 1, 0)]
        with self.assertRaises(PhaseTransitionError):
            decide_phase_transition(10, True, actions)

if __name__ == "__main__":
    unittest.main(verbosity=2)
