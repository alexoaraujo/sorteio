from datetime import date
from python_qt.settings import ProgramacaoSettings


class FakeSettings:
    def __init__(self, values=None):
        self.values = values or {}
        self.writes = []
    def get(self, app, section, key, default):
        return self.values.get((app, section, key), default)
    def set(self, app, section, key, value):
        self.writes.append((app, section, key, value))


def test_form_load_defaults_and_fallback_chain():
    s = ProgramacaoSettings(FakeSettings())
    p = s.carregar(date(2026, 12, 21))
    assert (p.hora_inicio, p.hora_fim) == ("15:00:00", "01:00:00")
    assert p.data_fim == "2026-12-22"
    assert p.vl_serie == p.vl_cartela
    assert p.vl_linha == p.vl_serie
    assert p.vl_bingo == p.vl_linha
    assert p.bola_maxima == p.vl_bingo
    assert p.tipo_serie == p.tipo_rodada
    assert p.qt_cart_jogador == p.tipo_serie


def test_unload_saves_only_eight_observed_fields():
    fake = FakeSettings()
    ProgramacaoSettings(fake).salvar_campos({"Vl_Cartela":"2.50","Qt_CartJogador":"3","not_a_key":"x"})
    assert [x[2] for x in fake.writes] == ["Vl_Cartela", "Qt_CartJogador"]


def test_visualizar_saves_period_values():
    fake = FakeSettings()
    ProgramacaoSettings(fake).salvar_periodo(
        data_inicio="2026-12-21", hora_inicio="15:00:00",
        data_fim="2026-12-22", hora_fim="01:00:00")
    assert [x[2] for x in fake.writes] == ["Dt_Inicio", "Hr_Inicio", "Dt_Fim", "Hr_Fim"]
