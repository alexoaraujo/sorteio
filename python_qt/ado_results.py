"""Pure result conversions observed at the legacy ADO boundary.

These helpers do not open connections or execute SQL. They preserve distinctions
at the adapter boundary; they do not choose application policy for empty rows.
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Mapping, TypeAlias


@dataclass(frozen=True, slots=True)
class EmptyRecordset:
    """The query returned no current row; this is not a SQL NULL field."""


@dataclass(frozen=True, slots=True)
class RecordsetRow:
    """A present row whose individual fields may independently be SQL NULL."""

    values: Mapping[str, object]

    def field(self, name: str) -> object:
        """Return a projected field, preserving None and raising for missing names."""
        return self.values[name]


RecordsetResult: TypeAlias = EmptyRecordset | RecordsetRow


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


@dataclass(frozen=True, slots=True)
class PauseRowValues:
    """Raw projected values read by RodadaEmPausa; NULLs remain untouched."""

    user: object
    paused_at: object


def pause_row_values(result: RecordsetResult) -> PauseRowValues | None:
    """Expose pause fields without inventing NULL/error policy.

    The recovered normal path returns False on EOF and reads UsuPausa before
    converting Dt_Pausa when a row exists. This projection maps an empty result
    to None and preserves raw values (including None). VB6 CStr/CDate conversion
    and ByRef failure semantics remain intentionally unimplemented.
    """
    if isinstance(result, EmptyRecordset):
        return None
    if not isinstance(result, RecordsetRow):
        raise TypeError("result must be EmptyRecordset or RecordsetRow")
    return PauseRowValues(
        user=result.field("UsuPausa"),
        paused_at=result.field("Dt_Pausa"),
    )
