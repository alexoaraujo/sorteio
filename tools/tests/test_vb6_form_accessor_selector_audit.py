import csv
import tempfile
import unittest
from pathlib import Path
from tools.vb6_form_accessor_selector_audit import build

class FormAccessorSelectorAuditTests(unittest.TestCase):
    def _write_csv(self, path, rows, fields):
        with path.open("w", newline="", encoding="utf-8") as f:
            w=csv.DictWriter(f,fieldnames=fields); w.writeheader(); w.writerows(rows)

    def _fixtures(self, root):
        counts={"Threed.SSCommand":35,"SSDataWidgets_B_OLEDB.SSOleDBCombo":3,"TDBDate6Ctl.TDBDate":4,"TDBTime6Ctl.TDBTime":4,"TDBNumber6Ctl.TDBNumber":7,"TrueOleDBGrid60.TDBGrid":1}
        variants=["VT_BOOL (0x000B)"]*36+["VT_BYREF|VT_BOOL (0x400B)"]*18
        selector=[]; i=0
        for control,count in counts.items():
            for _ in range(count):
                selector.append({"selector_value":"8001000D","helper":"__vbaLateIdSt","designer_type":control,"variant_type":variants[i],"semantic_candidate":"Enabled (strong, unconfirmed)"}); i+=1
        sp=root/"selector.csv"; self._write_csv(sp,selector,list(selector[0]))
        mapping=[("ssa3d30.ocx","ISSBase","FUNCTION"),("ssdw3bo.ocx","_DSSDBCombo","VARIABLE"),("tidate6.ocx","ITDBDate","FUNCTION"),("titime6.ocx","ITDBTime","FUNCTION"),("tinumb6.ocx","ITDBNumber","FUNCTION"),("todg6.ocx","ITrueDBGridCtrl","VARIABLE")]
        members=[]
        for binary,ti,kind in mapping:
            if kind=="FUNCTION":
                for inv in ("PROPERTYGET","PROPERTYPUT"):
                    members.append({"binary_name":binary,"typeinfo":ti,"member":"Enabled","dispid":"0xFFFFFDFE","record_kind":"FUNCTION","invkind_name":inv,"datatype":""})
            else:
                members.append({"binary_name":binary,"typeinfo":ti,"member":"Enabled","dispid":"0xFFFFFDFE","record_kind":"VARIABLE","invkind_name":"","datatype":"BOOL"})
        tp=root/"members.csv"; self._write_csv(tp,members,list(members[0]))
        return sp,tp

    def test_validates_all_54_boolean_selector_calls_and_six_enabled_interfaces(self):
        with tempfile.TemporaryDirectory() as tmp:
            sp,tp=self._fixtures(Path(tmp)); report=build(sp,[tp])
            self.assertEqual(report["selector_callsite_count"],54)
            self.assertEqual(len(report["enabled_typelib_mappings"]),6)
            self.assertEqual(report["status"],"ENABLED_STRONG_CANDIDATE_NOT_CONFIRMED")

    def test_rejects_missing_enabled_typelib_member(self):
        with tempfile.TemporaryDirectory() as tmp:
            sp,tp=self._fixtures(Path(tmp))
            with tp.open(encoding="utf-8", newline="") as f:
                rows=list(csv.DictReader(f))
            rows=[r for r in rows if not (r["binary_name"]=="todg6.ocx" and r["typeinfo"]=="ITrueDBGridCtrl")]
            self._write_csv(tp,rows,list(rows[0]))
            with self.assertRaisesRegex(ValueError,"missing BOOL Enabled"):
                build(sp,[tp])

    def test_rejects_selector_as_direct_typelib_member(self):
        with tempfile.TemporaryDirectory() as tmp:
            sp,tp=self._fixtures(Path(tmp))
            with tp.open(encoding="utf-8", newline="") as f:
                rows=list(csv.DictReader(f))
            rows.append({"binary_name":"ssa3d30.ocx","typeinfo":"ISSBase","member":"Bad","dispid":"0x8001000D","record_kind":"VARIABLE","invkind_name":"","datatype":"BOOL"})
            self._write_csv(tp,rows,list(rows[0]))
            with self.assertRaisesRegex(ValueError,"unexpectedly appears"):
                build(sp,[tp])

if __name__=="__main__":unittest.main()
