from __future__ import annotations

import base64
import unittest
from pathlib import Path

from tools.vb6_gtmask32_sltg_members import parse


ROOT = Path(__file__).resolve().parents[2]
FIXTURE = ROOT / "decompiler" / "15_SORTEIO_EXE" / "03_CONTRATOS" / "GTMask32-SLTG-RESOURCE-20270101.b64"


class GTMask32SltgMemberInventoryTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        encoded = FIXTURE.read_text(encoding="ascii").strip()
        cls.payload = base64.b64decode(encoded, validate=True)
        cls.report = parse(cls.payload)
        cls.dispatch, cls.events = cls.report["interfaces"]

    def test_expected_member_counts(self):
        self.assertEqual(len(self.dispatch["functions"]), 14)
        self.assertEqual(len(self.events["functions"]), 23)
        self.assertEqual(len(self.dispatch["properties"]), 83)

    def test_dispatch_methods_and_dispids(self):
        methods = {item["name"]: item for item in self.dispatch["functions"]}
        self.assertEqual(methods["AutoCorrectAdd"]["dispid"], 77)
        self.assertEqual(methods["AutoCorrectUpdate"]["dispid"], 80)
        self.assertEqual(methods["AutoCorrectUpdate"]["parameter_count"], 4)
        self.assertEqual(methods["AutoCorrectUpdate"]["return_type"]["vartype"], "BOOL")
        self.assertEqual(methods["Validate"]["return_type"]["vartype"], "USERDEFINED")
        self.assertTrue(all(item["vtable_position_raw"] == 0xFFFF for item in methods.values()))

    def test_event_contracts(self):
        events = {item["name"]: item for item in self.events["functions"]}
        self.assertEqual(events["Change"]["dispid"], 2)
        self.assertEqual(events["Change"]["parameter_count"], 0)
        self.assertEqual(events["BeforeUpdate"]["dispid"], 13)
        self.assertEqual([p["name"] for p in events["BeforeUpdate"]["parameters"]], ["NewValue", "Cancel"])
        self.assertEqual(events["BeforeUpdate"]["parameters"][0]["parameter_flags"], "PARAMFLAG_NONE")
        self.assertTrue(events["BeforeUpdate"]["parameters"][0]["type"]["pointer"])
        self.assertEqual(events["OnValidate"]["dispid"], 14)
        self.assertTrue(all(item["vtable_position_raw"] == 0xFFFF for item in events.values()))

    def test_property_dispids_and_types(self):
        properties = {item["name"]: item for item in self.dispatch["properties"]}
        self.assertEqual(properties["InputMask"]["dispid"], 2)
        self.assertEqual(properties["InputMask"]["type"]["vartype"], "BSTR")
        self.assertEqual(properties["Text"]["dispid"], -517)
        self.assertEqual(properties["Text"]["type"]["vartype"], "BSTR")
        self.assertEqual(properties["MaxLength"]["dispid"], 31)
        self.assertEqual(properties["MaxLength"]["type"]["vartype"], "I2")
        self.assertEqual(properties["DataField"]["dispid"], 32)
        self.assertEqual(properties["DataSource"]["type"]["vartype"], "USERDEFINED")
        self.assertTrue(properties["DataSource"]["type"]["pointer"])
        self.assertEqual(properties["DataSource"]["type"]["ref_index"], 5)

    def test_payload_integrity_is_enforced(self):
        with self.assertRaises(ValueError):
            parse(self.payload[:-1])


if __name__ == "__main__":
    unittest.main()
