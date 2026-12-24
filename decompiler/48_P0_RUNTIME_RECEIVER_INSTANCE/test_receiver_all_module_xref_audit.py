import hashlib
import pathlib
import struct
import tempfile
import unittest

import receiver_all_module_xref_audit as audit


def minimal_pe32():
    data = bytearray(0x400)
    data[0:2] = b"MZ"
    struct.pack_into("<I", data, 0x3C, 0x80)
    data[0x80:0x84] = b"PE\0\0"
    struct.pack_into("<HHIIIHH", data, 0x84, 0x14C, 1, 0, 0, 0, 0xE0, 0x0102)
    opt = 0x98
    struct.pack_into("<H", data, opt, 0x10B)
    struct.pack_into("<I", data, opt + 16, 0x1000)
    struct.pack_into("<I", data, opt + 28, 0x00400000)
    struct.pack_into("<I", data, opt + 32, 0x1000)
    struct.pack_into("<I", data, opt + 36, 0x200)
    struct.pack_into("<I", data, opt + 56, 0x2000)
    struct.pack_into("<I", data, opt + 60, 0x200)
    sh = opt + 0xE0
    data[sh:sh + 8] = b".text\0\0\0"
    struct.pack_into("<IIII", data, sh + 8, 0x200, 0x1000, 0x200, 0x200)
    struct.pack_into("<I", data, sh + 36, 0x60000020)
    # One exact absolute pointer and one valid E8 rel32 call.
    struct.pack_into("<I", data, 0x210, 0x660653AB)
    call_site = 0x00401020
    target = 0x66068595
    struct.pack_into("<B", data, 0x220, 0xE8)
    struct.pack_into("<i", data, 0x221, target - (call_site + 5))
    return bytes(data)


class ReceiverAllModuleXrefAuditTests(unittest.TestCase):
    def test_git_blob_sha_matches_git_object_formula(self):
        payload = b"abc"
        expected = hashlib.sha1(b"blob 3\0abc").hexdigest()
        self.assertEqual(audit.git_blob_sha(payload), expected)

    def test_pointer_record_inventory(self):
        csv_path = audit.HERE / "receiver-pointer-records.csv"
        rows, bases, slots = audit.load_pointer_records(csv_path)
        self.assertEqual(len(rows), 33)
        self.assertEqual(len(bases), 33)
        self.assertEqual(len(slots), 20)

    def test_non_pe_is_reported_without_parsing(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = pathlib.Path(tmp) / "note.bin"
            path.write_bytes(b"not a PE image")
            result = audit.scan_pe(path, {"receiver_653AB": 0x660653AB}, set())
        self.assertFalse(result["is_pe"])
        self.assertEqual(result["size"], 14)

    def test_absolute_pointer_and_rel32_are_separated(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = pathlib.Path(tmp) / "fixture.exe"
            path.write_bytes(minimal_pe32())
            result = audit.scan_pe(
                path,
                {"receiver_653AB": 0x660653AB, "receiver_68595": 0x66068595},
                set(),
            )
        self.assertEqual(len(result["absolute_pointer_hits"]), 1)
        self.assertEqual(result["absolute_pointer_hits"][0]["value"], "660653AB")
        self.assertEqual(len(result["validated_rel32_hits"]), 1)
        self.assertEqual(result["validated_rel32_hits"][0]["target_va"], "66068595")
        self.assertEqual(result["validated_rel32_hits"][0]["mnemonic"], "CALL")


if __name__ == "__main__":
    unittest.main()
