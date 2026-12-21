"""Compatibilidade temporária: os contratos canônicos estão em ports.py."""
from .ports import AuthorizationPort, ClockPort, RoundRepository

__all__ = ["AuthorizationPort", "ClockPort", "RoundRepository"]
