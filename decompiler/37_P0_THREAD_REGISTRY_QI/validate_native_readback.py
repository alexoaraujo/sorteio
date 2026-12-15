#!/usr/bin/env python3
"""Offline readback of native MSDERUN evidence; never promotes an app instance."""
import argparse
import json
from pathlib import Path

BASE = Path(__file__).resolve().parent
CONTROL = BASE.parent / "21_RECOVERY_CONTROL"
EXPECTED = {"IDispatch": ("00012740", 48),
            "IPersistStreamInit": ("000126A0", 60),
            "IPersistStorage": ("00012678", 64)}
SLOTS = "00005808 00005812 0000581C 00005826 00005830 00004E9C 00004EA7 00004F62 00004F6A 00004C31".split()

def require(value, reason):
    if not value:
        raise ValueError(reason)

def verify(evidence, checkpoint, ordered, roadmap):
    s, n = evidence["source"], evidence["native"]
    p = checkpoint["native_persistence_identity"]
    require(s["kind"] == "github_actions_job_log_json", "source scope")
    require((s["run"], s["job"], s["commit"]) ==
            (p["run"], p["job"], p["validated_commit"]), "run provenance")
    require((s["artifact_id"], s["artifact_published_sha256"], s["artifact_size"]) ==
            (p["artifact"]["id"], p["artifact"]["sha256"], p["artifact"]["size"]), "artifact metadata")
    require(n["status"] == "PASS_NATIVE_QI_TOPOLOGY" and
            n["scope"] == "independent_native_class_only" and
            n["actual_sorteio_instance_confirmed"] is False and
            n["first_unclosed"] == 6, "native evidence scope")
    require(n["original_blob"] == p["source_blob"] == "c5c130af8992bc7558a7863a546f5d4fa3bd965b" and
            n["factory_hresult"] == "00000000", "original native class")
    for mode in ("nonaggregated", "aggregated"):
        row = n[mode]
        require(row["aggregation"] is (mode == "aggregated") and
                row["actual_sorteio_instance_confirmed"] is False and
                row["status"] == "PASS" and row["create_hresult"] == "00000000" and
                row["inner_vtable_rva"] == "00012998" and
                row["hidden_iid_hresult"] == "80004002" and
                row["outer_final_reference_count"] == 1, mode + " class identity")
        require(set(row["interfaces"]) == set(EXPECTED), mode + " interface inventory")
        for name, (rva, delta) in EXPECTED.items():
            item = row["interfaces"][name]
            require(item["hresult"] == "00000000" and item["vtable_rva"] == rva and
                    item["delta_from_inner"] == delta and
                    item["controlling_unknown_matches"] is True, mode + " " + name)
        require(row["interfaces"]["IPersistStorage"]["slot_rvas"] == SLOTS, mode + " storage slots")
        cross = row["cross_qi"]
        pairs = {(x["from"], x["to"]) for x in cross}
        require(all(x["hresult"] == "00000000" and x["same_subobject"] is True for x in cross),
                mode + " cross QI identity")
        require((len(cross) == 9 and pairs == {(a,b) for a in EXPECTED for b in EXPECTED})
                if mode == "nonaggregated" else not cross, mode + " cross QI coverage")
        require(row["outer_calls"] == ({"qi": 3, "addref": 3, "release": 6} if mode == "aggregated"
                                      else {"qi": 0, "addref": 0, "release": 0}), mode + " reference observations")
    require(ordered["native_persistence_identity"] == p, "native checkpoints drift")
    require(ordered["first_unclosed"] == 6 and ordered["actual_de_instance_confirmed"] is False and
            ordered["ordered_objectives"]["6"] == "PARTIAL_ACTUAL_INTERFACE_UNPROVEN" and
            ordered["ordered_objectives"]["7"] in ("NOT_ADVANCED", "PARTIAL_STATIC_FACTORY_BINDING_RUNTIME_SERVER_UNPROVEN") and
            all(ordered["ordered_objectives"][str(k)] == "NOT_ADVANCED" for k in range(8,12)),
            "ordered promotion forbidden by this evidence")
    require(checkpoint["semantic_status"] == "PARTIAL" and checkpoint["runtime_receiver_confirmed"] is False and
            checkpoint["methodlink_base_confirmed"] is False and checkpoint["dsx_pending"] == 23 and
            checkpoint["new_confirmed_dsx_calls"] == 0 and checkpoint["equivalence_certified"] is False,
            "Marco 05 scope")
    require(roadmap["metrics"]["dsx_pending"] == 23 and
            roadmap["metrics"]["p0_ordered_first_unclosed"] == 6 and
            next(x for x in roadmap["milestones"] if x["id"] == "05")["state"] == "PARTIAL",
            "roadmap scope")
    return {"status": "PASS_NATIVE_LOG_READBACK_ONLY", "controlling_unknown_checks": 6,
            "storage_slot_checks": 20, "cross_qi_checks": 9,
            "actual_sorteio_instance_confirmed": False, "first_unclosed": 6,
            "dsx_pending": 23}

def load_inputs():
    return tuple(json.loads(p.read_text(encoding="utf-8")) for p in (
        BASE / "native_identity_log_readback.json",
        CONTROL / "marco05_checkpoint.json",
        CONTROL / "p0_thread_registry_qi_checkpoint.json",
        CONTROL / "roadmap.json"))

if __name__ == "__main__":
    print(json.dumps(verify(*load_inputs()), indent=2))
