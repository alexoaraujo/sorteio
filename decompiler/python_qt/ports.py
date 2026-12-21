"""Contratos de infraestrutura do protótipo; sem implementações concretas."""
from __future__ import annotations

from datetime import datetime
from decimal import Decimal
from typing import Protocol

from .sorteio_domain import DrawCommand, DrawResult


class AuthorizationPort(Protocol):
    def require_authorized(self, franchise_id: int, server_now: datetime) -> None:
        """Falha se a autorização legítima não estiver válida."""
        ...


class ClockPort(Protocol):
    def server_now(self) -> datetime:
        ...


class RoundRepository(Protocol):
    def prepare_round(self, schedule_id: int) -> int: ...
    def execute_draw(self, command: DrawCommand) -> DrawResult: ...
    def pause_round(self, round_id: int) -> None: ...
    def resume_round(self, round_id: int) -> None: ...
    def cancel_round(self, round_id: int) -> None: ...
    def finalize_round(self, round_id: int) -> None: ...


class DrawRepository(RoundRepository, Protocol):
    """Nome legado mantido como alias estrutural durante a migração."""


class ProgramRepository(Protocol):
    def list_schedules(self, start: datetime, end: datetime) -> list[dict]: ...
    def create_schedule(self, values: dict) -> int: ...
    def update_round_configuration(self, values: dict) -> None: ...


class MoneyPolicy(Protocol):
    def calculate_totals(self, ticket_price: Decimal, quantity: int) -> Decimal: ...
