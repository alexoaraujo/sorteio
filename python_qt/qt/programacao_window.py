"""Tela PySide6 para configurar e pré-visualizar a programação.

A tela não persiste no SQL. O botão Atualizar está deliberadamente
indisponível até existir um repositório SQL validado e transacional.
"""
from __future__ import annotations

from datetime import datetime
from PySide6.QtCore import QDate, QTime
from PySide6.QtWidgets import (
    QCheckBox, QDateEdit, QDoubleSpinBox, QFormLayout, QHBoxLayout,
    QLabel, QMainWindow, QMessageBox, QPushButton, QSpinBox,
    QTableWidget, QTableWidgetItem, QTimeEdit, QVBoxLayout, QWidget,
)

from python_qt.programacao_service import DadosGeracao, gerar_registros


class ProgramacaoWindow(QMainWindow):
    def __init__(self) -> None:
        super().__init__()
        self.setWindowTitle("Programação Diária das Rodadas")
        self.resize(980, 620)
        root = QWidget(self)
        self.setCentralWidget(root)
        layout = QVBoxLayout(root)
        form = QFormLayout()

        self.data_inicio = QDateEdit(QDate.currentDate())
        self.data_inicio.setCalendarPopup(True)
        self.hora_inicio = QTimeEdit(QTime(15, 0))
        self.data_fim = QDateEdit(QDate.currentDate().addDays(1))
        self.data_fim.setCalendarPopup(True)
        self.hora_fim = QTimeEdit(QTime(1, 0))
        self.intervalo = QSpinBox()
        self.intervalo.setRange(1, 1440)
        self.intervalo.setValue(5)

        self.vl_cartela = self._money()
        self.vl_serie = self._money()
        self.vl_linha = self._money()
        self.vl_bingo = self._money()
        self.bola_maxima = QSpinBox()
        self.bola_maxima.setRange(15, 90)
        self.bola_maxima.setValue(90)
        self.tipo_serie = QSpinBox()
        self.tipo_rodada = QSpinBox()
        self.qt_cartelas = QSpinBox()
        self.qt_cartelas.setRange(0, 2_147_483_647)

        for label, widget in (
            ("Data inicial", self.data_inicio), ("Hora inicial", self.hora_inicio),
            ("Data final", self.data_fim), ("Hora final", self.hora_fim),
            ("Intervalo (minutos)", self.intervalo), ("Valor da cartela", self.vl_cartela),
            ("Valor da série", self.vl_serie), ("Valor da linha", self.vl_linha),
            ("Valor do bingo", self.vl_bingo), ("Quantidade máxima de bolas", self.bola_maxima),
            ("Tipo de série", self.tipo_serie), ("Tipo de rodada", self.tipo_rodada),
            ("Cartelas por jogador", self.qt_cartelas),
        ):
            form.addRow(label, widget)
        layout.addLayout(form)

        self.confirm_zero = QCheckBox("Confirmo gerar programação com valor da cartela zerado")
        layout.addWidget(self.confirm_zero)
        actions = QHBoxLayout()
        self.preview_button = QPushButton("Gerar prévia")
        self.update_button = QPushButton("Atualizar banco (indisponível)")
        self.update_button.setEnabled(False)
        actions.addWidget(self.preview_button)
        actions.addWidget(self.update_button)
        layout.addLayout(actions)

        self.status = QLabel("Prévia local. Nenhuma alteração será gravada no banco.")
        layout.addWidget(self.status)
        self.table = QTableWidget(0, 8)
        self.table.setHorizontalHeaderLabels([
            "Data/hora", "Cartela", "Série", "Linha", "Bingo",
            "Bola máxima", "Tipo série", "Tipo rodada",
        ])
        self.table.setEditTriggers(QTableWidget.EditTrigger.NoEditTriggers)
        self.table.setSelectionBehavior(QTableWidget.SelectionBehavior.SelectRows)
        layout.addWidget(self.table)
        self.preview_button.clicked.connect(self._generate_preview)

    @staticmethod
    def _money() -> QDoubleSpinBox:
        widget = QDoubleSpinBox()
        widget.setRange(0, 1_000_000_000)
        widget.setDecimals(2)
        widget.setPrefix("R$ ")
        return widget

    def _generate_preview(self) -> None:
        start = datetime.combine(self.data_inicio.date().toPython(), self.hora_inicio.time().toPython())
        end = datetime.combine(self.data_fim.date().toPython(), self.hora_fim.time().toPython())
        try:
            data = DadosGeracao(
                inicio=start, fim=end, intervalo_minutos=self.intervalo.value(),
                vl_cartela=self.vl_cartela.value(), vl_serie=self.vl_serie.value(),
                vl_linha=self.vl_linha.value(), vl_bingo=self.vl_bingo.value(),
                qt_bola_maxima=self.bola_maxima.value(), tipo_serie=self.tipo_serie.value(),
                qt_cart_jogador=self.qt_cartelas.value(), tipo_rodada=self.tipo_rodada.value(),
            )
            rows = gerar_registros(data, confirmou_cartela_zero=self.confirm_zero.isChecked())
        except (ValueError, PermissionError) as exc:
            QMessageBox.warning(self, "Programação inválida", str(exc))
            return
        self.table.setRowCount(len(rows))
        for index, row in enumerate(rows):
            values = (
                row.data.strftime("%d/%m/%Y %H:%M:%S"), str(row.vl_cartela),
                str(row.vl_serie), str(row.vl_linha), str(row.vl_bingo),
                str(row.qt_bola_maxima), str(row.tipo_serie), str(row.tipo_rodada),
            )
            for column, value in enumerate(values):
                self.table.setItem(index, column, QTableWidgetItem(value))
        self.status.setText(
            f"{len(rows)} registro(s) na prévia. Persistência SQL desabilitada; nada foi gravado."
        )
