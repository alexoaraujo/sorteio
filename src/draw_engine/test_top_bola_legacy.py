import unittest
from decimal import Decimal

from top_bola_legacy import (
    TopBolaAllocationError,
    TopBolaCandidate,
    legacy_top_bola_share,
    plan_legacy_top_bola_awards,
)


class LegacyTopBolaTests(unittest.TestCase):
    def test_ccur_rounding_differs_from_sql_money_truncation(self):
        self.assertEqual(legacy_top_bola_share("1.0000", 3), Decimal("0.3333"))
        self.assertEqual(legacy_top_bola_share("1.0000", 6), Decimal("0.1667"))
        self.assertEqual(legacy_top_bola_share("1.0000", 7), Decimal("0.1429"))
        self.assertEqual(legacy_top_bola_share("2.0000", 3), Decimal("0.6667"))

    def test_older_daily_top_bola_divisors_from_historical_table(self):
        self.assertEqual(legacy_top_bola_share("198.0000", 9), Decimal("22.0000"))
        self.assertEqual(legacy_top_bola_share("196.0000", 7), Decimal("28.0000"))
        self.assertEqual(legacy_top_bola_share("200.0000", 3), Decimal("66.6667"))

    def test_rounding_can_leave_small_overallocation(self):
        share = legacy_top_bola_share("2.0000", 3)
        self.assertEqual(share * 3, Decimal("2.0001"))

    def test_candidate_record_count_is_the_divisor(self):
        candidates = [
            TopBolaCandidate(100, 1, 11),
            TopBolaCandidate(101, 2, 21),
            TopBolaCandidate(102, 3, 31),
        ]
        plan = plan_legacy_top_bola_awards("200.0000", candidates)
        self.assertEqual(plan.candidate_count, 3)
        self.assertEqual(plan.share_per_candidate, Decimal("66.6667"))
        self.assertEqual(len(plan.awards), 3)
        self.assertEqual(plan.amount_awarded_in_this_run, Decimal("200.0001"))

    def test_existing_award_is_skipped_but_stays_in_divisor(self):
        candidates = [
            TopBolaCandidate(100, 1, 11),
            TopBolaCandidate(101, 2, 21),
            TopBolaCandidate(102, 3, 31),
        ]
        plan = plan_legacy_top_bola_awards(
            "200.0000", candidates, existing_awards={(100, 1)}
        )
        self.assertEqual(plan.candidate_count, 3)
        self.assertEqual(plan.share_per_candidate, Decimal("66.6667"))
        self.assertEqual(
            [(a.round_id, a.player_id) for a in plan.awards],
            [(101, 2), (102, 3)],
        )
        self.assertEqual(len(plan.skipped_candidates), 1)
        self.assertEqual(plan.amount_awarded_in_this_run, Decimal("133.3334"))

    def test_duplicate_player_round_different_cards_awarded_once(self):
        candidates = [
            TopBolaCandidate(100, 1, 11),
            TopBolaCandidate(100, 1, 12),
        ]
        plan = plan_legacy_top_bola_awards("100.0000", candidates)
        self.assertEqual(plan.candidate_count, 2)
        self.assertEqual(plan.share_per_candidate, Decimal("50.0000"))
        self.assertEqual(len(plan.awards), 1)
        self.assertEqual(plan.awards[0].card_id, 11)
        self.assertEqual(plan.skipped_candidates[0].card_id, 12)

    def test_same_player_in_different_rounds_can_receive_two_awards(self):
        candidates = [
            TopBolaCandidate(100, 1, 11),
            TopBolaCandidate(101, 1, 11),
        ]
        plan = plan_legacy_top_bola_awards("100.0000", candidates)
        self.assertEqual(len(plan.awards), 2)

    def test_empty_candidate_set_rejected(self):
        with self.assertRaises(TopBolaAllocationError):
            plan_legacy_top_bola_awards("200.0000", [])

    def test_invalid_amount_and_existing_key_rejected(self):
        with self.assertRaises(TopBolaAllocationError):
            legacy_top_bola_share("NaN", 2)
        with self.assertRaises(TopBolaAllocationError):
            plan_legacy_top_bola_awards(
                "200.0000", [TopBolaCandidate(1, 1, 1)], existing_awards={(0, 1)}
            )

    def test_invalid_candidate_identifier_rejected(self):
        with self.assertRaises(TopBolaAllocationError):
            TopBolaCandidate(1, 0, 1)


if __name__ == "__main__":
    unittest.main(verbosity=2)
