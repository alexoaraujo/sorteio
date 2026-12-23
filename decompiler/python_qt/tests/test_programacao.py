from datetime import datetime, timedelta
from decimal import Decimal

import pytest

from python_qt.programacao import (
    Programacao, dentro_do_periodo, gerar_grade, marcar_inconsistencia,
    proximo_horario, substituir_intervalo,
)


def valores():
    return dict(
        vl_cartela=Decimal("1.00"), vl_serie=Decimal("2.00"),
        vl_linha=Decimal("3.00"), vl_bingo=Decimal("4.00"),
        qt_bola_maxima=90, tipo_serie=1, qt_cart_jogador=10, tipo_rodada=1,
    )


def test_intervalo_inclusivo_e_dateadd_minutos():
    inicio = datetime(2026, 12, 21, 10, 0)
    fim = datetime(2026, 12, 21, 10, 10)
    assert dentro_do_periodo(fim, fim)
    assert proximo_horario(inicio, 5) == datetime(2026, 12, 21, 10, 5)
    assert [r.data for r in gerar_grade(inicio, fim, 5, valores())] == [
        inicio, datetime(2026, 12, 21, 10, 5), fim
    ]


@pytest.mark.parametrize("seconds, inconsistent", [(419, True), (420, False), (421, False)])
def test_limite_inconsistencia(seconds, inconsistent):
    t0 = datetime(2026, 12, 21, 10, 0, 1)
    rows = gerar_grade(t0, t0, 1, valores()) + gerar_grade(
        t0 + timedelta(seconds=seconds), t0 + timedelta(seconds=seconds), 1, valores()
    )
    result = marcar_inconsistencia(rows)
    assert result[1].comparacao_realizada
    assert result[1].fl_inconsistente is inconsistent


def test_primeiro_registro_nao_compara():
    row = Programacao(datetime(2026, 12, 21, 10), **valores())
    result = marcar_inconsistencia([row])[0]
    assert not result.comparacao_realizada
    assert result.diferenca_segundos is None


def test_substituicao_exige_intervalo_consistente():
    class Repo:
        def __init__(self): self.calls = []
        def delete_interval(self, start, end): self.calls.append(("delete", start, end))
        def insert_many(self, rows): self.calls.append(("insert", list(rows)))
    start = datetime(2026, 12, 21, 10)
    rows = gerar_grade(start, start, 1, valores())
    repo = Repo()
    substituir_intervalo(repo, start, start, rows)
    assert [c[0] for c in repo.calls] == ["delete", "insert"]


def test_meia_noite_anterior_preserva_flag_sem_comparar():
    midnight = datetime(2026, 12, 21, 0, 0)
    next_row = Programacao(midnight + timedelta(minutes=1), **valores())
    result = marcar_inconsistencia([Programacao(midnight, **valores()), next_row])
    assert not result[1].comparacao_realizada
    assert result[1].fl_inconsistente is None
