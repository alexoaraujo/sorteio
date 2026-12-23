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
    assert panel.marked_numbers == {12, 87}
    assert panel.style_for(12) == "marked"
    assert panel.style_for(87) == "current"
    assert panel.style_for(13) == "unmarked"


def test_panel_reset_clears_highlight_state_without_erasing_labels():
    panel = BallPanelState()
    panel.mark(90)
    panel.mark(89)
    panel.reset()
    assert panel.current_number is None
    assert panel.previous_number is None
    assert panel.marked_numbers == set()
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



def test_ticket_mask_bits_follow_the_fifteen_label_order():
    mask = (1 << 0) | (1 << 4) | (1 << 5) | (1 << 14)
    ticket = TicketState(mask=mask)
    expected = tuple(i in {0, 4, 5, 14} for i in range(15))
    assert ticket.selected_positions == expected


def test_ticket_group_is_armed_at_four_marked_positions():
    ticket = TicketState(mask=(1 << 0) | (1 << 1) | (1 << 2) | (1 << 3))
    assert ticket.armed_groups == (True, False, False)
    assert ticket.armed_positions == (False, False, False, False, True) + (False,) * 10


def test_ticket_group_with_three_marked_positions_is_not_armed():
    ticket = TicketState(mask=(1 << 0) | (1 << 1) | (1 << 2))
    assert ticket.armed_groups == (False, False, False)
    assert not any(ticket.armed_positions)


def test_ticket_all_fifteen_bits_arm_all_groups_without_remaining_cells():
    ticket = TicketState(mask=0x7FFF)
    assert ticket.armed_groups == (True, True, True)
    assert not any(ticket.armed_positions)


def test_negative_integer_mask_uses_vb6_signed_bit_pattern():
    ticket = TicketState(mask=-1)
    assert all(ticket.selected_positions)
    assert ticket.armed_groups == (True, True, True)
    assert not any(ticket.armed_positions)



def test_panel_unmark_restores_one_cell_without_changing_last_ball_pointer():
    panel = BallPanelState()
    panel.mark(12)
    panel.mark(87)
    panel.unmark(87)
    assert panel.current_number == 87
    assert panel.previous_number == 12
    assert panel.style_for(87) == "unmarked"
    assert panel.style_for(12) == "marked"


def test_panel_unmark_rejects_invalid_ball_numbers():
    with pytest.raises(ValueError):
        BallPanelState().unmark(0)
