import unittest
from datetime import datetime, timedelta

from sorteio_frame_4d0750.time_format import difference, from_datediff_seconds


class LegacyTimeFormatTests(unittest.TestCase):
    def test_positive_second_and_minute_boundaries(self):
        self.assertEqual(from_datediff_seconds(0), "00:00")
        self.assertEqual(from_datediff_seconds(1), "00:01")
        self.assertEqual(from_datediff_seconds(59), "00:59")
        self.assertEqual(from_datediff_seconds(60), "01:00")
        self.assertEqual(from_datediff_seconds(61), "01:01")
        self.assertEqual(from_datediff_seconds(3599), "59:59")

    def test_negative_arithmetic_preserves_legacy_quirk(self):
        self.assertEqual(from_datediff_seconds(-1), "00:01")
        self.assertEqual(from_datediff_seconds(-59), "00:59")
        self.assertEqual(from_datediff_seconds(-60), "01:00")
        self.assertEqual(from_datediff_seconds(-61), "01:121")
        self.assertEqual(from_datediff_seconds(-119), "01:179")

    def test_char_five_assignment_truncates_long_minutes(self):
        self.assertEqual(from_datediff_seconds(6000), "100:0")
        self.assertEqual(len(from_datediff_seconds(6000)), 5)

    def test_null_propagation(self):
        self.assertIsNone(difference(None, datetime(2026, 1, 1)))
        self.assertIsNone(difference(datetime(2026, 1, 1), None))

    def test_datediff_counts_second_boundaries(self):
        start = datetime(2026, 1, 1, 12, 0, 0, 900000)
        end = start + timedelta(milliseconds=200)
        self.assertEqual(difference(start, end), "00:01")

    def test_invalid_and_overflow_inputs(self):
        with self.assertRaises(OverflowError):
            from_datediff_seconds(-(2**31))
        with self.assertRaises(OverflowError):
            from_datediff_seconds(2**31)
        with self.assertRaises(TypeError):
            from_datediff_seconds(True)


if __name__ == "__main__":
    unittest.main()
