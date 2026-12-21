"""Portas (interfaces) para infraestrutura; sem implementação de acesso real."""
from __future__ import annotations

from datetime import datetime
from decimal import Decimal
from typing import Protocol

from sorteio_domain import DrawCommand, DrawResult


class AuthorizationPort(Protocol):
    def require_authorized(self, franchise_id: int, server_now: datetime) -> None:
        """Falha se a autorização legítima não estiver válida."""
        ...


class ClockPort(Protocol):
    def server_now(self) -> datetime:
        ...


class DrawRepository(Protocol):
    def execute_draw(self, command: DrawCommand) -> DrawResult:
        """Executa contrato de servidor em transação e devolve parâmetros de saída."""
        ...

    def pause_round(self, round_id: int) -> None: ...
    def resume_round(self, round_id: int) -> None: ...
    def cancel_round(self, round_id: int) -> None: ...
    def finalize_round(self, round_id: int) -> None: ...


class ProgramRepository(Protocol):
    def list_schedules(self, start: datetime, end: datetime) -> list[dict]: ...
    def create_schedule(self, values: dict) -> int: ...
    def update_round_configuration(self, values: dict) -> None: ...


class MoneyPolicy(Protocol):
    def calculate_totals(self, ticket_price: Decimal, quantity: int) -> Decimal: ...
