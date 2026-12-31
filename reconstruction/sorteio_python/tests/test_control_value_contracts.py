import unittest
from sorteio_frame_4d0750.control_value_contracts import (
    CONTROL_VALUE_CONTRACTS, get_control_value_contract, validate_control_value_contracts,
)

class ControlValueContractTests(unittest.TestCase):
    def test_all_fifteen_callsites_are_unique_and_valid(self):
        validate_control_value_contracts()
        self.assertEqual(len(CONTROL_VALUE_CONTRACTS), 15)
        self.assertEqual(len({x.callsite_va for x in CONTROL_VALUE_CONTRACTS}), 15)
    def test_combo_dispid_and_typelib(self):
        combos = [x for x in CONTROL_VALUE_CONTRACTS if x.typelib == "DataWidgets"]
        self.assertEqual(len(combos), 3)
        self.assertTrue(all(x.dispid == 0x2E and x.interface == "_DSSDBCombo" for x in combos))
    def test_tdb_value_getters_use_zero_dispid(self):
        tdb = [x for x in CONTROL_VALUE_CONTRACTS if x.typelib.startswith("TDB")]
        self.assertEqual(len(tdb), 12)
        self.assertTrue(all(x.dispid == 0 and x.member == "Value" for x in tdb))\n        self.assertTrue(all(x.argument_count == 0 and not x.argument_vector_present for x in CONTROL_VALUE_CONTRACTS))
    def test_unknown_callsite_is_not_guessed(self):
        with self.assertRaises(KeyError):
            get_control_value_contract("00490000")

if __name__ == "__main__":
    unittest.main()
