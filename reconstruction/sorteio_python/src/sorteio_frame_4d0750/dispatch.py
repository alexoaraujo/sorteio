"""Classificador do DWORD observado em 0x004D1845–0x004D1868.

A função reproduz somente a tabela de destinos dos CMP/JZ/JMP.
Não simula efeitos dos blocos, métodos COM ou helpers IAT.
"""

from enum import Enum, auto


class Branch(Enum):
    TARGET_004D1872 = auto()
    TARGET_004D19D6 = auto()
    TARGET_004D19E7 = auto()
    TARGET_004D19F6 = auto()


def classify_control_value(value: int) -> Branch:
    """Classifica um DWORD sem sinal (intervalo 0..2**32-1).

    Rejeita valores fora do domínio de uint32_t em vez de mascará-los,
    para que erros de chamada não sejam silenciosamente ocultados.
    """
    if isinstance(value, bool) or not isinstance(value, int):
        raise TypeError("value deve ser um int representando DWORD")
    if not 0 <= value <= 0xFFFFFFFF:
        raise ValueError("value deve estar no intervalo uint32_t")

    if value == 3:
        return Branch.TARGET_004D1872
    if value == 4:
        return Branch.TARGET_004D19D6
    if value == 5:
        return Branch.TARGET_004D19E7
    return Branch.TARGET_004D19F6
