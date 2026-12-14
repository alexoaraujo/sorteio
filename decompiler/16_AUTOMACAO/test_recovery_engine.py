import hashlib
import pathlib
import struct
import tempfile
import unittest
from recovery_engine import keyed, pe_identity, rows, safe_source, utility_inventory

class TestIngestion(unittest.TestCase):
    def test_unique_keys(self):
        self.assertEqual(set(keyed([{"id":"A"}],"id")), {"A"})
        with self.assertRaises(ValueError):
            keyed([{"id":"A"},{"id":"A"}],"id")

    def test_csv(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = pathlib.Path(tmp)/"x.csv"
            p.write_text('id,name\n1,"a,b"\n', encoding="utf-8")
            self.assertEqual(rows(p), [{"id":"1","name":"a,b"}])
            p.write_text("id,name\n1\n", encoding="utf-8")
            with self.assertRaises(ValueError):
                rows(p)

    def test_pe_identity(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = pathlib.Path(tmp)/"test.exe"
            data = bytearray(512)
            data[:2] = b"MZ"
            struct.pack_into("<I",data,0x3c,0x80)
            data[0x80:0x84] = b"PE\0\0"
            struct.pack_into("<H",data,0x84,0x14c)
            struct.pack_into("<H",data,0x98,0x10b)
            struct.pack_into("<I",data,0x98+28,0x400000)
            struct.pack_into("<I",data,0x98+56,0x100000)
            p.write_bytes(data)
            self.assertEqual(pe_identity(p),(0x400000,0x100000))
            with self.assertRaises(ValueError):
                safe_source(pathlib.Path(tmp), "../outside")

    def test_utility_custody(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = pathlib.Path(tmp)
            p = root / "decompiler/utilitários/AlteraConfig.exe"
            p.parent.mkdir(parents=True)
            m = root / "decompiler/00_INVENTARIO/MANIFESTO_SHA256.txt"
            m.parent.mkdir(parents=True)
            data = bytearray(512)
            data[:2] = b"MZ"
            struct.pack_into("<I", data, 0x3c, 0x80)
            data[0x80:0x84] = b"PE\0\0"
            struct.pack_into("<H", data, 0x84, 0x14c)
            struct.pack_into("<H", data, 0x98, 0x10b)
            struct.pack_into("<I", data, 0x98+16, 0x1000)
            struct.pack_into("<I", data, 0x98+28, 0x400000)
            struct.pack_into("<I", data, 0x98+56, 0x2000)
            p.write_bytes(data)
            m.write_text(hashlib.sha256(data).hexdigest() + "  Utilitarios/AlteraConfig.exe\n", encoding="utf-8")
            result = utility_inventory(root)
            self.assertEqual(result[0]["entry_rva"], 0x1000)
            self.assertEqual(result[0]["custody"], "verified")
            data[-1] ^= 1
            p.write_bytes(data)
            with self.assertRaisesRegex(ValueError, "SHA-256 mismatch"):
                utility_inventory(root)

if __name__ == "__main__":
    unittest.main()
