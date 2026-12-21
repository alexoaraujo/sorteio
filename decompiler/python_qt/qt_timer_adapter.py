"""Adaptador opcional de QTimer; callbacks devem despachar trabalho não bloqueante.

Instalação: pip install PySide6
Este módulo não executa SQL nem sorteia bolas. O chamador fornece callbacks
que encaminham eventos para o coordenador/worker.
"""
from __future__ import annotations

from collections.abc import Callable
from PySide6.QtCore import QObject, QTimer, Qt


class QtTimerAdapter(QObject):
    def __init__(
        self,
        clock_tick: Callable[[], None],
        schedule_tick: Callable[[], None],
        draw_tick: Callable[[], None],
        server_clock_tick: Callable[[], None],
        parent: QObject | None = None,
    ) -> None:
        super().__init__(parent)
        self._timers: dict[str, QTimer] = {
            "clock": self._make_timer(1_000, clock_tick),
            "schedule": self._make_timer(1_000, schedule_tick),
            "draw": self._make_timer(4_000, draw_tick),
            "server_clock": self._make_timer(10_000, server_clock_tick),
        }

    def _make_timer(self, interval_ms: int, callback: Callable[[], None]) -> QTimer:
        timer = QTimer(self)
        timer.setTimerType(Qt.TimerType.PreciseTimer)
        timer.setInterval(interval_ms)
        timer.setSingleShot(False)
        timer.timeout.connect(callback)
        return timer

    def start(self, name: str) -> None:
        self._timers[name].start()

    def stop(self, name: str) -> None:
        self._timers[name].stop()

    def stop_all(self) -> None:
        for timer in self._timers.values():
            timer.stop()

    def is_active(self, name: str) -> bool:
        return self._timers[name].isActive()

    def shutdown(self) -> None:
        self.stop_all()
        for timer in self._timers.values():
            timer.timeout.disconnect()
            timer.deleteLater()
        self._timers.clear()
