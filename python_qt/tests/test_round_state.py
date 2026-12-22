import pytest
from python_qt.round_state import Phase, RoundState, RoundStateMachine


def test_pause_is_pending_until_round_finishes():
    m = RoundStateMachine(RoundState(phase=Phase.ROUND_RUNNING,
        fl_aguardando_inicio=False, fl_rodada_em_andamento=True))
    m.request_pause_after_current_round()
    assert m.state.phase is Phase.PAUSE_PENDING
    assert m.state.fl_rodada_em_andamento
    assert m.state.fl_pausa
    m.finish_current_round()
    assert m.state.phase is Phase.PAUSED
    assert m.state.fl_rodada_em_andamento


def test_resume_distinguishes_active_round_from_new_round():
    m = RoundStateMachine(RoundState(phase=Phase.PAUSED,
        fl_aguardando_inicio=False, fl_rodada_em_andamento=True, fl_pausa=True))
    assert m.resume_round()
    assert m.state.phase is Phase.ROUND_RUNNING
    assert not m.state.fl_pausa


def test_start_new_round_requires_programming_confirmation_and_initializer():
    m = RoundStateMachine()
    assert not m.begin_round(accepted=True, has_programming=False,
                             initialize=lambda: (True, 3, 4))
    assert not m.begin_round(accepted=False, has_programming=True,
                             initialize=lambda: (True, 3, 4))
    assert m.begin_round(accepted=True, has_programming=True,
                         initialize=lambda: (True, 3, 4))
    assert m.state.round_id == 3 and m.state.programming_id == 4
    assert m.state.fl_primeira_rodada


def test_failed_initializer_does_not_mutate_state():
    m = RoundStateMachine()
    assert not m.begin_round(accepted=True, has_programming=True,
                             initialize=lambda: (False, None, None))
    assert m.state.phase is Phase.IDLE
    assert not m.state.fl_rodada_em_andamento


def test_cancel_without_confirmation_is_noop_and_confirmed_resets_flags():
    m = RoundStateMachine(RoundState(phase=Phase.DRAWING,
        fl_aguardando_inicio=False, fl_rodada_em_andamento=True,
        fl_sorteio_em_andamento=True, round_id=10))
    assert not m.interrupt(confirmed=False)
    assert m.state.phase is Phase.DRAWING
    assert m.interrupt(confirmed=True)
    assert m.state.phase is Phase.INTERRUPTED
    assert m.state.fl_aguardando_inicio
    assert not m.state.fl_rodada_em_andamento
    assert not m.state.fl_sorteio_em_andamento


def test_draw_requires_active_round_and_no_pending_pause():
    m = RoundStateMachine(RoundState(phase=Phase.PAUSE_PENDING,
        fl_aguardando_inicio=False, fl_rodada_em_andamento=True, fl_pausa=True))
    with pytest.raises(RuntimeError):
        m.start_drawing()


def test_inconsistent_state_is_rejected():
    with pytest.raises(ValueError):
        RoundStateMachine(RoundState(fl_sorteio_em_andamento=True))
