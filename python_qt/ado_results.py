"""Pure result conversions observed at the legacy ADO boundary.

These helpers do not open connections or execute SQL. They intentionally accept
only the SQL integer shape expected by the recovered query contract; they are
not a general reimplementation of VB6 CLng coercion.
"""

from __future__ import annotations


def status_rodada_to_legacy_long(value: int | None) -> int:
    """Map SQL NULL to the legacy -1 sentinel; preserve an integer status.

    The VB6 wrapper at VA 004A7BA0 checks IsNull before CLng. The SQL NULL
    value and the sentinel are distinct at the data boundary, so callers should
    retain the original optional value until this compatibility conversion.
    """
    if value is None:
        return -1
    if type(value) is not int:
        raise TypeError("StatusRodada must be an int or None from the SQL adapter")
    return value
