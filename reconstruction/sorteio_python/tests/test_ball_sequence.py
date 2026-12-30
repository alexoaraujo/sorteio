import unittest

from sorteio_frame_4d0750.ball_sequence import (
    BALL_COUNT,
    LegacyBallSequence,
    map_random_single_to_one_based_index,
)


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

    def test_state_properties_are_read_only(self):
        sequence = LegacyBallSequence.create(lambda i: i)
        self.assertIsNone(sequence.current_ball)
        with self.assertRaises(AttributeError):
            sequence.draw_count = 10
        with self.assertRaises(AttributeError):
            sequence.current_ball = "10"
        self.assertEqual(sequence.next_ball(), "1")
        self.assertEqual(sequence.draw_count, 1)
        self.assertEqual(sequence.current_ball, "1")

    def test_constructor_rejects_wrong_vector_length(self):
        with self.assertRaises(ValueError):
            LegacyBallSequence([])

    def test_constructor_rejects_non_permutation(self):
        balls = [str(value) for value in range(1, BALL_COUNT + 1)]
        balls[-1] = "89"
        with self.assertRaises(ValueError):
            LegacyBallSequence(balls)

    def test_constructor_rejects_non_string_elements(self):
        balls = [str(value) for value in range(1, BALL_COUNT + 1)]
        balls[0] = 1
        with self.assertRaises(TypeError):
            LegacyBallSequence(balls)

    def test_constructor_copies_input_vector(self):
        balls = [str(value) for value in range(1, BALL_COUNT + 1)]
        sequence = LegacyBallSequence(balls)
        balls[0] = "90"
        self.assertEqual(sequence.next_ball(), "1")

    def test_constructor_rejects_non_list(self):
        with self.assertRaises(TypeError):
            LegacyBallSequence(tuple(str(value) for value in range(1, BALL_COUNT + 1)))

    def test_rng_mapping_zero_selects_first_slot(self):
        self.assertEqual(map_random_single_to_one_based_index(90, 0.0), 1)

    def test_rng_mapping_single_below_one_selects_current_slot(self):
        self.assertEqual(map_random_single_to_one_based_index(90, 0.99999994), 90)

    def test_rng_mapping_one_element_range(self):
        self.assertEqual(map_random_single_to_one_based_index(1, 0.75), 1)

    def test_rng_mapping_rejects_one_and_non_finite_values(self):
        for value in (1.0, -0.01, float("nan"), float("inf")):
            with self.subTest(value=value), self.assertRaises(ValueError):
                map_random_single_to_one_based_index(90, value)

    def test_rng_mapping_rejects_invalid_current_index(self):
        with self.assertRaises(ValueError):
            map_random_single_to_one_based_index(91, 0.5)

    def test_rejects_invalid_selector_result(self):
        with self.assertRaises(ValueError):
            LegacyBallSequence.create(lambda i: 0)

    def test_rejects_non_integer_selector_result(self):
        with self.assertRaises(TypeError):
            LegacyBallSequence.create(lambda i: True)


if __name__ == "__main__":
    unittest.main()
