"""Pure, deterministic projection of a 15-position legacy bingo ticket.

This module intentionally does not access SQL Server or legacy tables.
"""
from __future__ import annotations
from dataclasses import dataclass
from typing import Iterable, Mapping

BALL_MIN = 1
BALL_MAX = 90
POSITIONS = tuple(range(1, 16))
ROW_RANGES = (range(1, 6), range(6, 11), range(11, 16))

class TicketProjectionError(ValueError):
    pass

@dataclass(frozen=True)
class TicketProjection:
    sorteado_mask: int
    row_counts: tuple[int, int, int]
    total_hits: int
    most_complete_row: int
    closed_rows: int

def validate_card(index_by_ball: Mapping[int, int]) -> None:
    if len(index_by_ball) != 15:
        raise TicketProjectionError("a playable card must map exactly 15 balls")
    balls = list(index_by_ball.keys())
    positions = list(index_by_ball.values())
    if any(type(ball) is not int or not BALL_MIN <= ball <= BALL_MAX for ball in balls):
        raise TicketProjectionError("card balls must be integers in 1..90")
    if any(type(pos) is not int or pos not in POSITIONS for pos in positions):
        raise TicketProjectionError("card positions must be integers in 1..15")
    if len(set(balls)) != 15 or set(positions) != set(POSITIONS):
        raise TicketProjectionError("card must have unique balls and positions 1..15")

def project_ticket(index_by_ball: Mapping[int, int],
                   active_balls: Iterable[int]) -> TicketProjection:
    """Rebuild all derived counters from active draw events; never apply deltas."""
    validate_card(index_by_ball)
    active = list(active_balls)
    if any(type(ball) is not int or not BALL_MIN <= ball <= BALL_MAX for ball in active):
        raise TicketProjectionError("active draw balls must be integers in 1..90")
    if len(active) != len(set(active)):
        raise TicketProjectionError("active draw events contain duplicate balls")
    positions_hit = [index_by_ball[ball] for ball in active if ball in index_by_ball]
    mask = 0
    for pos in positions_hit:
        mask |= 1 << (pos - 1)
    rows = tuple(sum(1 for pos in positions_hit if pos in row) for row in ROW_RANGES)
    total = sum(rows)
    most = max(rows)
    closed = sum(1 for count in rows if count == 5)
    return TicketProjection(mask, rows, total, most, closed)

def line_status(projections: Iterable[TicketProjection]) -> dict:
    values = list(projections)
    winners = [p for p in values if p.most_complete_row == 5]
    return {
        "has_winner": bool(winners),
        "winner_count": len(winners),
        "players_to_hit": -1 if winners else sum(1 for p in values if p.most_complete_row == 4),
    }

def bingo_status(projections: Iterable[TicketProjection]) -> dict:
    values = list(projections)
    winners = [p for p in values if p.total_hits == 15 and p.closed_rows == 3]
    return {
        "has_winner": bool(winners),
        "winner_count": len(winners),
        "players_to_hit": -1 if winners else sum(1 for p in values if p.total_hits == 14),
    }

def eligible_winner_indices(phase: str,
                            projections: Iterable[TicketProjection],
                            assigned: Iterable[bool]) -> tuple[int, ...]:
    """Return only assigned-card winner indices; prevents legacy null-player awards."""
    values = list(projections)
    flags = list(assigned)
    if len(values) != len(flags):
        raise TicketProjectionError("assigned flags must align with ticket projections")
    if phase == "LINE":
        return tuple(i for i, (p, is_assigned) in enumerate(zip(values, flags))
                     if is_assigned and p.most_complete_row == 5)
    if phase == "BINGO":
        return tuple(i for i, (p, is_assigned) in enumerate(zip(values, flags))
                     if is_assigned and p.total_hits == 15 and p.closed_rows == 3)
    raise TicketProjectionError("phase must be LINE or BINGO")
