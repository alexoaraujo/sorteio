import struct, unittest
from tools.vb6_pe_import_inventory import parse_imports, PEFormatError

def fixture():
    b=bytearray(0x800)
    b[:2]=b"MZ"; struct.pack_into("<I",b,0x3c,0x80); b[0x80:0x84]=b"PE\0\0"
    struct.pack_into("<HHIIIHH",b,0x84,0x14c,1,0,0,0,0xE0,0x102)
    o=0x98; struct.pack_into("<H",b,o,0x10b); struct.pack_into("<I",b,o+28,0x400000)
    struct.pack_into("<I",b,o+92,16); struct.pack_into("<II",b,o+96+8,0x1000,40)
    s=o+0xE0; b[s:s+8]=b".rdata\0\0"
    struct.pack_into("<IIII",b,s+8,0x600,0x1000,0x600,0x200)
    struct.pack_into("<IIIII",b,0x200,0x1040,0,0,0x1020,0x1060)
    b[0x220:0x22D]=b"KERNEL32.dll\0"
    struct.pack_into("<II",b,0x240,0x1080,0)
    struct.pack_into("<II",b,0x260,0x1080,0)
    struct.pack_into("<H",b,0x280,7); b[0x282:0x287]=b"Beep\0"
    return bytes(b)

class PEImportTests(unittest.TestCase):
    def test_named_import_maps_to_iat_va(self):
        r=parse_imports(fixture())
        self.assertEqual(r["image_base"],0x400000)
        self.assertEqual(r["iat"][0]["iat_va"],0x401060)
        self.assertEqual(r["iat"][0]["dll"],"KERNEL32.dll")
        self.assertEqual(r["iat"][0]["name"],"Beep")
        self.assertEqual(r["iat"][0]["hint"],7)
    def test_rejects_non_pe(self):
        with self.assertRaises(PEFormatError): parse_imports(b"not a PE")
if __name__=="__main__": unittest.main()
