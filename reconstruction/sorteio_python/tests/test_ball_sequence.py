import unittest

from sorteio_frame_4d0750.ball_sequence import BALL_COUNT, LegacyBallSequence


class LegacyBallSequenceTests(unittest.TestCase):
    def test_identity_selector_preserves_initial_order(self):
        calls = []
        sequence = LegacyBallSequence.create(lambda i: calls.append(i) or i)
        self.assertEqual(calls, list(range(90, 0, -1)))
        self.assertEqual(sequence.next_ball(), "1")
        self.assertEqual(sequence.next_ball(), "2")

    def test_descending_swaps_preserve_all_90_values(self):
        sequence = LegacyBallSequence.create(lambda i: 1)
        values = [sequence.next_ball() for _ in range(BALL_COUNT)]
        self.assertEqual(len(values), 90)
        self.assertEqual(set(values), {str(i) for i in range(1, 91)})
        self.assertEqual(len(set(values)), 90)
        self.assertEqual(sequence.draw_count, 90)

    def test_91st_draw_is_out_of_bounds(self):
        sequence = LegacyBallSequence.create(lambda i: i)
        for _ in range(BALL_COUNT):
            sequence.next_ball()
        with self.assertRaises(IndexError):
            sequence.next_ball()
        self.assertEqual(sequence.draw_count, 91)

    def test_rejects_invalid_selector_result(self):
        with self.assertRaises(ValueError):
            LegacyBallSequence.create(lambda i: 0)

    def test_rejects_non_integer_selector_result(self):
        with self.assertRaises(TypeError):
            LegacyBallSequence.create(lambda i: True)


if __name__ == "__main__":
    unittest.main()
