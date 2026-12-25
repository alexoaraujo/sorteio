"""Legacy Gerencial 2.04 Top Bola award calculation, recovered statically.

This module is a pure compatibility model. It performs no database I/O.
"""
from __future__ import annotations

from dataclasses import dataclass
from decimal import Decimal, InvalidOperation, ROUND_HALF_UP
from math import isfinite
from typing import Iterable

CURRENCY_QUANTUM = Decimal("0.0001")


class TopBolaAllocationError(ValueError):
    """Invalid input for the recovered legacy Top Bola allocation."""


@dataclass(frozen=True, slots=True)
class TopBolaCandidate:
    round_id: int
    player_id: int
    card_id: int

    def __post_init__(self) -> None:
        for name, value in (
            ("round_id", self.round_id),
            ("player_id", self.player_id),
            ("card_id", self.card_id),
        ):
            if type(value) is not int or value <= 0:
                raise TopBolaAllocationError(f"{name} must be a positive integer")


@dataclass(frozen=True, slots=True)
class TopBolaAward:
    round_id: int
    player_id: int
    card_id: int
    amount: Decimal


@dataclass(frozen=True, slots=True)
class TopBolaPlan:
    candidate_count: int
    share_per_candidate: Decimal
    awards: tuple[TopBolaAward, ...]
    skipped_candidates: tuple[TopBolaCandidate, ...]

    @property
    def amount_awarded_in_this_run(self) -> Decimal:
        return self.share_per_candidate * len(self.awards)


def legacy_top_bola_share(
    total: Decimal | str | int | float,
    candidate_count: int,
) -> Decimal:
    """Model VB6 Variant division followed by __vbaCyVar/CCur conversion.

    The divisor is the complete candidate recordset RecordCount, not the
    number of distinct or newly inserted (round, player) keys. The Double
    conversion is retained before Currency quantization to reproduce the
    observed VB6 floating-point-to-Currency behavior.
    """
    if type(candidate_count) is not int or candidate_count <= 0:
        raise TopBolaAllocationError("candidate_count must be a positive integer")
    try:
        amount = total if isinstance(total, Decimal) else Decimal(str(total))
    except (InvalidOperation, ValueError, TypeError):
        raise TopBolaAllocationError("total must be a finite decimal amount")
    if not amount.is_finite():
        raise TopBolaAllocationError("total must be finite")
    try:
        quotient = float(amount) / candidate_count
        if not isfinite(quotient):
            raise TopBolaAllocationError("share is outside VB6 Currency range")
        return Decimal.from_float(quotient).quantize(
            CURRENCY_QUANTUM, rounding=ROUND_HALF_UP
        )
    except (OverflowError, InvalidOperation) as exc:
        raise TopBolaAllocationError("share is outside VB6 Currency range") from exc


def plan_legacy_top_bola_awards(
    total: Decimal | str | int | float,
    candidates: Iterable[TopBolaCandidate],
    existing_awards: Iterable[tuple[int, int]] = (),
) -> TopBolaPlan:
    """Plan legacy Top Bola awards in source order.

    The divisor counts every candidate row, including rows whose
    (round_id, player_id) key is already awarded and duplicate card rows.
    The legacy guard is keyed by round and player, not by card. It skips
    an existing key and also suppresses later duplicate rows in this batch.
    """
    rows = tuple(candidates)
    share = legacy_top_bola_share(total, len(rows))

    seen: set[tuple[int, int]] = set()
    for key in existing_awards:
        if (
            not isinstance(key, tuple)
            or len(key) != 2
            or any(type(value) is not int or value <= 0 for value in key)
        ):
            raise TopBolaAllocationError(
                "existing_awards must contain (round_id, player_id) positive integer pairs"
            )
        seen.add(key)

    awards: list[TopBolaAward] = []
    skipped: list[TopBolaCandidate] = []
    for candidate in rows:
        if not isinstance(candidate, TopBolaCandidate):
            raise TopBolaAllocationError(
                "candidates must contain TopBolaCandidate values"
            )
        key = (candidate.round_id, candidate.player_id)
        if key in seen:
            skipped.append(candidate)
            continue
        seen.add(key)
        awards.append(
            TopBolaAward(
                round_id=candidate.round_id,
                player_id=candidate.player_id,
                card_id=candidate.card_id,
                amount=share,
            )
        )

    return TopBolaPlan(
        candidate_count=len(rows),
        share_per_candidate=share,
        awards=tuple(awards),
        skipped_candidates=tuple(skipped),
    )
