from datetime import datetime, timedelta
import pytest
from python_qt.programacao import Programacao, avaliar_inconsistencias, diferenca_inconsistente, dentro_do_periodo, proximo_horario, substituir_intervalo, validar_quantidade_bolas, vb6_val

def item(data, **kw):
    d = dict(vl_cartela=1, vl_serie=2, vl_linha=3, vl_bingo=4, qt_bola_maxima=90, tipo_serie=1, qt_cart_jogador=1, tipo_rodada=1)
    d.update(kw)
    return Programacao(data=data, **d)

@pytest.mark.parametrize(("s", "expected"), [(419, True), (420, False), (421, False)])
def test_limite_420(s, expected):
    t = datetime(2026, 12, 21, 10)
    assert diferenca_inconsistente(t, t + timedelta(seconds=s)) is expected

def test_data_ole_zero_pula_e_preserva_flag():
    from python_qt.programacao import DATA_VB6_ZERO
    r = item(DATA_VB6_ZERO + timedelta(minutes=1), fl_inconsistente=True)
    assert avaliar_inconsistencias([item(DATA_VB6_ZERO), r])[1].fl_inconsistente is True


def test_meia_noite_de_data_real_nao_e_sentinela_vb6():
    anterior = datetime(2026, 12, 21, 0, 0, 0)
    atual = anterior + timedelta(minutes=1)
    assert avaliar_inconsistencias([item(anterior), item(atual)])[1].fl_inconsistente is True


def test_datediff_seconds_counts_second_boundaries_not_elapsed_truncation():
    anterior = datetime(2026, 12, 21, 10, 0, 0, 900000)
    atual = datetime(2026, 12, 21, 10, 7, 0, 100000)
    # 419.2 seconds elapsed, but 420 second boundaries were crossed.
    assert diferenca_inconsistente(anterior, atual) is False


def test_datediff_seconds_negative_interval_is_not_absolute():
    anterior = datetime(2026, 12, 21, 10, 7, 0, 100000)
    atual = datetime(2026, 12, 21, 10, 0, 0, 900000)
    assert diferenca_inconsistente(anterior, atual) is True

def test_periodo_inclusivo_e_dateadd():
    t = datetime(2026, 12, 21, 10)
    end = t + timedelta(minutes=10)
    assert dentro_do_periodo(end, end)
    assert proximo_horario(t, 10) == end


@pytest.mark.parametrize(("intervalo", "minutos_esperados"), [(1.4, 1), (1.6, 2), (-1.4, -1), (-1.6, -2)])
def test_dateadd_minutos_arredonda_intervalo_fracionario(intervalo, minutos_esperados):
    base = datetime(2026, 12, 21, 10)
    assert proximo_horario(base, intervalo) == base + timedelta(minutes=minutos_esperados)

@pytest.mark.parametrize("v", [15, "15", 90, "90"])
def test_faixa_inclusiva(v):
    assert validar_quantidade_bolas(v) == int(v)

@pytest.mark.parametrize("v", [14, 91, "abc", "90.1"])
def test_valor_fora_da_faixa_rejeitado_apos_vb6_val(v):
    with pytest.raises(ValueError):
        validar_quantidade_bolas(v)

def test_substituicao_intervalo_inclusivo():
    t = datetime(2026, 12, 21, 10)
    old = [item(t), item(t + timedelta(minutes=5)), item(t + timedelta(minutes=10))]
    new = [item(t + timedelta(minutes=5), vl_cartela=99)]
    got = substituir_intervalo(old, new, t + timedelta(minutes=5), t + timedelta(minutes=10))
    assert [x.vl_cartela for x in got] == [1, 99]

@pytest.mark.parametrize(("raw", "expected"), [("15xyz", 15.0), ("  +15.5abc", 15.5), ("&H10", 16.0), ("&O20", 16.0), ("1,5", 1.0), ("abc", 0.0)])
def test_vb6_val_prefix_semantics(raw, expected):
    assert vb6_val(raw) == expected


def test_ball_limit_accepts_vb6_val_numeric_prefix():
    assert validar_quantidade_bolas("15xyz") == 15.0
    assert validar_quantidade_bolas("90.0resto") == 90.0


def test_advance_sale_flag_is_nullable_projection_not_form_default():
    t = datetime(2026, 12, 21, 10)
    absent = item(t)
    enabled = item(t, fl_habilitar_venda_antecipada=True)
    disabled = item(t, fl_habilitar_venda_antecipada=False)
    assert absent.fl_habilitar_venda_antecipada is None
    assert enabled.fl_habilitar_venda_antecipada is True
    assert disabled.fl_habilitar_venda_antecipada is False
