import pytest

from python_qt.ado_results import status_rodada_to_legacy_long


def test_status_rodada_null_maps_to_legacy_sentinel():
    assert status_rodada_to_legacy_long(None) == -1


@pytest.mark.parametrize("value", [-1, 0, 10, 11, 255])
def test_status_rodada_integer_is_preserved(value):
    assert status_rodada_to_legacy_long(value) == value


@pytest.mark.parametrize("value", [True, False, 10.0, "10"])
def test_status_rodada_rejects_non_sql_integer_shapes(value):
    with pytest.raises(TypeError):
        status_rodada_to_legacy_long(value)
