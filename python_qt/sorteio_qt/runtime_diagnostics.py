"""Diagnóstico local de runtime, sem acesso a rede, SQL ou arquivos externos."""

from __future__ import annotations

from dataclasses import dataclass
import platform

import PySide6
from PySide6.QtCore import qVersion


@dataclass(frozen=True, slots=True)
class RuntimeDiagnostics:
    python_version: str
    pyside_version: str
    qt_version: str


def collect_runtime_diagnostics() -> RuntimeDiagnostics:
    """Retorna as versões efetivamente carregadas no processo atual."""
    return RuntimeDiagnostics(
        python_version=platform.python_version(),
        pyside_version=PySide6.__version__,
        qt_version=qVersion(),
    )
