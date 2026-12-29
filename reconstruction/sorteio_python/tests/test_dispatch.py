import unittest

from sorteio_frame_4d0750 import Branch, classify_control_value


class DispatchTests(unittest.TestCase):
    def test_observed_values(self):
        self.assertIs(classify_control_value(3), Branch.TARGET_004D1872)
        self.assertIs(classify_control_value(4), Branch.TARGET_004D19D6)
        self.assertIs(classify_control_value(5), Branch.TARGET_004D19E7)

    def test_default_branch(self):
        for value in (0, 1, 2, 6, 0xFFFFFFFF):
            with self.subTest(value=value):
                self.assertIs(classify_control_value(value), Branch.TARGET_004D19F6)

    def test_rejects_out_of_range(self):
        for value in (-1, 0x100000000):
            with self.subTest(value=value):
                with self.assertRaises(ValueError):
                    classify_control_value(value)

    def test_rejects_bool_and_non_integer(self):
        for value in (True, 3.0, "3", None):
            with self.subTest(value=value):
                with self.assertRaises(TypeError):
                    classify_control_value(value)


if __name__ == "__main__":
    unittest.main()
