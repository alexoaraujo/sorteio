import unittest
from tools.vb6_typelib_inventory import parse_msft, decode_type, extract_msft_resource, member_name_table_offset

class TypeLibInventoryTests(unittest.TestCase):
    def test_rejects_non_msft(self):
        with self.assertRaisesRegex(ValueError, "MSFT"):
            parse_msft(b"NOPE" + bytes(256))

    def test_empty_msft_directory_is_valid(self):
        data=bytearray(0x54+15*16)
        data[:4]=b"MSFT"
        result=parse_msft(bytes(data))
        self.assertEqual(result["typeinfo_count"],0)
        self.assertEqual(result["typeinfos"],[])

    def test_helpdllflag_shifts_segment_directory(self):
        data=bytearray(0x58+15*16)
        data[:4]=b"MSFT"
        data[0x14:0x18]=(0x100).to_bytes(4,"little")
        # This DWORD is the HELP DLL offset, not segment 0 descriptor.
        data[0x54:0x58]=(0x7fffffff).to_bytes(4,"little")
        result=parse_msft(bytes(data))
        self.assertEqual(result["typeinfo_count"],0)
        self.assertEqual(result["typeinfos"],[])

    def test_member_name_table_accounts_for_functions_and_variables(self):
        self.assertEqual(member_name_table_offset(100, 200, 35, 85), 744)

    def test_decode_intrinsic_vartype(self):
        self.assertEqual(decode_type(0x80000003,b""),"I4")
        self.assertEqual(decode_type(0x80000008,b""),"BSTR")

    def test_rejects_non_pe(self):
        with self.assertRaisesRegex(ValueError, "PE"):
            extract_msft_resource(b"not a PE")

if __name__=="__main__":
    unittest.main()
