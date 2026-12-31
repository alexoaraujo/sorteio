import struct, unittest
from tools.vb6_pe_import_inventory import parse_imports, PEFormatError

def fixture():
    b=bytearray(0x800)
    b[:2]=b"MZ"; struct.pack_into("<I",b,0x3c,0x80); b[0x80:0x84]=b"PE\0\0"
    struct.pack_into("<HHIIIHH",b,0x84,0x14c,0,0,0,0,0xE0,0x102)
    o=0x98; struct.pack_into("<H",b,o,0x10b); struct.pack_into("<I",b,o+28,0x400000)
    struct.pack_into("<I",b,o+92,16); struct.pack_into("<II",b,o+96+8,0x300,40)
    struct.pack_into("<IIIII",b,0x300,0x340,0,0,0x320,0x360)
    b[0x330:0x33D]=b"KERNEL32.dll\0"
    struct.pack_into("<II",b,0x350,0x390,0)
    struct.pack_into("<II",b,0x370,0x390,0)
    struct.pack_into("<H",b,0x390,7); b[0x392:0x397]=b"Beep\0"
    return bytes(b)

class PEImportTests(unittest.TestCase):
    def test_named_import_maps_to_iat_va(self):
        r=parse_imports(fixture())
        self.assertEqual(r["image_base"],0x400000)
        self.assertEqual(r["iat"][0]["iat_va"],0x400370)
        self.assertEqual(r["iat"][0]["dll"],"KERNEL32.dll")
        self.assertEqual(r["iat"][0]["name"],"Beep")
        self.assertEqual(r["iat"][0]["hint"],7)
    def test_rejects_non_pe(self):
        with self.assertRaises(PEFormatError): parse_imports(b"not a PE")
if __name__=="__main__": unittest.main()
