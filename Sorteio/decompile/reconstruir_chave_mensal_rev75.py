"""Static reconstruction of Sorteio.exe's monthly BSTR assembly.

This module models only the operations whose order was established by native
code analysis. VB6 Format/Variant coercion is deliberately injected: Python's
locale and date formatting are not assumed to be byte-for-byte equivalent to
MSVBVM60.DLL.
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Any

FormatVB6 = Callable[[Any, str], str]
RightVB6 = Callable[[Any, int], str]


@dataclass(frozen=True)
class MonthlyKeyInputs:
    server_date: Any
    cd_franquia: Any


def assemble_monthly_bstr(
    inputs: MonthlyKeyInputs,
    *,
    vb6_format: FormatVB6,
    vb6_right: RightVB6,
) -> str:
    """Assemble the exact concatenation order observed in Sorteio.exe.

    Equivalent structural expression:
      Format(Right$(Year(server_date), 2), "MM")
      & (Format(Month(server_date), "MM")
         & ("0107" & Format(cd_franquia, "MMMM")))

    The callbacks must implement the target VB6 runtime's coercion and locale.
    """
    year_text = vb6_right(inputs.server_date.year, 2)
    year_component = vb6_format(year_text, "MM")
    month_component = vb6_format(inputs.server_date.month, "MM")
    franchise_month = vb6_format(inputs.cd_franquia, "MMMM")

    third_component = "0107" + franchise_month
    first_varcat = month_component + third_component
    second_varcat = year_component + first_varcat
    return second_varcat


def test_concat_order_with_runtime_stubs() -> None:
    """Test only the proven dataflow/order, not VB6's locale formatting."""
    from datetime import date

    calls: list[tuple[Any, str]] = []

    def fmt(value: Any, mask: str) -> str:
        calls.append((value, mask))
        return {
            ("26", "MM"): "Y26",
            (12, "MM"): "M12",
            (107, "MMMM"): "FRANCHISE_MONTH",
        }[(value, mask)]

    def right(value: Any, count: int) -> str:
        assert value == 2026
        assert count == 2
        return "26"

    result = assemble_monthly_bstr(
        MonthlyKeyInputs(server_date=date(2026, 12, 21), cd_franquia=107),
        vb6_format=fmt,
        vb6_right=right,
    )
    assert result == "Y26M120107FRANCHISE_MONTH"
    assert calls == [("26", "MM"), (12, "MM"), (107, "MMMM")]


if __name__ == "__main__":
    test_concat_order_with_runtime_stubs()
    print("OK: proven concatenation order; VB6 Format remains runtime-dependent")
