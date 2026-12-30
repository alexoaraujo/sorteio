import unittest
from tools.vb6_methodlinks_correlator import correlate


class CorrelatorTests(unittest.TestCase):
    def test_exact_address_only_and_preserves_provenance(self):
        listing = {"procedures": [
            {"object": "Form1", "signature": "Private Sub Form_Load()", "address": "0047A770",
             "address_source": "procedure_name", "line_start": 10},
            {"object": "Form1", "signature": "Private Sub Other()", "address": "0047A800",
             "address_source": "signature_comment", "line_start": 20},
        ]}
        links = [
            {"kind": "native_jmp", "target_va": "0047a770", "form": "Form1",
             "slot_candidate": "00000708", "manifest_name": "Form_Load", "basis": "anchored"},
            {"kind": "native_jmp", "target_va": "0047A999", "form": "Form2",
             "slot_candidate": "0000070C", "manifest_name": "Missing", "basis": "candidate"},
            {"kind": "GetMem2", "target_va": "0047A800", "form": "Form1"},
        ]
        result = correlate(listing, links)
        self.assertEqual(result["statistics"]["exact_match_rows"], 1)
        self.assertEqual(result["statistics"]["unmatched_methodlink_rows"], 1)
        self.assertEqual(result["statistics"]["listing_only_rows"], 1)
        match = result["rows"][0]
        self.assertEqual(match["address_source"], "procedure_name")
        self.assertEqual(match["manifest_name"], "Form_Load")

    def test_empty_inputs(self):
        result = correlate({"procedures": []}, [])
        self.assertEqual(result["statistics"]["listing_unique_addresses"], 0)
        self.assertEqual(result["rows"], [])


if __name__ == "__main__":
    unittest.main()
