import unittest
from decimal import Decimal
from prize_allocation import PrizeAllocationError, legacy_money_share, legacy_money_split

class LegacyMoneyAllocationTests(unittest.TestCase):
    def test_matches_observed_money_division_truncation(self):
        self.assertEqual(legacy_money_share("1.0000", 3), Decimal("0.3333"))
        self.assertEqual(legacy_money_share("2.0000", 3), Decimal("0.6666"))
        self.assertEqual(legacy_money_share("1.0000", 6), Decimal("0.1666"))
        self.assertEqual(legacy_money_share("5.0000", 6), Decimal("0.8333"))

    def test_remainder_is_not_redistributed(self):
        share, remainder = legacy_money_split("1.0000", 3)
        self.assertEqual(share, Decimal("0.3333"))
        self.assertEqual(remainder, Decimal("0.0001"))
        self.assertEqual(share * 3 + remainder, Decimal("1.0000"))

    def test_exact_division_has_no_remainder(self):
        share, remainder = legacy_money_split("1.0000", 4)
        self.assertEqual(share, Decimal("0.2500"))
        self.assertEqual(remainder, Decimal("0.0000"))

    def test_negative_amount_truncates_toward_zero(self):
        self.assertEqual(legacy_money_share("-1.0000", 3), Decimal("-0.3333"))

    def test_zero_winners_rejected(self):
        with self.assertRaises(PrizeAllocationError):
            legacy_money_share("1.00", 0)

    def test_non_finite_amount_rejected(self):
        with self.assertRaises(PrizeAllocationError):
            legacy_money_share("NaN", 2)

    def test_invalid_count_rejected(self):
        with self.assertRaises(PrizeAllocationError):
            legacy_money_share("1.00", True)

if __name__ == "__main__":
    unittest.main(verbosity=2)
