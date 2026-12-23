#!/usr/bin/env python3
"""Revision 45: correct IID_NULL identity in the IDispatch::Invoke audit."""
import argparse
import json
import pathlib

import validate_v44 as v44


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v44.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v44.json").read_text(encoding="utf-8"))
    audit = report["dispatch_wrapper_signature_audit"]
    iid_null = "00000000-0000-0000-0000-000000000000"
    assert audit["iid_validation"]["guid"] == iid_null
    audit["iid_validation"]["matches_IID_NULL"] = True
    audit["iid_validation"]["iid_null_guid"] = iid_null
    audit["signature_classification"] = (
        "The 9-stack-slot frame, argument offsets, RET 24h cleanup, "
        "IID_NULL comparison, and delegated IDispatch vtable slot +18h "
        "support classifying 0x660675C2 as an IDispatch::Invoke implementation."
    )
    audit["wrapper_argument_reconciliation"] = (
        "At 0x6606773D, wrapper 0x6606796A receives the original DISPPARAMS* "
        "from [EBP+1Ch], pVarResult from [EBP+20h], and puArgErr from [EBP+28h]. "
        "Its DispGetParam calls use puArgErr as the fifth API argument."
    )
    (out / "report_v45.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_IDISPATCH_INVOKE_IIDNULL_V45 " + json.dumps(
        audit, sort_keys=True
    ))
    print("P0_REPORT_V45 " + str(out / "report_v45.json"))


if __name__ == "__main__":
    main()
