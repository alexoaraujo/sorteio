import pytest

from python_qt.ado_results import (
    EmptyRecordset,
    RecordsetRow,
    status_rodada_to_legacy_long,
)


def test_empty_recordset_is_distinct_from_a_row_with_null_fields():
    empty = EmptyRecordset()
    row = RecordsetRow({"ID_Rodada": 17, "StatusRodada": None})

    assert isinstance(empty, EmptyRecordset)
    assert row.field("StatusRodada") is None
    assert row.field("ID_Rodada") == 17


def test_missing_projected_field_is_not_silently_treated_as_sql_null():
    row = RecordsetRow({"ID_Rodada": 17})

    with pytest.raises(KeyError):
        row.field("StatusRodada")


def test_status_rodada_null_maps_to_legacy_sentinel():
    assert status_rodada_to_legacy_long(None) == -1


@pytest.mark.parametrize("value", [-1, 0, 10, 11, 255])
def test_status_rodada_integer_is_preserved(value):
    assert status_rodada_to_legacy_long(value) == value


@pytest.mark.parametrize("value", [True, False, 10.0, "10"])
def test_status_rodada_rejects_non_sql_integer_shapes(value):
    with pytest.raises(TypeError):
        status_rodada_to_legacy_long(value)


def test_pause_empty_recordset_has_no_row_and_does_not_invent_values():
    from python_qt.ado_results import pause_row_values

    assert pause_row_values(EmptyRecordset()) is None


def test_pause_row_preserves_nullable_raw_fields_without_conversion():
    from python_qt.ado_results import PauseRowValues, pause_row_values

    assert pause_row_values(
        RecordsetRow({"UsuPausa": None, "Dt_Pausa": None})
    ) == PauseRowValues(user=None, paused_at=None)
    assert pause_row_values(
        RecordsetRow({"UsuPausa": "operador", "Dt_Pausa": "2026-12-22"})
    ) == PauseRowValues(user="operador", paused_at="2026-12-22")


def test_pause_projection_does_not_treat_missing_fields_as_null():
    from python_qt.ado_results import pause_row_values

    with pytest.raises(KeyError):
        pause_row_values(RecordsetRow({"UsuPausa": "operador"}))



def test_current_round_empty_recordset_does_not_invent_round_zero():
    from python_qt.ado_results import current_round_row_values

    assert current_round_row_values(EmptyRecordset()) is None


def test_current_round_projection_preserves_raw_nullable_fields():
    from python_qt.ado_results import CurrentRoundRowValues, current_round_row_values

    values = {
        "ID_Rodada": 42,
        "Cd_Rodada": "A-42",
        "Dt_IniRodada": None,
        "TipoRodada": 3,
        "StatusRodada": None,
        "Vl_Linha": "1.25",
        "Vl_Bingo": None,
        "Tempo_Ini_Rodada": 10,
        "Tempo_Fim_Venda": 5,
    }
    assert current_round_row_values(RecordsetRow(values)) == CurrentRoundRowValues(
        round_id=42,
        round_code="A-42",
        started_at=None,
        round_type=3,
        status=None,
        line_value="1.25",
        bingo_value=None,
        start_delay=10,
        sale_end_delay=5,
    )


def test_current_round_projection_requires_all_selected_columns():
    from python_qt.ado_results import current_round_row_values

    with pytest.raises(KeyError):
        current_round_row_values(RecordsetRow({"ID_Rodada": 42}))
