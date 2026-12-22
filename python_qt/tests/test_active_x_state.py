import pytest

from python_qt.active_x_state import BallPanelState, TicketState


def test_ticket_preserves_all_fifteen_strings_and_raw_mask():
    values = tuple(f"{number:02d}" for number in range(1, 16))
    ticket = TicketState(numbers=values, mask=0x421, title="Cartela 7")
    assert ticket.numbers == values
    assert ticket.mask == 0x421
    assert ticket.title == "Cartela 7"


def test_ticket_does_not_decode_or_normalize_mask():
    assert TicketState(numbers=(), mask=-1).mask == -1


@pytest.mark.parametrize("numbers", [("01",), tuple(str(i) for i in range(14))])
def test_ticket_rejects_wrong_vector_size(numbers):
    with pytest.raises(ValueError):
        TicketState(numbers=numbers)


def test_ticket_requires_immutable_tuple_for_vector():
    with pytest.raises(TypeError):
        TicketState(numbers=["01"] * 15)


def test_ticket_rejects_non_string_positions_and_bool_mask():
    with pytest.raises(TypeError):
        TicketState(numbers=tuple(["01"] * 14 + [1]), mask=0)
    with pytest.raises(TypeError):
        TicketState(mask=True)


def test_panel_has_ninety_fixed_two_digit_labels():
    panel = BallPanelState()
    assert len(panel.labels) == 90
    assert panel.labels[0] == "01"
    assert panel.labels[-1] == "90"


def test_panel_tracks_current_and_previous_ball():
    panel = BallPanelState()
    panel.mark(12)
    assert panel.current_number == 12
    assert panel.previous_number is None
    panel.mark(87)
    assert panel.current_number == 87
    assert panel.previous_number == 12


def test_panel_reset_clears_highlight_state_without_erasing_labels():
    panel = BallPanelState()
    panel.mark(90)
    panel.reset()
    assert panel.current_number is None
    assert panel.previous_number is None
    assert panel.labels[0] == "01"
    assert panel.labels[-1] == "90"


@pytest.mark.parametrize("number", [0, 91, True, 1.5])
def test_panel_rejects_invalid_ball_numbers(number):
    with pytest.raises(ValueError):
        BallPanelState().mark(number)

@pytest.mark.parametrize("mask", [-32769, 32768])
def test_ticket_rejects_mask_outside_vb6_integer_range(mask):
    with pytest.raises(ValueError):
        TicketState(mask=mask)
