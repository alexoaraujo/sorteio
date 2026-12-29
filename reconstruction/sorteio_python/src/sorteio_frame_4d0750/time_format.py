"""Compatibility implementation of dbBingo dbo.f_DifMinSeg (AUD-384).

Pure calculation only. The SQL stored procedure remains the persistence boundary.
"""
from __future__ import annotations

from datetime import datetime


def from_datediff_seconds(seconds: int) -> str:
    """Mirror SQL integer arithmetic and assignment to CHAR(5)."""
    if isinstance(seconds, bool) or not isinstance(seconds, int):
        raise TypeError("seconds deve ser int")
    if not -(2**31) <= seconds <= 2**31 - 1:
        raise OverflowError("DATEDIFF(second) excedeu o intervalo int do SQL Server")
    if seconds == -(2**31):
        raise OverflowError("ABS(int.MinValue) excede o intervalo int do SQL Server")

    # SQL Server integer division truncates toward zero (Python // does not).
    quotient = abs(seconds) // 60 * (1 if seconds >= 0 else -1)
    minutes = abs(quotient)
    remainder = abs(seconds - (60 * minutes))
    text = f"{'0' if minutes < 10 else ''}{minutes}:{'0' if remainder < 10 else ''}{remainder}"
    return text[:5].ljust(5)


def difference(start: datetime | None, end: datetime | None) -> str | None:
    """Model DATEDIFF(second, start, end) using second-boundary counting.

    Python datetime has microsecond precision; SQL datetime values are already
    rounded by the caller/source representation. Null inputs propagate as SQL NULL.
    """
    if start is None or end is None:
        return None
    if not isinstance(start, datetime) or not isinstance(end, datetime):
        raise TypeError("start e end devem ser datetime ou None")
    # DATEDIFF(second) counts crossed second boundaries, not elapsed whole seconds.
    def second_boundary(value: datetime) -> int:
        return (
            value.toordinal() * 86400
            + value.hour * 3600
            + value.minute * 60
            + value.second
        )

    start_second = second_boundary(start)
    end_second = second_boundary(end)
    return from_datediff_seconds(end_second - start_second)
