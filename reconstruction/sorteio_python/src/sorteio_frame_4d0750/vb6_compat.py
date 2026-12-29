"""Explicit VB6 Variant copyback conversions observed in AUD-366."""


def to_vb6_i2(value: object) -> int:
    """Model __vbaI2Var: convert to signed 16-bit integer, rejecting overflow."""
    converted = int(value)
    if not -32768 <= converted <= 32767:
        raise OverflowError("valor fora do intervalo VB6 Integer (16 bits)")
    return converted


def to_vb6_boolean(value: object) -> bool:
    """Model the observed __vbaBoolVar copyback as nonzero => True."""
    if value is None:
        raise TypeError("valor Boolean VB6 não pode ser None")
    return bool(value)
