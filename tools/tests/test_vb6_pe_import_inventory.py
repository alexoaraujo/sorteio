import struct, unittest
from tools.vb6_pe_import_inventory import parse_imports, PEFormatError

def fixture():
    b=bytearray(0x800)
    b[:2]=b"MZ"; struct.pack_into("<I",b,0x3c,0x80); b[0x80:0x84]=b"PE\0\0"
    struct.pack_into("<HHIIIHH",b,0x84,0x14c,1,0,0,0,0xE0,0x102)
    o=0x98; struct.pack_into("<H",b,o,0x10b); struct.pack_into("<I",b,o+28,0x400000)
    struct.pack_into("<I",b,o+92,16); struct.pack_into("<II",b,o+96+8,0x1100,40)
    s=o+0xE0; b[s:s+8]=b".rdata\0\0"
    struct.pack_into("<IIII",b,s+8,0x600,0x1000,0x600,0x200)
    # import descriptor, DLL, original thunk, IAT
    struct.pack_into("<IIIII",b,0x300,0x1140,0,0,0x1120,0x1160)
    b[0x320:0x32D]=b"KERNEL32.dll\0"
    struct.pack_into("<II",b,0x340,0x1180,0)
    struct.pack_into("<II",b,0x360,0x1180,0)
    struct.pack_into("<H",b,0x380,7); b[0x382:0x38C]=b"Beep\0"
    return bytes(b)

class PEImportTests(unittest.TestCase):
    def test_named_import_maps_to_iat_va(self):
        r=parse_imports(fixture())
        self.assertEqual(r["image_base"],0x400000)
        self.assertEqual(r["iat"][0]["iat_va"],0x401160)
        self.assertEqual(r["iat"][0]["dll"],"KERNEL32.dll")
        self.assertEqual(r["iat"][0]["name"],"Beep")
        self.assertEqual(r["iat"][0]["hint"],7)
    def test_rejects_non_pe(self):
        with self.assertRaises(PEFormatError): parse_imports(b"not a PE")
if __name__=="__main__": unittest.main()
