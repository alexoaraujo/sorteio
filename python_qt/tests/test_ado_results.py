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
