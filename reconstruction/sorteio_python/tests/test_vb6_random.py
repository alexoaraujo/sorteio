import unittest

from sorteio_frame_4d0750.vb6_random import LegacyVb6Random


class LegacyVb6RandomTests(unittest.TestCase):
    def test_runtime_default_seed_and_known_lcg_vector(self):
        rng = LegacyVb6Random()
        self.assertEqual(rng.state, 0x00050000)
        expected = [
            (0x00B49EC3, 0.7055475), (0x00888E7A, 0.5334240),
            (0x00945B55, 0.5795186), (0x004A20C4, 0.2895625),
            (0x004D4C77, 0.3019480), (0x00C6555E, 0.7747401),
            (0x000396A9, 0.01401764), (0x00C2BEC8, 0.7607236),
            (0x00D0826B, 0.8144900), (0x00B58382, 0.7090379),
        ]
        for state, value in expected:
            with self.subTest(state=hex(state)):
                self.assertAlmostEqual(rng.next_single(), value, places=7)
                self.assertEqual(rng.state, state)

    def test_randomize_timer_single_mixes_middle_word_and_preserves_outer_bytes(self):
        rng = LegacyVb6Random(0x12345678)
        rng.randomize_from_time_of_day(12, 0, 0, 125)
        self.assertEqual(rng.state, 0x12870878)
        self.assertAlmostEqual(rng.next_single(), 0.024984062, places=7)
        self.assertEqual(rng.state, 0x0006655B)

    def test_timer_rounding_to_midnight_is_accepted(self):
        rng = LegacyVb6Random(0x12345678)
        rng.randomize_from_time_of_day(23, 59, 59, 999)
        expected = LegacyVb6Random(0x12345678)
        expected.randomize_from_timer_single(86400.0)
        self.assertEqual(rng.state, expected.state)

    def test_default_seed_randomize_timer_and_shuffle_vector(self):
        rng = LegacyVb6Random()
        rng.randomize_from_time_of_day(12, 0, 0, 125)
        self.assertEqual(rng.state, 0x00870800)
        sequence = rng.create_shuffled_ball_sequence()
        prefix = [sequence.next_ball() for _ in range(10)]
        self.assertEqual(prefix, ["48", "64", "74", "51", "30", "60", "39", "49", "29", "8"])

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

    def test_generated_ball_sequence_matches_deterministic_prefix(self):
        sequence = LegacyVb6Random().create_shuffled_ball_sequence()
        balls = [sequence.next_ball() for _ in range(90)]
        self.assertEqual(balls[:10], ["30", "16", "11", "78", "3", "47", "85", "8", "71", "76"])
        self.assertEqual(len(set(balls)), 90)
        self.assertEqual(set(balls), {str(i) for i in range(1, 91)})


if __name__ == "__main__":
    unittest.main()
