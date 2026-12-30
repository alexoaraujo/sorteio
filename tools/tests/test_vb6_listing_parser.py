import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from vb6_listing_parser import parse_listing

SAMPLE = """' Listing created by VB Decompiler
Object: frmDemo
Private Sub cmdOK_Click() '401000
  loc_00401010: call Proc_00402000(var_10)
  loc_00401020: Me.Hide
End Sub

Object: basCore
Public Function Calc() '402000
  loc_00402010: var_4 = 1
End Function
"""

class ParserTests(unittest.TestCase):
    def test_objects_procedures_and_addresses(self):
        result = parse_listing(SAMPLE)
        self.assertEqual(result["objects"], ["frmDemo", "basCore"])
        self.assertEqual(result["statistics"]["procedure_count"], 2)
        self.assertEqual(result["procedures"][0]["address"], "401000")
        self.assertEqual(result["procedures"][0]["labels"], ["00401010", "00401020"])
        self.assertIn("Proc_00402000", result["procedures"][0]["calls"])

    def test_embedded_native_address_is_indexed(self):
        result = parse_listing("Object: X\\nPublic Sub Proc_1_2_4A4860\\nEnd Sub\\n")
        proc = result["procedures"][0]
        self.assertEqual(proc["address"], "4A4860")
        self.assertEqual(proc["address_source"], "procedure_name")
        self.assertIn("4A4860", result["address_index"])

    def test_marks_missing_address(self):
        result = parse_listing("Object: X\nPrivate Sub Test()\nEnd Sub\n")
        self.assertEqual(result["statistics"]["procedure_without_address"], 1)

if __name__ == "__main__":
    unittest.main()
