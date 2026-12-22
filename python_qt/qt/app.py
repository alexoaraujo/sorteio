"""Inicializador opcional da interface PySide6."""
from __future__ import annotations
import sys
from PySide6.QtWidgets import QApplication
from .programacao_window import ProgramacaoWindow


def main() -> int:
    app = QApplication(sys.argv)
    window = ProgramacaoWindow()
    window.show()
    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())
