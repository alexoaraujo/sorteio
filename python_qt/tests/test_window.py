import ast
import os
import unittest
from pathlib import Path

os.environ.setdefault("QT_QPA_PLATFORM", "offscreen")

from PySide6.QtWidgets import QApplication, QLabel

from sorteio_qt.runtime_diagnostics import collect_runtime_diagnostics
from sorteio_qt.window import MainWindow


class QtWindowTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.app = QApplication.instance() or QApplication([])

    def test_window_exposes_only_the_three_documented_tabs(self):
        window = MainWindow()
        tabs = window.centralWidget()
        self.assertEqual(tabs.count(), 3)
        self.assertEqual(
            [tabs.tabText(i) for i in range(tabs.count())],
            ["Visão geral", "Evidências", "Validação"],
        )
        self.assertIn("Auditoria", window.windowTitle())
        window.close()

    def test_window_source_does_not_import_database_adapters(self):
        source = Path(__file__).parents[1] / "sorteio_qt" / "window.py"
        tree = ast.parse(source.read_text(encoding="utf-8"))
        imported = set()
        for node in ast.walk(tree):
            if isinstance(node, ast.Import):
                imported.update(alias.name for alias in node.names)
            elif isinstance(node, ast.ImportFrom):
                imported.add(node.module or "")
        self.assertFalse(any(
            "repository" in name or "pyodbc" in name or "sqlclient" in name.lower()
            for name in imported
        ))

    def test_runtime_diagnostics_report_loaded_versions(self):
        diagnostics = collect_runtime_diagnostics()
        self.assertTrue(diagnostics.python_version)
        self.assertTrue(diagnostics.pyside_version)
        self.assertTrue(diagnostics.qt_version)

        window = MainWindow()
        tabs = window.centralWidget()
        runtime_label = tabs.widget(2).findChild(QLabel, "runtimeDiagnostics")
        self.assertIsNotNone(runtime_label)
        self.assertIn(diagnostics.python_version, runtime_label.text())
        self.assertIn(diagnostics.pyside_version, runtime_label.text())
        self.assertIn(diagnostics.qt_version, runtime_label.text())
        window.close()


if __name__ == "__main__":
    unittest.main()
