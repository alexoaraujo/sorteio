#!/usr/bin/env python3
"""AUD-868: conservative cross-audit correlation of EBP, FS:0, and ESP return evidence."""
from __future__ import annotations
import argparse, json
from pathlib import Path

def normalize_va(value):
    if isinstance(value, int):
        return f"0x{value:08X}"
    if isinstance(value, str):
        raw=value.strip().lower()
        try:
            return f"0x{int(raw, 16):08X}"
        except ValueError:
            return raw
    return str(value)

def audit(frame: dict, fs: dict, stack: dict) -> dict:
    reports={"frame":frame,"fs_restore":fs,"stack":stack}
    required={
        "frame":"EBP_FRAME_EPILOGUE_INVENTORY_COMPLETED",
        "fs_restore":"BOUNDED_FS_RESTORE_CFG_AUDIT_COMPLETED",
        "stack":"BOUNDED_ESP_EBP_STACK_AUDIT_COMPLETED",
    }
    errors=[]
    for name,status in required.items():
        if reports[name].get("status") != status:
            errors.append({"check":"input_status","source":name,"expected":status,"actual":reports[name].get("status")})
    ranges=[reports[n].get("range",{}) for n in ("frame","fs_restore","stack")]
    if len({(r.get("start"),r.get("end_exclusive")) for r in ranges}) != 1:
        errors.append({"check":"range_alignment","ranges":ranges})
    counts=[reports[n].get("instruction_count") for n in ("frame","fs_restore","stack")]
    if len(set(counts)) != 1:
        errors.append({"check":"instruction_count_alignment","counts":counts})
    frame_returns={normalize_va(x.get("va")):x for x in frame.get("returns",[])}
    fs_returns={normalize_va(x.get("va")):x for x in fs.get("returns",[])}
    stack_returns={normalize_va(x.get("va")):x for x in stack.get("returns",[])}
    if not frame_returns or not fs_returns or not stack_returns:
        errors.append({"check":"return_presence","counts":[len(frame_returns),len(fs_returns),len(stack_returns)]})
    return_sets=[set(frame_returns),set(fs_returns),set(stack_returns)]
    if not (return_sets[0] == return_sets[1] == return_sets[2]):
        errors.append({"check":"return_address_alignment","frame":sorted(return_sets[0]),"fs_restore":sorted(return_sets[1]),"stack":sorted(return_sets[2])})
    cleanup_matches=[]
    for va in sorted(return_sets[0] & return_sets[1] & return_sets[2]):
        a=frame_returns[va].get("cleanup_bytes")
        b=stack_returns[va].get("cleanup_immediate")
        match=a == b
        cleanup_matches.append({"va":va,"frame_cleanup_bytes":a,"stack_ret_immediate":b,"match":match})
        if not match:
            errors.append({"check":"ret_cleanup_alignment","va":va,"frame_cleanup_bytes":a,"stack_ret_immediate":b})
        if stack_returns[va].get("esp_delta_before_ret") != 0:
            errors.append({"check":"esp_entry_delta_at_return","va":va,"actual":stack_returns[va].get("esp_delta_before_ret")})
        if not fs_returns[va].get("restored_before_return",False):
            errors.append({"check":"fs_restore_before_return","va":va})
    unresolved_fs=fs.get("unresolved_edge_count",0)
    unresolved_stack=stack.get("unresolved_count",0)
    if unresolved_fs != 0:
        errors.append({"check":"fs_unresolved_edges","count":unresolved_fs})
    if unresolved_stack != 0:
        errors.append({"check":"stack_unresolved_edges","count":unresolved_stack})
    if not fs.get("all_reachable_returns_restore",False):
        errors.append({"check":"fs_all_returns_restore","actual":fs.get("all_reachable_returns_restore")})
    if not stack.get("stack_paths_fully_resolved",False):
        errors.append({"check":"stack_paths_fully_resolved","actual":stack.get("stack_paths_fully_resolved")})
    plus8=any(x.get("offset")==8 for x in frame.get("frame_pointer_references",[]))
    if not plus8:
        errors.append({"check":"ebp_positive_8_reference","actual":False})
    return {
        "format":"AUD-868-native-frame-fs-stack-cross-audit-v1",
        "status":"CROSS_AUDIT_CORRELATION_COMPLETED" if not errors else "CROSS_AUDIT_CORRELATION_HAS_FINDINGS",
        "range":ranges[0] if ranges else {},
        "instruction_count":counts[0] if counts else None,
        "reachable_return_count":len(return_sets[0] & return_sets[1] & return_sets[2]),
        "return_cleanup_correlations":cleanup_matches,
        "ebp_plus_8_reference_observed":plus8,
        "fs_restore_unresolved_edges":unresolved_fs,
        "stack_unresolved_edges":unresolved_stack,
        "error_count":len(errors),
        "errors":errors,
        "conclusion":"The three bounded static reports agree on return addresses, encoded RET cleanup, zero pre-RET ESP delta, and FS:0 restoration for each modeled return." if not errors else "At least one cross-report invariant did not hold; inspect errors before drawing a combined conclusion.",
        "limitations":[
            "This audit correlates static reports; it does not execute the binary or independently decode instructions.",
            "It inherits the bounded CFG, CALL-balance, and decoded-range assumptions of AUD-866/AUD-867.",
            "FS:0 restoration is a static instruction-path observation, not proof of runtime SEH correctness.",
            "The EBP+8 reference and RET immediate are not converted into a source-level parameter name, type, count, or calling convention.",
            "No claims are made about indirect control transfers, exceptions, memory aliases, or callee internals."
        ]
    }

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--frame-json",required=True,type=Path)
    p.add_argument("--fs-json",required=True,type=Path)
    p.add_argument("--stack-json",required=True,type=Path)
    p.add_argument("--out-json",required=True,type=Path)
    a=p.parse_args()
    report=audit(*(json.loads(path.read_text(encoding="utf-8")) for path in (a.frame_json,a.fs_json,a.stack_json)))
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({k:report[k] for k in ("status","reachable_return_count","error_count","return_cleanup_correlations")},indent=2))
    if report["error_count"]: raise SystemExit("AUD-868 cross-audit invariants failed")
if __name__=="__main__": main()
