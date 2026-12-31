import csv
import tempfile
import unittest
from pathlib import Path

from tools.vb6_runtime_helper_abi_audit import (
    AuditError,
    build_audit_rows,
    read_callsites,
    summarize,
)


def fixture_callsites():
    rows = []
    for i in range(20):
        rows.append({
            "helper": "__vbaVarCat",
            "callsite_va": f"004900{i:02X}",
            "caller_cleanup_bytes": "",
            "post_call_cleanup_status": "no_immediate_add_esp_observed",
        })
    for i in range(50):
        rows.append({
            "helper": "__vbaLateIdCallLd",
            "callsite_va": f"004910{i:02X}",
            "caller_cleanup_bytes": "16",
            "post_call_cleanup_status": "immediate_add_esp",
        })
    for i in range(3):
        rows.append({
            "helper": "__vbaLateIdCallLd",
            "callsite_va": f"004920{i:02X}",
            "caller_cleanup_bytes": "32",
            "post_call_cleanup_status": "immediate_add_esp",
        })
    return rows


def fixture_exports():
    return {
        "exports": {
            "__vbaVarCat": {
                "ordinal": 452, "va": 0x660E5E41,
                "callee_cleanup_bytes": 12,
                "epilogue_hex": "8B 45 08 5F 5E 5B C9 C2 0C 00",
            },
            "__vbaLateIdCallLd": {
                "ordinal": 283, "va": 0x66108B65,
                "callee_cleanup_bytes": 0,
                "epilogue_hex": "8B 45 08 5D C3",
            },
        }
    }


class RuntimeHelperAbiAuditTests(unittest.TestCase):
    def test_read_and_classify_all_73_callsites(self):
        rows = fixture_callsites()
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "callsites.csv"
            with path.open("w", newline="", encoding="utf-8") as stream:
                writer = csv.DictWriter(
                    stream,
                    fieldnames=["helper", "callsite_va", "caller_cleanup_bytes",
                                "post_call_cleanup_status"],
                )
                writer.writeheader()
                writer.writerows(rows)
            parsed = read_callsites(path)
        self.assertEqual(len(parsed), 73)
        audited = build_audit_rows(parsed, fixture_exports())
        self.assertEqual(len(audited), 73)
        varcat = [row for row in audited if row["helper"] == "__vbaVarCat"]
        lateid = [row for row in audited if row["helper"] == "__vbaLateIdCallLd"]
        self.assertEqual({row["cleanup_owner"] for row in varcat}, {"callee"})
        self.assertEqual({row["observed_stack_adjustment_bytes"] for row in varcat}, {12})
        self.assertEqual({row["cleanup_owner"] for row in lateid}, {"caller"})
        self.assertEqual(sum(row["observed_stack_adjustment_bytes"] == 16 for row in lateid), 50)
        self.assertEqual(sum(row["observed_stack_adjustment_bytes"] == 32 for row in lateid), 3)

    def test_rejects_duplicate_callsite(self):
        rows = fixture_callsites()
        rows[1]["callsite_va"] = rows[0]["callsite_va"]
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "callsites.csv"
            with path.open("w", newline="", encoding="utf-8") as stream:
                writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
                writer.writeheader()
                writer.writerows(rows)
            with self.assertRaises(AuditError):
                read_callsites(path)

    def test_rejects_missing_or_unsupported_cleanup(self):
        rows = fixture_callsites()
        rows[-1]["caller_cleanup_bytes"] = "8"
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "callsites.csv"
            with path.open("w", newline="", encoding="utf-8") as stream:
                writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
                writer.writeheader()
                writer.writerows(rows)
            with self.assertRaises(AuditError):
                read_callsites(path)

    def test_summary_preserves_callee_and_caller_distinction(self):
        audited = build_audit_rows(fixture_callsites(), fixture_exports())
        result = summarize(audited, fixture_exports())
        self.assertEqual(result["__vbaVarCat"]["cleanup_owner"], "callee")
        self.assertEqual(result["__vbaVarCat"]["observed_stack_adjustment_bytes_distribution"], {"12": 20})
        self.assertEqual(result["__vbaLateIdCallLd"]["cleanup_owner"], "caller")
        self.assertEqual(result["__vbaLateIdCallLd"]["observed_stack_adjustment_bytes_distribution"],
                         {"16": 50, "32": 3})


if __name__ == "__main__":
    unittest.main()
