"""Janela inicial de auditoria.

A interface é deliberadamente um shell: não representa o designer VB6 original,
não executa SQL e não contém comandos que alterem dados.
"""

from __future__ import annotations

from PySide6.QtCore import Qt
from .runtime_diagnostics import collect_runtime_diagnostics

from PySide6.QtWidgets import (
    QFrame,
    QLabel,
    QMainWindow,
    QTabWidget,
    QVBoxLayout,
    QWidget,
)


class MainWindow(QMainWindow):
    def __init__(self) -> None:
        super().__init__()
        self.setWindowTitle("Sorteio — Reconstrução e Auditoria")
        self.resize(960, 640)

        tabs = QTabWidget()
        tabs.addTab(self._overview_tab(), "Visão geral")
        tabs.addTab(self._evidence_tab(), "Evidências")
        tabs.addTab(self._validation_tab(), "Validação")
        self.setCentralWidget(tabs)
        self.statusBar().showMessage(
            "Modo de auditoria — nenhuma conexão com banco de dados"
        )

    @staticmethod
    def _page(title: str, description: str) -> tuple[QWidget, QVBoxLayout]:
        page = QWidget()
        layout = QVBoxLayout(page)
        heading = QLabel(title)
        heading.setObjectName("pageHeading")
        heading.setAlignment(Qt.AlignmentFlag.AlignLeft)
        heading.setWordWrap(True)
        layout.addWidget(heading)

        body = QLabel(description)
        body.setWordWrap(True)
        body.setTextInteractionFlags(
            Qt.TextInteractionFlag.TextSelectableByMouse
        )
        layout.addWidget(body)
        layout.addStretch(1)
        return page, layout

    def _overview_tab(self) -> QWidget:
        page, layout = self._page(
            "Sorteio — shell Qt",
            "Interface gráfica independente para acompanhar a reconstrução "
            "estática e os resultados de auditoria. Este shell não reproduz "
            "o formulário VB6 original: o designer e os controles originais "
            "não estão disponíveis no repositório.",
        )
        notice = QLabel(
            "SEGURANÇA: operações de banco desabilitadas nesta interface. "
            "Nenhuma procedure será executada por esta janela."
        )
        notice.setWordWrap(True)
        notice.setFrameShape(QFrame.Shape.StyledPanel)
        notice.setMargin(12)
        layout.addWidget(notice)
        return page

    def _evidence_tab(self) -> QWidget:
        page, layout = self._page(
            "Evidências recuperadas",
            "Os contratos ADO, os mapeamentos de parâmetros e os relatórios "
            "AUD permanecem nos módulos e documentos existentes. Esta tela "
            "não transforma metadados incompletos em regras de negócio.",
        )
        note = QLabel(
            "Pendente: designer VB6 original, FRX, typelib/contratos COM "
            "independentes e confirmação das lacunas documentadas."
        )
        note.setWordWrap(True)
        layout.addWidget(note)

        return page

    def _validation_tab(self) -> QWidget:
        page, layout = self._page(
            "Validação isolada",
            "Os resultados de testes são registrados nos relatórios AUD "
            "com a versão de runtime, commit e escopo efetivamente testado. "
            "A abertura desta janela não executa testes nem acessa SQL.",
        )
        note = QLabel(
            "Python headless: 63 testes aprovados (AUD-628).\n"
            "Python Qt: 11 testes aprovados; PySide6 6.12.1 (AUD-630).\n"
            "C#: build Release e self-test .NET 8 aprovados após AUD-627.\n"
            "VB6: compilação ainda não verificada."
        )
        note.setWordWrap(True)
        layout.addWidget(note)
        runtime = collect_runtime_diagnostics()
        runtime_note = QLabel(
            "Runtime deste processo: "
            f"Python {runtime.python_version} | "
            f"PySide6 {runtime.pyside_version} | "
            f"Qt {runtime.qt_version}"
        )
        runtime_note.setObjectName("runtimeDiagnostics")
        runtime_note.setWordWrap(True)
        runtime_note.setTextInteractionFlags(
            Qt.TextInteractionFlag.TextSelectableByMouse
        )
        layout.addWidget(runtime_note)
        return page
