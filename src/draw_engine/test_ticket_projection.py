import unittest
from ticket_projection import (
    TicketProjectionError, project_ticket, validate_card, line_status, bingo_status
)

CARD = {ball: pos for pos, ball in enumerate(range(1, 16), start=1)}

class TicketProjectionTests(unittest.TestCase):
    def test_empty_card(self):
        p = project_ticket(CARD, [])
        self.assertEqual(p.sorteado_mask, 0)
        self.assertEqual(p.row_counts, (0, 0, 0))
        self.assertEqual((p.total_hits, p.most_complete_row, p.closed_rows), (0, 0, 0))

    def test_positions_map_to_three_rows_and_legacy_bitmap(self):
        p = project_ticket(CARD, [1, 5, 6, 10, 11, 15])
        self.assertEqual(p.row_counts, (2, 2, 2))
        self.assertEqual(p.sorteado_mask, (1 << 0) | (1 << 4) | (1 << 5) |
                         (1 << 9) | (1 << 10) | (1 << 14))
        self.assertEqual(p.total_hits, 6)
        self.assertEqual(p.most_complete_row, 2)

    def test_line_winner(self):
        p = project_ticket(CARD, [1, 2, 3, 4, 5])
        self.assertEqual(p.row_counts, (5, 0, 0))
        self.assertEqual(p.closed_rows, 1)
        self.assertEqual(line_status([p]), {
            "has_winner": True, "winner_count": 1, "players_to_hit": -1
        })

    def test_line_near_winner_count(self):
        p = project_ticket(CARD, [1, 2, 3, 4])
        self.assertEqual(line_status([p])["players_to_hit"], 1)

    def test_bingo_requires_all_three_rows_closed(self):
        p = project_ticket(CARD, list(range(1, 16)))
        self.assertEqual(p.row_counts, (5, 5, 5))
        self.assertEqual(p.total_hits, 15)
        self.assertEqual(p.closed_rows, 3)
        self.assertTrue(bingo_status([p])["has_winner"])

    def test_bingo_near_winner_count(self):
        p = project_ticket(CARD, list(range(1, 15)))
        self.assertEqual(p.total_hits, 14)
        self.assertEqual(bingo_status([p])["players_to_hit"], 1)

    def test_cancel_is_rebuild_not_xor_delta(self):
        drawn = [1, 2, 3, 4, 5, 6]
        first = project_ticket(CARD, drawn)
        after_cancel = project_ticket(CARD, [1, 2, 3, 4, 6])
        self.assertEqual(first.row_counts, (5, 1, 0))
        self.assertEqual(after_cancel.row_counts, (4, 1, 0))
        self.assertEqual(after_cancel.sorteado_mask, sum(1 << (p - 1) for p in [1,2,3,4,6]))
        self.assertEqual(project_ticket(CARD, [1,2,3,4,6]), after_cancel)

    def test_reject_duplicate_active_ball(self):
        with self.assertRaises(TicketProjectionError):
            project_ticket(CARD, [1, 1])

    def test_reject_invalid_card_shape(self):
        with self.assertRaises(TicketProjectionError):
            validate_card({1: 1, 2: 2})

    def test_reject_duplicate_card_position(self):
        bad = dict(CARD)
        bad[15] = 14
        with self.assertRaises(TicketProjectionError):
            validate_card(bad)

    def test_reject_out_of_range_ball(self):
        with self.assertRaises(TicketProjectionError):
            project_ticket(CARD, [255])

    def test_multiple_winners_are_all_reported(self):
        p = project_ticket(CARD, [1,2,3,4,5])
        self.assertEqual(line_status([p,p])["winner_count"], 2)

    def test_unassigned_cards_never_become_prize_winners(self):
        from ticket_projection import eligible_winner_indices
        line = project_ticket(CARD, [1,2,3,4,5])
        bingo = project_ticket(CARD, list(range(1,16)))
        self.assertEqual(eligible_winner_indices("LINE", [line,line], [False,True]), (1,))
        self.assertEqual(eligible_winner_indices("BINGO", [bingo,bingo], [True,False]), (0,))

    def test_eligible_winner_flags_must_align(self):
        from ticket_projection import eligible_winner_indices
        p = project_ticket(CARD, [1,2,3,4,5])
        with self.assertRaises(TicketProjectionError):
            eligible_winner_indices("LINE", [p], [])

if __name__ == "__main__":
    unittest.main(verbosity=2)
