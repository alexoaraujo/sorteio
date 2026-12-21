"""VB6 Format$(..., "MM"/"MMMM") compatibility probe for Windows.

The target EXE uses VB6 Format$ with date masks on numeric Variants and numeric
BSTRs. In VB6, numeric expressions can be interpreted as OLE Automation date
serials when a date/time mask is selected. This adapter uses the current thread
LCID and Windows NLS date formatting. It is a compatibility hypothesis to be
checked against a native VB6 probe, not a replacement for MSVBVM60 itself.
"""
from __future__ import annotations

import ctypes
from ctypes import wintypes
from datetime import date, datetime, timedelta
from typing import Union

OLE_EPOCH = datetime(1899, 12, 30)
DateInput = Union[int, float, str]


class SYSTEMTIME(ctypes.Structure):
    _fields_ = [
        ("wYear", wintypes.WORD),
        ("wMonth", wintypes.WORD),
        ("wDayOfWeek", wintypes.WORD),
        ("wDay", wintypes.WORD),
        ("wHour", wintypes.WORD),
        ("wMinute", wintypes.WORD),
        ("wSecond", wintypes.WORD),
        ("wMilliseconds", wintypes.WORD),
    ]


def ole_serial_to_datetime(value: float) -> datetime:
    """Convert an OLE Automation DATE serial using the positive-date rule."""
    if value < 0:
        raise ValueError("Negative OLE DATE serials require VB6-specific validation")
    return OLE_EPOCH + timedelta(days=value)


def numeric_variant(value: DateInput) -> float:
    """Coerce the numeric values used by this call path.

    The two-character Right$(Year(...),2) result contains decimal digits only.
    Cd_Franquia reaches its Format$ call as a Long. Other localized strings are
    intentionally rejected rather than guessed.
    """
    if isinstance(value, bool):
        raise TypeError("Boolean is not an accepted input for this call path")
    if isinstance(value, (int, float)):
        return float(value)
    text = value.strip()
    if not text or not text.isascii() or not text.isdigit():
        raise ValueError(f"Not a decimal digit string for this call path: {value!r}")
    return float(int(text, 10))


def _windows_locale() -> tuple[int, str]:
    if __import__("os").name != "nt":
        raise OSError("The VB6/NLS adapter requires Windows")
    kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
    kernel32.GetThreadLocale.restype = wintypes.DWORD
    lcid = int(kernel32.GetThreadLocale())
    name = ctypes.create_unicode_buffer(85)
    kernel32.LCIDToLocaleName.argtypes = [
        wintypes.DWORD, wintypes.LPWSTR, ctypes.c_int, wintypes.DWORD
    ]
    kernel32.LCIDToLocaleName.restype = ctypes.c_int
    if not kernel32.LCIDToLocaleName(lcid, name, len(name), 0):
        raise ctypes.WinError(ctypes.get_last_error())
    return lcid, name.value


def format_numeric_date_mask(value: DateInput, mask: str) -> str:
    """Approximate VB6 Format$(numeric Variant, mask) using thread-locale NLS.

    Supports only the exact masks observed in Sorteio.exe: MM and MMMM.
    """
    if mask not in ("MM", "MMMM"):
        raise ValueError("Only the target's MM and MMMM masks are supported")

    serial = numeric_variant(value)
    if serial > 2958465:
        raise ValueError("OLE DATE serial exceeds the supported VB date range")

    if __import__("os").name != "nt":
        raise OSError("Run this function on Windows to use the target thread LCID")

    oleaut32 = ctypes.WinDLL("oleaut32", use_last_error=True)
    system_time = SYSTEMTIME()
    oleaut32.VariantTimeToSystemTime.argtypes = [ctypes.c_double, ctypes.POINTER(SYSTEMTIME)]
    oleaut32.VariantTimeToSystemTime.restype = wintypes.BOOL
    if not oleaut32.VariantTimeToSystemTime(ctypes.c_double(serial), ctypes.byref(system_time)):
        raise ValueError(f"VariantTimeToSystemTime rejected OLE DATE {serial}")

    lcid, _locale_name = _windows_locale()
    kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
    kernel32.GetDateFormatW.argtypes = [
        wintypes.DWORD, wintypes.DWORD, ctypes.POINTER(SYSTEMTIME),
        wintypes.LPCWSTR, wintypes.LPWSTR, ctypes.c_int
    ]
    kernel32.GetDateFormatW.restype = ctypes.c_int
    output = ctypes.create_unicode_buffer(128)
    if not kernel32.GetDateFormatW(lcid, 0, ctypes.byref(system_time),
                                   mask, output, len(output)):
        raise ctypes.WinError(ctypes.get_last_error())
    return output.value


def test_ole_serial_examples() -> None:
    """Check the OLE DATE epoch arithmetic used by the NLS adapter."""
    assert ole_serial_to_datetime(1).date() == date(1899, 12, 31)
    assert ole_serial_to_datetime(2).date() == date(1900, 1, 1)
    assert ole_serial_to_datetime(12).date() == date(1900, 1, 11)
    assert ole_serial_to_datetime(26).date() == date(1900, 1, 25)
    assert ole_serial_to_datetime(107).date() == date(1900, 4, 16)


def vb6_right_year(year: int, count: int = 2) -> str:
    if count < 0:
        raise ValueError("count must be non-negative")
    return str(int(year))[-count:] if count else ""


def probe(server_date: date, cd_franquia: int) -> dict[str, object]:
    """Return candidate components and locale metadata for a Windows run."""
    _lcid, locale_name = _windows_locale()
    year_right = vb6_right_year(server_date.year, 2)
    year_component = format_numeric_date_mask(year_right, "MM")
    month_component = format_numeric_date_mask(server_date.month, "MM")
    franchise_month = format_numeric_date_mask(cd_franquia, "MMMM")
    # Static disassembly establishes this concatenation order. The value is a
    # candidate only until compared with the native BSTR at 004DC188.
    candidate_key = year_component + month_component + "0107" + franchise_month
    return {
        "thread_lcid": f"0x{_lcid:04X}",
        "locale_name": locale_name,
        "right_year": year_right,
        "year_component": year_component,
        "month_component": month_component,
        "franchise_month": franchise_month,
        "candidate_key": candidate_key,
    }


if __name__ == "__main__":
    import argparse
    from pprint import pprint

    parser = argparse.ArgumentParser(description="Probe VB6 Format$ masks using the current Windows thread LCID.")
    parser.add_argument("--server-date", required=True, help="Server date in YYYY-MM-DD format; do not use the workstation date unless it is the server date.")
    parser.add_argument("--cd-franquia", required=True, type=int, help="Authorized Cd_Franquia numeric value.")
    args = parser.parse_args()
    test_ole_serial_examples()
    pprint(probe(date.fromisoformat(args.server_date), args.cd_franquia))
