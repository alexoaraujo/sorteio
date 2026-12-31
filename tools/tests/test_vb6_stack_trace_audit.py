import json
import tempfile
import unittest
from pathlib import Path

from tools.vb6_stack_trace_audit import load_iat, parse_listing


class StackTraceAuditTests(unittest.TestCase):
    def test_known_helper_cleanup_chkstk_and_unknown_vtable(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            imports = root / "imports.json"
            imports.write_text(json.dumps({"iat": [
                {"iat_va": 0x4010FC, "name": "__vbaObjSet"},
                {"iat_va": 0x4011D4, "name": "__vbaLateIdCallLd"},
                {"iat_va": 0x4011C4, "name": "__vbaCastObjVar"},
                {"iat_va": 0x40124C, "name": "__vbaLateIdStAd"},
                {"iat_va": 0x40137C, "name": "__vbaLateIdSt"},
                {"iat_va": 0x4013AC, "name": "__vbaFreeObj"},
            ]}), encoding="utf-8")
            listing = root / "caller.asm"
            listing.write_text("""00490000: b8 10 00 00 00 mov eax,0x10
00490005: e8 86 86 f7 ff call 0x40c690
0049000a: 50 push eax
0049000b: 51 push ecx
0049000c: ff 15 fc 10 40 00 call DWORD PTR ds:0x4010fc
00490012: 50 push eax
00490013: ff 15 c4 11 40 00 call DWORD PTR ds:0x4011c4
00490019: 50 push eax
0049001a: 51 push ecx
0049001b: ff 15 d4 11 40 00 call DWORD PTR ds:0x4011d4
00490021: 83 c4 20 add esp,0x20
00490024: ff 90 8c 03 00 00 call DWORD PTR [eax+0x38c]
0049002a: ff 15 4c 12 40 00 call DWORD PTR ds:0x40124c
00490030: 83 c4 1c add esp,0x1c
00490033: ff 15 7c 13 40 00 call DWORD PTR ds:0x40137c
00490039: ff 15 ac 13 40 00 call DWORD PTR ds:0x4013ac
""", encoding="utf-8")
            rows, summary = parse_listing(listing, load_iat(imports))
            by_va = {row["va"]: row for row in rows}
            self.assertEqual(by_va["00490005"]["esp_delta_bytes"], -16)
            self.assertEqual(by_va["0049000C"]["esp_delta_bytes"], 8)
            self.assertEqual(by_va["00490013"]["esp_delta_bytes"], 8)
            self.assertEqual(by_va["0049001B"]["esp_delta_bytes"], 0)
            self.assertEqual(by_va["00490021"]["esp_delta_bytes"], 32)
            self.assertEqual(by_va["00490024"]["effect_confidence"], "unknown")
            self.assertEqual(by_va["0049002A"]["esp_delta_bytes"], 0)
            self.assertEqual(by_va["00490030"]["esp_delta_bytes"], 28)
            self.assertEqual(by_va["00490033"]["esp_delta_bytes"], 24)
            self.assertEqual(by_va["00490039"]["esp_delta_bytes"], 0)
            self.assertEqual(summary["stack_probe_calls"], 1)
            self.assertEqual(summary["first_stack_probe_eax"], 0x10)
            self.assertEqual(summary["unresolved_calls_in_listing"], 1)


if __name__ == "__main__":
    unittest.main()
