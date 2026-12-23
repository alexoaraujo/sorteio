from datetime import datetime, timedelta
import pytest
from python_qt.programacao import Programacao
from python_qt.programacao_service import DadosGeracao, ProgramacaoService, gerar_registros
from python_qt.repositories import InMemoryProgramacaoRepository


def dados(**kw):
    base = dict(inicio=datetime(2026, 12, 21, 10), fim=datetime(2026, 12, 21, 10, 10),
        intervalo_minutos=5, vl_cartela=1, vl_serie=2, vl_linha=3, vl_bingo=4,
        qt_bola_maxima=90, tipo_serie=1, qt_cart_jogador=2, tipo_rodada=1)
    base.update(kw)
    return DadosGeracao(**base)


def row(t, value=1):
    return Programacao(t, value, 2, 3, 4, 90, 1, 2, 1)


def test_generation_includes_final_time():
    rows = gerar_registros(dados())
    assert [r.data.minute for r in rows] == [0, 5, 10]
    assert all(r.fl_habilitar_pre_venda and r.situacao == 0 for r in rows)
    # A rotina de geração recuperada não prova o valor desta coluna adicional
    # projetada pelo monitoramento SQL; não fabricar True/False.
    assert all(r.fl_habilitar_venda_antecipada is None for r in rows)


def test_generation_requires_confirmation_for_zero_card_value():
    with pytest.raises(PermissionError):
        gerar_registros(dados(vl_cartela=0))
    assert len(gerar_registros(dados(vl_cartela=0), confirmou_cartela_zero=True)) == 3


def test_generation_rejects_nonpositive_interval_and_reversed_range():
    with pytest.raises(ValueError):
        gerar_registros(dados(intervalo_minutos=0))
    with pytest.raises(ValueError):
        gerar_registros(dados(fim=datetime(2026, 12, 21, 9)))


def test_update_declined_does_not_touch_repository():
    t = datetime(2026, 12, 21, 10)
    repo = InMemoryProgramacaoRepository([row(t)])
    result = ProgramacaoService(repo).atualizar_intervalo([row(t)], t, t, confirmado=False)
    assert result is None
    assert repo.operations == []


def test_update_deletes_then_inserts_only_inclusive_interval():
    t = datetime(2026, 12, 21, 10)
    old = [row(t), row(t + timedelta(minutes=5)), row(t + timedelta(minutes=10))]
    repo = InMemoryProgramacaoRepository(old)
    incoming = [row(t + timedelta(minutes=5), 99), row(t + timedelta(minutes=15), 88)]
    result = ProgramacaoService(repo).atualizar_intervalo(incoming, t + timedelta(minutes=5),
        t + timedelta(minutes=10), confirmado=True)
    assert result.inserted_count == 1
    assert [r.vl_cartela for r in repo.registros] == [1, 99]
    assert repo.operations[0][0] == "delete"
    assert repo.operations[1] == ("insert", t + timedelta(minutes=5))


def test_insert_failure_propagates_without_claiming_rollback():
    class FailingRepository(InMemoryProgramacaoRepository):
        def __init__(self, registros=()):
            super().__init__(registros)
            self.insert_attempts = 0

        def insert(self, registro):
            self.insert_attempts += 1
            if self.insert_attempts == 2:
                raise RuntimeError("synthetic insert failure")
            super().insert(registro)

    t = datetime(2026, 12, 21, 10)
    repo = FailingRepository([row(t), row(t + timedelta(minutes=5))])
    incoming = [row(t, 77), row(t + timedelta(minutes=5), 88)]
    with pytest.raises(RuntimeError, match="synthetic insert failure"):
        ProgramacaoService(repo).atualizar_intervalo(
            incoming, t, t + timedelta(minutes=5), confirmado=True
        )

    # The in-memory fake confirms the current contract: DELETE happened first,
    # the exception propagated, and no rollback is provided by this service.
    # This is not evidence about SQL Server transaction behavior.
    assert repo.operations[0] == ("delete", t, t + timedelta(minutes=5))
    assert repo.operations[1] == ("insert", t)
    assert [r.vl_cartela for r in repo.registros] == [77]



def test_delete_failure_propagates_and_prevents_inserts():
    class FailingDeleteRepository(InMemoryProgramacaoRepository):
        def delete_interval(self, inicio, fim):
            self.operations.append(("delete_attempt", inicio, fim))
            raise RuntimeError("synthetic delete failure")

    t = datetime(2026, 12, 21, 10)
    repo = FailingDeleteRepository([row(t)])
    with pytest.raises(RuntimeError, match="synthetic delete failure"):
        ProgramacaoService(repo).atualizar_intervalo(
            [row(t, 77)], t, t, confirmado=True
        )

    assert repo.operations == [("delete_attempt", t, t)]
    assert [r.vl_cartela for r in repo.registros] == [1]
