import random
import pytest
from python_qt.ball_sequence import BallSequence

def test_is_permutation():
    s = BallSequence(random.Random(1234)); s.reset()
    assert sorted(s.snapshot()) == list(range(1, 91))
    assert len(set(s.snapshot())) == 90

def test_draw_once_each_and_exhaustion():
    s = BallSequence(random.Random(7)); s.reset()
    values = [s.draw() for _ in range(90)]
    assert len(set(values)) == 90
    assert s.drawn_count == 90 and s.remaining_count == 0
    with pytest.raises(StopIteration):
        s.draw()

def test_requires_reset():
    with pytest.raises(RuntimeError):
        BallSequence().draw()
