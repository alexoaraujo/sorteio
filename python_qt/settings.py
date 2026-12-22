"""Configuração de preferências da tela de programação.

Os defaults reproduzem os valores observados no Form_Load. O backend
concreto (Registro Windows, arquivo ou outro) deve ser injetado.
"""
from __future__ import annotations
from dataclasses import dataclass
from datetime import date, timedelta
from typing import Protocol


class SettingsBackend(Protocol):
    def get(self, application: str, section: str, key: str, default: str) -> str: ...
    def set(self, application: str, section: str, key: str, value: str) -> None: ...


@dataclass(frozen=True, slots=True)
class ProgramacaoPreferences:
    data_inicio: str
    hora_inicio: str
    data_fim: str
    hora_fim: str
    vl_cartela: str = ""
    vl_serie: str = ""
    vl_linha: str = ""
    vl_bingo: str = ""
    bola_maxima: str = ""
    tipo_rodada: str = ""
    tipo_serie: str = ""
    qt_cart_jogador: str = ""


class ProgramacaoSettings:
    APP, SECTION = "BINGO", "ProgDiaria"
    KEYS = ("Vl_Cartela", "Vl_Serie", "Vl_Linha", "Vl_Bingo", "BolaMaxima", "TipoRodada", "TipoSerie", "Qt_CartJogador")

    def __init__(self, backend: SettingsBackend) -> None:
        self.backend = backend

    def carregar(self, hoje: date) -> ProgramacaoPreferences:
        def get(key: str, default: str) -> str:
            return self.backend.get(self.APP, self.SECTION, key, default)
        data_inicio = get("Dt_Inicio", hoje.isoformat())
        hora_inicio = get("Hr_Inicio", "15:00:00")
        data_fim = get("Dt_Fim", (hoje + timedelta(days=1)).isoformat())
        hora_fim = get("Hr_Fim", "01:00:00")
        cartela = get("Vl_Cartela", "")
        serie = get("Vl_Serie", cartela)
        linha = get("Vl_Linha", serie)
        bingo = get("Vl_Bingo", linha)
        bola = get("BolaMaxima", bingo)
        rodada = get("TipoRodada", "")
        tipo_serie = get("TipoSerie", rodada)
        quantidade = get("Qt_CartJogador", tipo_serie)
        return ProgramacaoPreferences(data_inicio, hora_inicio, data_fim, hora_fim,
            cartela, serie, linha, bingo, bola, rodada, tipo_serie, quantidade)

    def salvar_campos(self, valores: dict[str, str]) -> None:
        for key in self.KEYS:
            if key in valores:
                self.backend.set(self.APP, self.SECTION, key, str(valores[key]))

    def salvar_periodo(self, *, data_inicio: str, hora_inicio: str,
                       data_fim: str, hora_fim: str) -> None:
        """Grava os quatro campos de período no caminho de Visualizar."""
        for key, value in (
            ("Dt_Inicio", data_inicio), ("Hr_Inicio", hora_inicio),
            ("Dt_Fim", data_fim), ("Hr_Fim", hora_fim),
        ):
            self.backend.set(self.APP, self.SECTION, key, str(value))
