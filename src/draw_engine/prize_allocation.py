"""Exact four-decimal prize division matching observed SQL Server money behavior."""
from __future__ import annotations
from decimal import Decimal, InvalidOperation, ROUND_DOWN

QUANTUM = Decimal("0.0001")

class PrizeAllocationError(ValueError):
    pass

def legacy_money_share(total: Decimal | str | int, winner_count: int) -> Decimal:
    """Return SQL money-style per-winner share, truncated toward zero to 4 dp."""
    if type(winner_count) is not int or winner_count <= 0:
        raise PrizeAllocationError("winner_count must be a positive integer")
    try:
        amount = total if isinstance(total, Decimal) else Decimal(str(total))
    except (InvalidOperation, ValueError):
        raise PrizeAllocationError("total must be a finite decimal amount")
    if not amount.is_finite():
        raise PrizeAllocationError("total must be finite")
    try:
        return (amount / Decimal(winner_count)).quantize(QUANTUM, rounding=ROUND_DOWN)
    except InvalidOperation as exc:
        raise PrizeAllocationError("amount is outside supported decimal range") from exc

def legacy_money_split(total: Decimal | str | int, winner_count: int) -> tuple[Decimal, Decimal]:
    """Return (share per winner, unallocated remainder) without redistributing it."""
    amount = total if isinstance(total, Decimal) else Decimal(str(total))
    share = legacy_money_share(amount, winner_count)
    remainder = amount - share * winner_count
    return share, remainder
