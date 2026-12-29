import unittest

from sorteio_frame_4d0750.vb6_random import LegacyVb6Random


class LegacyVb6RandomTests(unittest.TestCase):
    def test_known_24_bit_lcg_transition(self):
        rng = LegacyVb6Random(0x00050000)
        self.assertAlmostEqual(rng.next_single(), 0.7055475, places=7)
        self.assertEqual(rng.state, 0x00B49EC3)

    def test_randomize_timer_single_mixes_middle_word_and_preserves_outer_bytes(self):
        rng = LegacyVb6Random(0x12345678)
        rng.randomize_from_time_of_day(12, 0, 0, 125)
        self.assertEqual(rng.state, 0x12870878)
        self.assertAlmostEqual(rng.next_single(), 0.024984062, places=7)
        self.assertEqual(rng.state, 0x0006655B)

    def test_timer_rounding_to_midnight_is_accepted(self):
        rng = LegacyVb6Random(0x12345678)
        rng.randomize_from_time_of_day(23, 59, 59, 999)
        self.assertNotEqual(rng.state, 0x12345678)

    def test_timer_input_is_rounded_to_single_before_bit_mixing(self):
        rng = LegacyVb6Random(0x12345678)
        rng.randomize_from_timer_single(43200.12500001)
        expected = LegacyVb6Random(0x12345678)
        expected.randomize_from_timer_single(43200.125)
        self.assertEqual(rng.state, expected.state)

    def test_randomize_rejects_timer_outside_day(self):
        for value in (-1.0, 86400.125, float("nan"), float("inf")):
            with self.subTest(value=value), self.assertRaises(ValueError):
                LegacyVb6Random(0x50000).randomize_from_timer_single(value)

    def test_generated_ball_sequence_is_a_permutation(self):
        rng = LegacyVb6Random(0x00050000)
        sequence = rng.create_shuffled_ball_sequence()
        balls = [sequence.next_ball() for _ in range(90)]
        self.assertEqual(len(set(balls)), 90)
        self.assertEqual(set(balls), {str(i) for i in range(1, 91)})


if __name__ == "__main__":
    unittest.main()
