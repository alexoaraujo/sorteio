"""Contratos de infraestrutura do protótipo; sem implementações concretas."""
from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime
from decimal import Decimal
from typing import Protocol
from uuid import UUID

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


@dataclass(frozen=True)
class CommandContext:
    """Metadados estáveis para retry e concorrência no contrato de persistência v2."""

    operation_id: UUID
    correlation_id: UUID
    expected_version: int | None = None

    def __post_init__(self) -> None:
        if self.expected_version is not None and self.expected_version < 0:
            raise ValueError("expected_version não pode ser negativo")


@dataclass(frozen=True)
class OperationReceipt:
    """Confirmação persistida; replay indica que a operação já havia sido aplicada."""

    operation_id: UUID
    correlation_id: UUID
    round_id: int
    aggregate_version: int
    replayed: bool = False


class VersionedRoundRepository(Protocol):
    """Contrato-alvo v2; não há adaptador SQL Server de produção implementado."""

    def prepare_round(
        self, schedule_id: int, context: CommandContext
    ) -> OperationReceipt: ...

    def execute_draw(
        self, command: DrawCommand, context: CommandContext
    ) -> tuple[DrawResult, OperationReceipt]: ...

    def pause_round(
        self, round_id: int, context: CommandContext
    ) -> OperationReceipt: ...

    def resume_round(
        self, round_id: int, context: CommandContext
    ) -> OperationReceipt: ...

    def cancel_round(
        self, round_id: int, context: CommandContext
    ) -> OperationReceipt: ...

    def finalize_round(
        self, round_id: int, context: CommandContext
    ) -> OperationReceipt: ...


class DrawRepository(RoundRepository, Protocol):
    """Nome legado mantido como alias estrutural durante a migração."""


class ProgramRepository(Protocol):
    def list_schedules(self, start: datetime, end: datetime) -> list[dict]: ...
    def create_schedule(self, values: dict) -> int: ...
    def update_round_configuration(self, values: dict) -> None: ...


class MoneyPolicy(Protocol):
    def calculate_totals(self, ticket_price: Decimal, quantity: int) -> Decimal: ...
