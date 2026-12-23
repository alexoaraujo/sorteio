from python_qt.active_x_layout import (
    BILHETE_AUX_PICTUREBOX_INDEX,
    BILHETE_AUX_PICTUREBOX_RECT,
    BILHETE_CLIENT_SIZE_TWIPS,
    BILHETE_HEADER_RECT,
    BILHETE_LABEL_RECT,
    BILHETE_PANEL_RECT,
    BILHETE_TITLE_RECT,
    PAINEL_CLIENT_SIZE_TWIPS,
    RectTwips,
    bilhete_cells,
    painel_cells,
)


def test_painel_recupera_90_labels_em_grade_row_major():
    cells = painel_cells()
    assert len(cells) == 90
    assert [cell.index for cell in cells] == list(range(1, 91))
    assert cells[0].rect == RectTwips(30, 30, 375, 255)
    assert cells[9].rect == RectTwips(3540, 30, 375, 255)
    assert cells[10].rect == RectTwips(30, 300, 375, 255)
    assert cells[-1].rect == RectTwips(3540, 2190, 375, 255)
    assert PAINEL_CLIENT_SIZE_TWIPS == (3930, 2460)


def test_bilhete_recupera_15_pictureboxes_em_grade_3_por_5():
    cells = bilhete_cells()
    assert len(cells) == 15
    assert [cell.index for cell in cells] == [
        11, 12, 13, 14, 15,
        21, 22, 23, 24, 25,
        31, 32, 33, 34, 35,
    ]
    assert cells[0].rect == RectTwips(0, 0, 400, 320)
    assert cells[4].rect == RectTwips(1560, 0, 400, 320)
    assert cells[5].rect == RectTwips(0, 300, 400, 320)
    assert cells[-1].rect == RectTwips(1560, 600, 400, 320)
    assert BILHETE_CLIENT_SIZE_TWIPS == (1965, 1155)


def test_bilhete_header_panel_and_inner_label_geometry():
    assert BILHETE_HEADER_RECT == RectTwips(0, 0, 1965, 255)
    assert BILHETE_TITLE_RECT == RectTwips(105, 0, 1680, 255)
    assert BILHETE_PANEL_RECT == RectTwips(0, 240, 1965, 915)
    assert BILHETE_LABEL_RECT == RectTwips(0, 0, 405, 255)
    assert BILHETE_AUX_PICTUREBOX_INDEX == 0
    assert BILHETE_AUX_PICTUREBOX_RECT == RectTwips(2835, 1575, 400, 360)
