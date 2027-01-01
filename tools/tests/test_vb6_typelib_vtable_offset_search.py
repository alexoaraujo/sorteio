import csv
import tempfile
import unittest
from pathlib import Path
from tools.vb6_typelib_vtable_offset_search import build

class TypeLibOffsetSearchTests(unittest.TestCase):
    def test_reports_absent_offset_without_claiming_nonexistence(self):
        with tempfile.TemporaryDirectory() as tmp:
            p=Path(tmp)/"members.csv"
            p.write_text("binary_name,typeinfo,member,vtable_offset\nX.dll,IFoo,Run,0x10\n",encoding="utf-8")
            report=build([p],"0x2B8")
            self.assertEqual(report["matching_row_count"],0)
            self.assertEqual(report["conclusion"],"NO_MATCH_IN_SCANNED_TYPELIB_CORPUS")
            self.assertIn("does not prove",report["limitations"][0])

    def test_finds_matching_vtable_offset(self):
        with tempfile.TemporaryDirectory() as tmp:
            p=Path(tmp)/"members.csv"
            p.write_text("binary_name,typeinfo,member,vtable_offset\nX.dll,IFoo,Print,0x2B8\n",encoding="utf-8")
            report=build([p],"2B8")
            self.assertEqual(report["matching_row_count"],1)
            self.assertEqual(report["matches"][0]["member"],"Print")

if __name__=="__main__":unittest.main()
