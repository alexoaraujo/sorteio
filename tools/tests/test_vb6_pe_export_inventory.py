import struct
import unittest

from tools.vb6_pe_export_inventory import PEFormatError, parse_exports


def fixture():
    b = bytearray(0x700)
    b[:2] = b"MZ"
    struct.pack_into("<I", b, 0x3C, 0x80)
    b[0x80:0x84] = b"PE\0\0"
    struct.pack_into("<HHIIIHH", b, 0x84, 0x14C, 1, 0, 0, 0, 0xE0, 0x102)
    opt = 0x98
    struct.pack_into("<H", b, opt, 0x10B)
    struct.pack_into("<I", b, opt + 28, 0x400000)
    struct.pack_into("<I", b, opt + 92, 16)
    struct.pack_into("<II", b, opt + 96, 0x1000, 0x100)
    # One .rdata section: RVA 0x1000 -> raw offset 0x200.
    sh = opt + 0xE0
    b[sh:sh + 8] = b".rdata\0\0"
    struct.pack_into("<IIII", b, sh + 8, 0x500, 0x1000, 0x500, 0x200)
    # IMAGE_EXPORT_DIRECTORY
    e = 0x200
    struct.pack_into("<IIHHIIIIIII", b, e,
                     0, 0, 0, 0, 0x1058, 10, 2, 2,
                     0x1040, 0x1048, 0x1050)
    # AddressOfFunctions: direct RVA 0x1100; forwarder RVA 0x1078.
    struct.pack_into("<II", b, 0x240, 0x1100, 0x1078)
    struct.pack_into("<II", b, 0x248, 0x1060, 0x1068)
    struct.pack_into("<HH", b, 0x250, 0, 1)
    b[0x258:0x25D] = b"test\0"
    b[0x260:0x267] = b"Direct\0"
    b[0x268:0x272] = b"Forwarded\0"
    b[0x278:0x28B] = b"OTHER.Func\0"
    return bytes(b)


class PEExportTests(unittest.TestCase):
    def test_named_direct_and_forwarded_exports(self):
        result = parse_exports(fixture())
        self.assertEqual(result["image_base"], 0x400000)
        self.assertEqual(result["export_directory_rva"], 0x1000)
        self.assertEqual(result["exports"][0]["name"], "Direct")
        self.assertEqual(result["exports"][0]["ordinal"], 10)
        self.assertEqual(result["exports"][0]["function_va"], 0x401100)
        self.assertIsNone(result["exports"][0]["forwarder"])
        self.assertEqual(result["exports"][1]["name"], "Forwarded")
        self.assertEqual(result["exports"][1]["ordinal"], 11)
        self.assertEqual(result["exports"][1]["forwarder"], "OTHER.Func")

    def test_rejects_non_pe(self):
        with self.assertRaises(PEFormatError):
            parse_exports(b"not a PE")

    def test_rejects_invalid_name_ordinal_index(self):
        data = bytearray(fixture())
        struct.pack_into("<H", data, 0x250, 9)
        with self.assertRaises(PEFormatError):
            parse_exports(bytes(data))


if __name__ == "__main__":
    unittest.main()
