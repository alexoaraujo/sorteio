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


@dataclass(frozen=True, slots=True)
class CurrentRoundRowValues:
    """Raw fields projected by rsInfoRodadaAtual; no defaults or coercions."""

    round_id: object
    round_code: object
    started_at: object
    round_type: object
    status: object
    line_value: object
    bingo_value: object
    start_delay: object
    sale_end_delay: object


def current_round_row_values(
    result: RecordsetResult,
) -> CurrentRoundRowValues | None:
    """Project rsInfoRodadaAtual while preserving EOF, NULL and raw types.

    The recovered TOP 1 query may return no row. This helper deliberately does
    not interpret "current" as active, invent an ID, or coerce Date/Currency/
    status values. Consumer policy remains outside this data projection.
    """
    if isinstance(result, EmptyRecordset):
        return None
    if not isinstance(result, RecordsetRow):
        raise TypeError("result must be EmptyRecordset or RecordsetRow")
    return CurrentRoundRowValues(
        round_id=result.field("ID_Rodada"),
        round_code=result.field("Cd_Rodada"),
        started_at=result.field("Dt_IniRodada"),
        round_type=result.field("TipoRodada"),
        status=result.field("StatusRodada"),
        line_value=result.field("Vl_Linha"),
        bingo_value=result.field("Vl_Bingo"),
        start_delay=result.field("Tempo_Ini_Rodada"),
        sale_end_delay=result.field("Tempo_Fim_Venda"),
    )
