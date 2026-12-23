from random import Random

import pytest

from python_qt.ball_sequence import ConsumidorBolas, embaralhar_90


def test_shuffle_is_permutation_and_reproducible_for_same_python_rng():
    a = embaralhar_90(Random(1234))
    b = embaralhar_90(Random(1234))
    assert a == b
    assert len(a) == 90
    assert set(a) == set(range(1, 91))


def test_consumer_returns_each_ball_once():
    consumer = ConsumidorBolas.nova(Random(8))
    values = [consumer.proxima() for _ in range(90)]
    assert len(set(values)) == 90
    assert consumer.restantes == 0
    with pytest.raises(StopIteration):
        consumer.proxima()


def test_invalid_sequence_rejected():
    with pytest.raises(ValueError):
        ConsumidorBolas(tuple([1] * 90))
