import unittest

from sorteio_frame_4d0750.ado_com_contracts import (
    ADO_MEMBER_CONTRACTS,
    get_ado_member,
    validate_ado_member_contracts,
)


class AdoComContractTests(unittest.TestCase):
    def test_catalog_has_five_static_members(self):
        validate_ado_member_contracts()
        self.assertEqual(len(ADO_MEMBER_CONTRACTS), 5)

    def test_connection_execute_contract(self):
        contract = get_ado_member("Connection15", "Execute")
        self.assertEqual(contract.iid, "00000515-0000-0010-8000-00AA006D2EA4")
        self.assertEqual((contract.slot, contract.dispid, contract.argument_count), (0x40, 6, 4))
        self.assertEqual(contract.invocation, "method")

    def test_recordset_source_open_filter_eof_contracts(self):
        self.assertEqual(
            (get_ado_member("Recordset15", "Source").slot,
             get_ado_member("Recordset15", "Source").invocation),
            (0x70, "property_put"),
        )
        self.assertEqual(
            (get_ado_member("Recordset15", "Open").slot,
             get_ado_member("Recordset15", "Open").argument_count),
            (0xA0, 5),
        )
        self.assertEqual(
            (get_ado_member("Recordset15", "Filter").slot,
             get_ado_member("Recordset15", "Filter").dispid,
             get_ado_member("Recordset15", "Filter").invocation),
            (0xC0, 0x0406, "property_put"),
        )
        self.assertEqual(
            (get_ado_member("Recordset15", "EOF").slot,
             get_ado_member("Recordset15", "EOF").dispid,
             get_ado_member("Recordset15", "EOF").invocation),
            (0x50, 0x03EE, "property_get"),
        )

    def test_unknown_member_is_not_guessed(self):
        with self.assertRaises(KeyError):
            get_ado_member("Connection15", "Open")


if __name__ == "__main__":
    unittest.main()
