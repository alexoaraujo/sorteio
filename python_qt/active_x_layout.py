"""Geometria estática recuperada dos formulários ActiveX em twips.

Não converte coordenadas para pixels nem instancia Qt/COM. A camada visual
pode aplicar a escala DPI do dispositivo sem perder a geometria-fonte.
"""
from __future__ import annotations

from dataclasses import dataclass


@dataclass(frozen=True, slots=True)
class RectTwips:
    left: int
    top: int
    width: int
    height: int


@dataclass(frozen=True, slots=True)
class IndexedCell:
    index: int
    rect: RectTwips


PAINEL_CLIENT_SIZE_TWIPS = (3930, 2460)
PAINEL_CELL_SIZE_TWIPS = (375, 255)
PAINEL_COLUMNS = 10
PAINEL_ROWS = 9
PAINEL_ORIGIN_TWIPS = (30, 30)
PAINEL_STEP_TWIPS = (390, 270)

BILHETE_CLIENT_SIZE_TWIPS = (1965, 1155)
BILHETE_HEADER_RECT = RectTwips(0, 0, 1965, 255)
BILHETE_TITLE_RECT = RectTwips(105, 0, 1680, 255)
BILHETE_PANEL_RECT = RectTwips(0, 240, 1965, 915)
BILHETE_CELL_SIZE_TWIPS = (400, 320)
BILHETE_COLUMNS = 5
BILHETE_ROWS = 3
BILHETE_STEP_TWIPS = (390, 300)
BILHETE_LABEL_RECT = RectTwips(0, 0, 405, 255)
BILHETE_AUX_PICTUREBOX_INDEX = 0
BILHETE_AUX_PICTUREBOX_RECT = RectTwips(2835, 1575, 400, 360)


def painel_cells() -> tuple[IndexedCell, ...]:
    """90 Labels em ordem row-major: índices 1..90, 10 colunas × 9 linhas."""
    origin_x, origin_y = PAINEL_ORIGIN_TWIPS
    step_x, step_y = PAINEL_STEP_TWIPS
    width, height = PAINEL_CELL_SIZE_TWIPS
    return tuple(
        IndexedCell(
            index=row * PAINEL_COLUMNS + column + 1,
            rect=RectTwips(
                origin_x + column * step_x,
                origin_y + row * step_y,
                width,
                height,
            ),
        )
        for row in range(PAINEL_ROWS)
        for column in range(PAINEL_COLUMNS)
    )


def bilhete_cells() -> tuple[IndexedCell, ...]:
    """15 PictureBoxes em 3 linhas × 5 colunas, índices 11..15/21..25/31..35."""
    step_x, step_y = BILHETE_STEP_TWIPS
    width, height = BILHETE_CELL_SIZE_TWIPS
    return tuple(
        IndexedCell(
            index=(row + 1) * 10 + column + 1,
            rect=RectTwips(
                column * step_x,
                row * step_y,
                width,
                height,
            ),
        )
        for row in range(BILHETE_ROWS)
        for column in range(BILHETE_COLUMNS)
    )
