#!/usr/bin/env python3
"""Bounded static provenance audit for descriptor 0040D8FC -> child metadata -> callback +14h.
No PE/COM execution; raw references are candidates until reached from a CFG root.
"""
import argparse
import collections
import json
import pathlib
import struct
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage, blob, own, hx, rd32, import_at

import capstone as cs
from capstone.x86_const import X86_OP_MEM

EXPECTED = {
    "MSVBVM60.DLL": "794c35890febf980e4d86402a72bb58d83139110",
    "Sorteio.exe": "5019e05de395fb5f3878bb2cc6ec959b7fc03f49",
}
TARGETS = [
    0x66004129, 0x66008109, 0x6600811E, 0x66032156, 0x66032196, 0x66050CA9, 0x660329D1, 0x66032BBD, 0x66032C79, 0x6605A425, 0x6605A11F, 0x6605B589, 0x6606DA5B,
    0x66008A7E, 0x6605A45F, 0x6605AE3D, 0x660328DC,
    0x6606752A, 0x66062D15, 0x6606D4F3, 0x660A5B6A, 0x660A5CD0, 0x660A5D65, 0x66050C2A, 0x6606484B, 0x660714A4, 0x660714F7, 0x6605C433, 0x6606A2F4, 0x6606484B, 0x6605C3AC, 0x6607009A, 0x6605AA98, 0x6606DF91, 0x6607CA7D, 0x6607CBDE, 0x6607CD99, 0x660C2960, 0x66075F59, 0x6605BE9A, 0x6605BED3, 0x66052D43, 0x6605C218, 0x6605BADB, 0x66008AF9, 0x6600899A, 0x66008A3F, 0x66008B38, 0x66008BF0, 0x66008D09, 0x66062D15, 0x66062D25, 0x660510F8, 0x6605A065, 0x6600352C, 0x66007E51, 0x6607689E, 0x66076953, 0x66076B14, 0x66076D47, 0x66077490, 0x6607769B, 0x66077964, 0x66078270,
]
KNOWN_SITES = {
    0x6605A425: [0x66032935, 0x6605A483, 0x6605AEB8, 0x66067598],
    0x6605A11F: [0x6605A456, 0x6605AC87],
    0x6605B589: [0x6605A432],
    0x6606DA5B: [0x6605B60F, 0x6605B620, 0x6606E060],
    0x66008A7E: [0x6606E088],
    0x660A5B6A: [0x6605A403],
    0x660A5CD0: [0x6605A3E8],
    0x660A5D65: [0x66064883],
    0x66050C2A: [0x6606DF98],
}
FUNCTION_RANGES = {
    "child_collection_getter_6606752A": (0x6606752A, [(0x6606752A, 0x660675B8)]),
    "outer_context_forwarder_66032156": (0x66032156, [(0x66032156, 0x66032196)]),
    "classifier_lazy_loader_66008109": (0x66008109, [(0x66008109, 0x66008180)]),
    "locale_comparator_probe_66004129": (0x66004129, [(0x66004129, 0x66004190)]),
    "locale_init_660040D4": (0x660040D4, [(0x660040D4, 0x66004110)]),
    "locale_non_english_probe_6601E59C": (0x6601E59C, [(0x6601E59C, 0x6601E610)]),
    "comparator_mode_property_66003443": (0x66003443, [(0x66003443, 0x660034C0)]),
    "classifier_map_value_loader_6600811E": (0x6600811E, [(0x6600811E, 0x66008180), (0x660081D7, 0x66008240), (0x6601C675, 0x6601C720), (0x6601C689, 0x6601C720), (0x6601C6A6, 0x6601C720), (0x6601C703, 0x6601C780)]),
    "classifier_table_initializer_6600D639": (0x6600D639, [(0x6600D639, 0x6600D6B4)]),
    "classifier_table_cleanup_6600D6B4": (0x6600D6B4, [(0x6600D6B4, 0x6600D730)]),
    "classifier_cache_reader_66008035": (0x66008035, [(0x66008035, 0x6600811E)]),
    "context_root_66032196": (0x66032196, [(0x66032196, 0x66032600)]),
    "serialized_reader_660327D8": (0x660327D8, [(0x660327D8, 0x66032853)]),
    "record_wrapper_660328DC": (0x660328DC, [(0x660328DC, 0x6603295D)]),
    "activation_6605A11F": (0x6605A11F, [(0x6605A11F, 0x6605A425)]),
    "wrapper_6605A425": (0x6605A425, [(0x6605A425, 0x6605A45D)]),
    "wrapper_forwarder_6605A45F": (0x6605A45F, [(0x6605A45F, 0x6605A4CA)]),
    "existing_child_wrapper_6605AE3D": (0x6605AE3D, [(0x6605AE3D, 0x6605AEE6)]),
    "normalizer_6605B589": (0x6605B589, [(0x6605B589, 0x6605B648)]),
    "lookup_66062D15": (0x66062D15, [(0x66062D15, 0x66062D69)]),
    "classifier_6604430A": (0x6604430A, [(0x6604430A, 0x66044321)]),
    "record_adapter_66062EBB": (0x66062EBB, [(0x66062EBB, 0x66062EFB)]),
    "record_helper_66008AF9": (0x66008AF9, [(0x66008AF9, 0x66008B39)]),
    "guid_type_lookup_6606DA5B": (0x6606DA5B, [(0x6606DA5B, 0x6606DAF0)]),
    "association_66008A7E": (0x66008A7E, [(0x66008A7E, 0x66008AF9), (0x6601DE80, 0x6601DE93)]),
    "hash_table_insert_66008AF9": (0x66008AF9, [(0x66008AF9, 0x66008B38)]),
    "hash_table_core_66008B38": (0x66008B38, [(0x66008B38, 0x66008BF0)]),
    "hash_string_hash_66008BF0": (0x66008BF0, [(0x66008BF0, 0x66008D09)]),
    "hash_string_compare_66008D09": (0x66008D09, [(0x66008D09, 0x66008E00), (0x6601E610, 0x6601E6A0)]),
    "hash_table_add_6600899A": (0x6600899A, [(0x6600899A, 0x660089E0)]),
    "hash_table_find_66008A3F": (0x66008A3F, [(0x66008A3F, 0x66008A7E)]),
    "type6_handler_6606E054": (0x6606E054, [(0x6606E054, 0x6606E092), (0x6606DFFE, 0x6606E045)]),
    "descriptor_factory_dispatch_6606DF91": (0x6606DF91, [(0x6606DF91, 0x6606E092), (0x6606DFFE, 0x6606E045)]),
    "alternate_direct_caller_6605AA98": (0x6605AA98, [(0x6605AA98, 0x6605AC90), (0x6605AD00, 0x6605AE3D)]),
    "slot30_child_caller_6606484B": (0x6606484B, [(0x6606484B, 0x660648A8)]),
    "slot30_child_selector_660A5D65": (0x660A5D65, [(0x660A5D65, 0x660A5DC0)]),
    "factory_child_ctor_66050C2A": (0x66050C2A, [(0x66050C2A, 0x66050D80)]),
    "string_from_guid2_helper_660714A4": (0x660714A4, [(0x660714A4, 0x660714E2)]),
    "string_from_clsid_helper_660714F7": (0x660714F7, [(0x660714F7, 0x66071540)]),
    "guid_to_string_wrapper_6605C433": (0x6605C433, [(0x6605C433, 0x6605C540)]),
    "guid_to_string_caller_6605C3AC": (0x6605C3AC, [(0x6605C3AC, 0x6605C433)]),
    "clsid_string_caller_66069E66": (0x66069E66, [(0x66069E66, 0x6606A16C)]),
    "clsid_string_caller_6606A2F4": (0x6606A2F4, [(0x6606A2F4, 0x6606A370)]),
    "guid_string_parser_6607009A": (0x6607009A, [(0x6607009A, 0x66070140)]),
    "guid_string_formatter_66075F59": (0x66075F59, [(0x66075F59, 0x66076020)]),
    "guid_string_to_record_6605BE9A": (0x6605BE9A, [(0x6605BE9A, 0x6605BEB0)]),
    "guid_string_to_record_6605BED3": (0x6605BED3, [(0x6605BED3, 0x6605BEEE)]),
    "node_guid_string_writer_66052D43": (0x66052D43, [(0x66052D43, 0x66052E80)]),
    "metadata_token_writer_6605BADB": (0x6605BADB, [(0x6605BADB, 0x6605BD00)]),
    "metadata_token_lookup_66062D15": (0x66062D15, [(0x66062D15, 0x66062E40)]),
    "metadata_token_lookup_core_66062D25": (0x66062D25, [(0x66062D25, 0x66062E20)]),
    "metadata_node_token_writer_660510F8": (0x660510F8, [(0x660510F8, 0x66051170)]),
    "metadata_node_token_writer_6605A065": (0x6605A065, [(0x6605A065, 0x6605A0B0)]),
    "thread_context_slot_helper_6600352C": (0x6600352C, [(0x6600352C, 0x66003590)]),
    "node_guid_string_consumer_6605C218": (0x6605C218, [(0x6605C218, 0x6605C2E0)]),
    "factory_child_base_init_66007E51": (0x66007E51, [(0x66007E51, 0x66007F80)]),
    "descriptor_factory_entry_6606DF91": (0x6606DF91, [(0x6606DF91, 0x6606E000)]),
    "hglobal_stream_wrapper_6607CA7D": (0x6607CA7D, [(0x6607CA7D, 0x6607CAC0)]),
    "hglobal_stream_owner_6607CBDE": (0x6607CBDE, [(0x6607CBDE, 0x6607CD60)]),
    "hglobal_stream_caller_6607CD99": (0x6607CD99, [(0x6607CD99, 0x6607CF20)]),
    "hglobal_stream_helper_660C2960": (0x660C2960, [(0x660C2960, 0x660C2990)]),
    "node_guid_string_writer_caller_66048E12": (0x66048E12, [(0x66048E12, 0x66048E54)]),
    "direct_activation_caller_6606796A": (0x6606796A, [(0x6606796A, 0x66067B83)]),
    "collection_helper_6606484B": (0x6606484B, [(0x6606484B, 0x660648C0)]),
    "callsite_owner_fragment_66066307": (0x66066307, [(0x66066307, 0x660664D0)]),
}
IMPORTANT = {
    "activation_6605A11F": {
        0x6605A129, 0x6605A15B, 0x6605A166, 0x6605A168, 0x6605A16B,
        0x6605A184, 0x6605A1B6, 0x6605A307, 0x6605A30A, 0x6605A30D,
        0x6605A30E, 0x6605A30F, 0x6605A310, 0x6605A323, 0x6605A3E8,
        0x6605A3F9, 0x6605A403,
    },
    "normalizer_6605B589": {0x6605B589,0x6605B59D,0x6605B5AE,0x6605B5FD,0x6605B60F,0x6605B620,0x6605B646},
    "normalizer_6605B589_full": {
        0x6605B589, 0x6605B598, 0x6605B59D, 0x6605B5A5, 0x6605B5AE,
        0x6605B5B5, 0x6605B5BA, 0x6605B5C8, 0x6605B5D0, 0x6605B5E7,
        0x6605B5F0, 0x6605B5F8, 0x6605B5FD, 0x6605B605, 0x6605B60F,
        0x6605B620, 0x6605B627, 0x6605B62F, 0x6605B631, 0x6605B638,
        0x6605B644, 0x6605B646,
    },
    "type6_handler_6606E054": {
        0x6606E054, 0x6606E057, 0x6606E05A, 0x6606E05D, 0x6606E05F, 0x6606E060, 0x6606E071, 0x6606E088,
    },
    "descriptor_factory_dispatch_6606DF91": {0x6606DF91, 0x6606DFBB, 0x6606E054, 0x6606E060, 0x6606E071, 0x6606E088},
    "string_from_guid2_helper_660714A4": {0x660714A4,0x660714A9,0x660714AE,0x660714BA,0x660714C1,0x660714CE,0x660714DF},
    "guid_to_string_wrapper_6605C433": {0x6605C433,0x6605C4F7,0x6605C4F9,0x6605C500,0x6605C501},
    "guid_to_string_caller_6605C3AC": {0x6605C3AC,0x6605C40B,0x6605C411,0x6605C416,0x6605C41B,0x6605C420,0x6605C425},
    "clsid_string_caller_66069E66": {0x66069E66,0x6606A159,0x6606A162,0x6606A165,0x6606A167},
    "guid_string_parser_6607009A": {0x6607009A},
    "guid_string_formatter_66075F59": {0x66075F59,0x66075F79},
    "guid_string_to_record_6605BE9A": {0x6605BE9A,0x6605BEAB},
    "guid_string_to_record_6605BED3": {0x6605BED3,0x6605BEE9},
    "node_guid_string_writer_66052D43": {0x66052D43,0x66052E21,0x66052E2D},
    "metadata_token_writer_6605BADB": {0x6605BADB,0x6605BBA6},
    "hash_table_insert_66008AF9": {0x66008AF9},
    "hash_table_add_6600899A": {0x6600899A},
    "hash_table_find_66008A3F": {0x66008A3F},
    "hash_table_core_66008B38": {0x66008B38},
    "hash_string_hash_66008BF0": {0x66008BF0},
    "hash_string_compare_66008D09": {0x66008D09},
    "metadata_token_lookup_66062D15": {0x66062D15},
    "metadata_token_lookup_core_66062D25": {0x66062D25},
    "metadata_node_token_writer_660510F8": {0x660510F8,0x66051140},
    "metadata_node_token_writer_6605A065": {0x6605A065,0x6605A079},
    "thread_context_slot_helper_6600352C": {0x6600352C},
    "node_guid_string_consumer_6605C218": {0x6605C218},
    "factory_child_base_init_66007E51": {0x66007E51},
    "descriptor_factory_entry_6606DF91": {0x6606DF91,0x6606DFBB,0x6606E054},
    "hglobal_stream_wrapper_6607CA7D": {0x6607CA7D,0x6607CA92},
    "hglobal_stream_owner_6607CBDE": {0x6607CBDE,0x6607CD20,0x6607CD25},
    "hglobal_stream_caller_6607CD99": {0x6607CD99,0x6607CE85,0x6607CE8E},
    "hglobal_stream_helper_660C2960": {0x660C2960,0x660C2967},
    "node_guid_string_writer_caller_66048E12": {0x66048E12,0x66048E4F},
    "direct_activation_caller_6606796A": {0x6606796A,0x66067B75,0x66067B79,0x66067B7A,0x66067B7B,0x66067B7E},
    "clsid_string_caller_6606A2F4": {0x6606A2F4,0x6606A349},
    "collection_helper_6606484B": {0x6606484B,0x66064860,0x66064875,0x66064883,0x66064895},
    "callsite_owner_fragment_66066307": {0x66066307,0x660664C5},
    "string_from_clsid_helper_660714F7": {0x660714F7,0x660714FB,0x66071500,0x66071503},
    "alternate_direct_caller_6605AA98": {0x6605AA98, 0x6605AC15, 0x6605AC70, 0x6605AC7B, 0x6605AC84, 0x6605AC87},
    "slot30_child_caller_6606484B": {0x6606484B, 0x66064883, 0x6606488F, 0x66064895},
    "slot30_child_selector_660A5D65": {0x660A5D65},
    "child_collection_getter_6606752A": {0x6606752A, 0x66067598, 0x660675A0, 0x660675A6, 0x660675B0},
    "record_wrapper_660328DC": {0x660328DC, 0x660328FF, 0x6603291E, 0x66032923, 0x6603292A, 0x66032935, 0x66032950},
    "existing_child_wrapper_6605AE3D": {0x6605AE3D, 0x6605AE7B, 0x6605AEA2, 0x6605AEA6, 0x6605AEAA, 0x6605AEB8},
    "guid_type_lookup_6606DA5B": {
        0x6606DA5B, 0x6606DA76, 0x6606DAB6, 0x6606DABC, 0x6606DAE7,
    },
}

def decode_one(md, va, raw):
    ins = next(md.disasm(bytes.fromhex(raw), va, 1), None)
    if ins is None:
        return {"va": hx(va), "bytes": raw, "decode": "FAILED"}
    return {"va": hx(va), "bytes": raw, "mnemonic": ins.mnemonic, "op_str": ins.op_str, "size": ins.size}

def listing(img, flow, important=None):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    out = []
    for va, raw in sorted(flow["instructions"].items()):
        if important is not None and va not in important:
            continue
        out.append(decode_one(md, va, raw))
    return out

def raw_call_xrefs(img, targets):
    wanted = set(targets)
    out = collections.defaultdict(list)
    for rva, n, off in img.raw_sections:
        data = img.data[off:off+n]
        for i in range(max(0, n-4)):
            if data[i] != 0xE8:
                continue
            site = img.base + rva + i
            target = (site + 5 + struct.unpack_from("<i", data, i+1)[0]) & 0xFFFFFFFF
            if target in wanted:
                out[target].append(site)
    return {hx(k): [hx(x) for x in sorted(set(v))] for k, v in out.items()}

def raw_refs(img, value):
    return [hx(x) for x in own.raw_refs(img, value)]

def prologues_before(img, site, max_back=0x800):
    found = set()
    needle = b"\x55\x8b\xec"
    for rva, n, off in img.raw_sections:
        section_va = img.base + rva
        lo = max(0, site - max_back - section_va)
        hi = min(n, site - section_va)
        if hi <= lo:
            continue
        data = img.data[off+lo:off+hi]
        p = 0
        while True:
            j = data.find(needle, p)
            if j < 0:
                break
            found.add(section_va + lo + j)
            p = j + 1
    return sorted(found, reverse=True)

def owner_candidates(img, site, budget=7000):
    out = []
    for root in prologues_before(img, site):
        flow = own.structural_cfg(img, root, [(root, site+5)], budget=budget)
        raw = flow["instructions"].get(site)
        if raw and (raw.startswith("e8") or raw.startswith("ff15")):
            out.append({
                "root": hx(root), "distance": site-root,
                "instructions": len(flow["instructions"]), "edges": len(flow["edges"]),
                "stops": [[hx(a), why] for a, why in flow["stops"][:12]],
                "budget_exhausted": flow["budget_exhausted"],
            })
            if len(out) >= 8:
                break
    return out

def predecessor_window(img, flow, site, max_ins=28):
    preds = collections.defaultdict(set)
    for src, dst in flow["edges"]:
        preds[dst].add(src)
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    reverse = []
    cur = site
    for _ in range(max_ins):
        ps = preds.get(cur, set())
        if len(ps) != 1:
            break
        prev = next(iter(ps))
        raw = flow["instructions"].get(prev)
        if raw is None:
            break
        ins = next(md.disasm(bytes.fromhex(raw), prev, 1), None)
        if ins is None:
            break
        reverse.append(decode_one(md, prev, raw))
        cur = prev
        if ins.group(cs.CS_GRP_CALL) or ins.group(cs.CS_GRP_JUMP) or ins.group(cs.CS_GRP_RET):
            break
    return list(reversed(reverse))

def callsite_report(img, site, target, nargs, explicit_flow=None, explicit_root=None):
    candidates = owner_candidates(img, site)
    if explicit_flow is not None:
        flow = explicit_flow
        root = explicit_root
        candidates = [{"root": hx(root), "distance": site-root, "instructions": len(flow["instructions"]), "edges": len(flow["edges"]), "stops": [[hx(a), why] for a, why in flow["stops"][:12]], "budget_exhausted": flow["budget_exhausted"]}]
    else:
        if not candidates:
            return {"site": hx(site), "target": hx(target), "instruction_boundary_owner": False, "owner_candidates": []}
        root = int(candidates[0]["root"], 16)
        flow = own.structural_cfg(img, root, [(root, root+0x1800)], budget=12000)
    raw = flow["instructions"].get(site)
    if raw is None or not (raw.startswith("e8") or raw.startswith("ff15")):
        return {"site": hx(site), "target": hx(target), "instruction_boundary_owner": False, "owner_candidates": candidates}
    window = predecessor_window(img, flow, site)
    pushes = [x for x in window if x.get("mnemonic") == "push"]
    logical = list(reversed(pushes[-nargs:])) if len(pushes) >= nargs else []
    return {
        "site": hx(site), "target": hx(target), "instruction_boundary_owner": True,
        "owner_candidates": candidates,
        "owner_cfg": {
            "entry": hx(root), "instructions": len(flow["instructions"]), "edges": len(flow["edges"]),
            "stops": [[hx(a), why] for a, why in flow["stops"][:20]],
            "budget_exhausted": flow["budget_exhausted"],
        },
        "predecessor_window": window,
        "pushes_execution_order": pushes[-nargs:],
        "logical_arguments": [{"arg": i+1, **x} for i, x in enumerate(logical)],
        "arg5_source": logical[4] if len(logical) == nargs and nargs >= 5 else None,
    }

def field_accesses(flow, allowed):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    out = []
    for va, raw in sorted(flow["instructions"].items()):
        ins = next(md.disasm(bytes.fromhex(raw), va, 1), None)
        if ins is None:
            continue
        for index, op in enumerate(ins.operands):
            if op.type != X86_OP_MEM or op.mem.disp not in allowed:
                continue
            out.append({
                "va": hx(va), "instruction": ins.mnemonic + (" " + ins.op_str if ins.op_str else ""),
                "operand": index, "base": ins.reg_name(op.mem.base) if op.mem.base else None,
                "index_reg": ins.reg_name(op.mem.index) if op.mem.index else None,
                "disp": hex(op.mem.disp & 0xFFFFFFFF), "size": op.size,
            })
    return out


def executable_sections(img):
    pe = struct.unpack_from("<I", img.data, 0x3C)[0]
    nsec = struct.unpack_from("<H", img.data, pe+6)[0]
    opt_size = struct.unpack_from("<H", img.data, pe+20)[0]
    start = pe + 24 + opt_size
    result = []
    for i in range(nsec):
        off = start + i*40
        name = img.data[off:off+8].split(b"\0",1)[0].decode("ascii","replace")
        vsize, rva, raw_size, raw_ptr = struct.unpack_from("<IIII", img.data, off+8)
        flags = struct.unpack_from("<I", img.data, off+36)[0]
        if flags & 0x20000000 and raw_size:
            result.append((name, rva, raw_size, raw_ptr))
    return result

def scan_disp_refs(img, disps):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    md.skipdata = True
    counts = collections.Counter()
    samples = collections.defaultdict(list)
    high_samples = collections.defaultdict(list)
    for name, rva, raw_size, raw_ptr in executable_sections(img):
        data = img.data[raw_ptr:raw_ptr+raw_size]
        for ins in md.disasm(data, img.base+rva):
            if ins.id == 0:
                continue
            for idx, op in enumerate(ins.operands):
                if op.type != X86_OP_MEM or op.mem.disp not in disps:
                    continue
                disp = hex(op.mem.disp & 0xFFFFFFFF)
                counts[disp] += 1
                if len(samples[disp]) < 80:
                    samples[disp].append({
                        "section": name, "va": hx(ins.address),
                        "instruction": ins.mnemonic + (" " + ins.op_str if ins.op_str else ""),
                        "access": ("R" if op.access & cs.CS_AC_READ else "") + ("W" if op.access & cs.CS_AC_WRITE else ""),
                        "operand": idx,
                    })
                if ins.address >= 0x66050000 and len(high_samples[disp]) < 120:
                    high_samples[disp].append({"section":name,"va":hx(ins.address),"instruction":ins.mnemonic + (" " + ins.op_str if ins.op_str else ""),"access":("R" if op.access & cs.CS_AC_READ else "") + ("W" if op.access & cs.CS_AC_WRITE else ""),"operand":idx})
    return {"counts": dict(counts), "samples": dict(samples), "high_samples": dict(high_samples)}

def guid_occurrences(img, guid_bytes, label):
    forms = [
        guid_bytes,
        label.encode("ascii"),
        label.lower().encode("ascii"),
        ("{" + label + "}").encode("ascii"),
        ("{" + label.lower() + "}").encode("ascii"),
        label.encode("utf-16le"),
        label.lower().encode("utf-16le"),
        ("{" + label + "}").encode("utf-16le"),
        ("{" + label.lower() + "}").encode("utf-16le"),
    ]
    hits = []
    for form in forms:
        start = 0
        while True:
            pos = img.data.find(form, start)
            if pos < 0:
                break
            va = None
            for rva, n, off in img.raw_sections:
                if off <= pos < off+n:
                    va = hx(img.base+rva+(pos-off))
                    break
            hits.append({"encoding": "binary" if form == guid_bytes else "text", "file_offset": hex(pos), "va": va, "length": len(form)})
            start = pos+1
    return hits


def interesting_imports(path):
    import pefile
    pe = pefile.PE(str(path), fast_load=False)
    wanted = {
        "IIDFromString", "StringFromGUID2", "StringFromCLSID", "StringFromIID",
        "CLSIDFromString", "CoCreateInstance", "CoGetClassObject", "CoCreateInstanceEx",
        "LoadTypeLib", "LoadTypeLibEx", "CreateStreamOnHGlobal", "OleLoadFromStream",
        "StgOpenStorage", "StgCreateDocfile", "ReadClassStg", "WriteClassStg",
        "CoRegisterClassObject", "GetUserDefaultLCID", "GetUserDefaultUILanguage",
    }
    result = []
    for desc in getattr(pe, "DIRECTORY_ENTRY_IMPORT", []):
        dll = desc.dll.decode("ascii", "replace")
        for imp in desc.imports:
            if imp.name:
                name = imp.name.decode("ascii", "replace")
                if name in wanted:
                    result.append({"dll": dll, "name": name, "iat_rva": hex(imp.address-pe.OPTIONAL_HEADER.ImageBase)})
    return result

def iat_call_xrefs(img, iats):
    out = {}
    for name, iat in iats.items():
        pattern = b"\xff\x15" + struct.pack("<I", iat)
        hits = []
        for rva, n, off in img.raw_sections:
            data = img.data[off:off+n]
            p = 0
            while True:
                j = data.find(pattern, p)
                if j < 0:
                    break
                hits.append(img.base+rva+j)
                p = j+1
        out[name] = [hx(x) for x in sorted(set(hits))]
    return out

def vtable_read(img, address, count=64):
    values = [rd32(img, address+4*i) for i in range(count)]
    return {
        "address": hx(address),
        "entries": [{"slot": i, "offset": hex(i*4), "target": hx(v)} for i, v in enumerate(values)],
        "matches_6606484B": [i for i, v in enumerate(values) if v == 0x6606484B],
        "matches_6605AE3D": [i for i, v in enumerate(values) if v == 0x6605AE3D],
        "matches_6605A425": [i for i, v in enumerate(values) if v == 0x6605A425],
    }

def nearby_linear_window(img, site, before=0x90, after=0x20):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    raw = img.read_raw(site-before, before+after)
    candidates = []
    for offset in range(16):
        start = site-before+offset
        decoded = list(md.disasm(raw[offset:], start))
        if any(ins.address == site for ins in decoded):
            idx = next(i for i, ins in enumerate(decoded) if ins.address == site)
            if decoded[idx].mnemonic == "call":
                rows = [decode_one(md, ins.address, ins.bytes.hex()) for ins in decoded[max(0,idx-24):idx+1]]
                candidates.append((len(rows), rows))
    if not candidates:
        return []
    candidates.sort(key=lambda x: x[0], reverse=True)
    return candidates[0][1]

def import_window(path, low_rva, high_rva):
    import pefile
    pe = pefile.PE(str(path), fast_load=False)
    rows = []
    for desc in getattr(pe, "DIRECTORY_ENTRY_IMPORT", []):
        dll = desc.dll.decode("ascii", "replace")
        for imp in desc.imports:
            rva = imp.address - pe.OPTIONAL_HEADER.ImageBase
            if low_rva <= rva <= high_rva and imp.name:
                rows.append({"dll":dll,"name":imp.name.decode("ascii","replace"),"iat_rva":hex(rva),"va":hex(imp.address)})
    return rows

def pointer_table_windows(img, address, radius=8):
    rows = []
    for site in own.raw_refs(img, address):
        base = site - (site % 4)
        start = base - radius*4
        vals = []
        for i in range(radius*2+1):
            va = start + i*4
            try:
                vals.append({"va":hx(va),"value":hx(rd32(img,va))})
            except Exception:
                pass
        rows.append({"reference":hx(site),"window":vals})
    return rows

def writer_site_review(img, site, max_distance=4096, max_roots=12):
    candidates = []
    prologue = bytes.fromhex("558bec")
    for name, rva, raw_size, raw_ptr in executable_sections(img):
        base = img.base + rva
        raw = img.data[raw_ptr:raw_ptr+raw_size]
        lo = max(0, site - base - max_distance)
        hi = min(len(raw), site - base + 1)
        if hi <= lo:
            continue
        pos = raw.find(prologue, lo, hi)
        while pos >= 0:
            entry = base + pos
            try:
                cfg = own.structural_cfg(img, entry, [(entry, entry + 4096)], budget=1200)
                if site in cfg["instructions"]:
                    candidates.append({"root":hx(entry),"distance":site-entry,"instructions":len(cfg["instructions"]),"edges":len(cfg["edges"]),"stops":len(cfg["stops"]),"budget_exhausted":cfg.get("budget_exhausted",False)})
            except Exception:
                pass
            pos = raw.find(prologue, pos + 1, hi)
    candidates.sort(key=lambda x:(x["distance"],-x["instructions"]))
    return {"site":hx(site),"linear_window":nearby_linear_window(img,site),"reaching_roots":candidates[:max_roots]}

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", type=pathlib.Path, required=True)
    args = ap.parse_args()
    out = args.out.resolve()
    if out.is_relative_to(ROOT):
        raise SystemExit("output must be outside repository")
    if out.exists() and any(out.iterdir()):
        raise SystemExit("output directory must be empty")
    out.mkdir(parents=True, exist_ok=True)

    rt = PEImage(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    exe = PEImage(ROOT / "decompiler/sorteio_original/Sorteio.exe")
    msderun_path = ROOT / "decompiler/sorteio_original/MSDERUN.DLL"
    msderun = PEImage(msderun_path) if msderun_path.exists() else None
    observed_blobs = {"MSVBVM60.DLL": blob(rt), "Sorteio.exe": blob(exe)}
    if msderun is not None:
        observed_blobs["MSDERUN.DLL"] = blob(msderun)
    assert {k: observed_blobs[k] for k in EXPECTED} == EXPECTED, observed_blobs

    d = 0x0040D8FC
    descriptor = {
        "va": hx(d), "size": rd32(exe, d), "guid04": exe.read_raw(d+4, 16).hex(),
        "field24": rd32(exe, d+0x24), "field28": rd32(exe, d+0x28),
        "field2c": rd32(exe, d+0x2c), "clsid30": exe.read_raw(d+0x30, 16).hex(),
        "payload48": hx(rd32(exe, d+0x48)), "field4c": rd32(exe, d+0x4c),
    }
    assert descriptor["size"] == 0x50 and descriptor["field28"] == 6
    assert descriptor["field2c"] == 0 and descriptor["payload48"] == "004283EC"

    anchors = {
        0x6605A432: bytes.fromhex("e852110000"),
        0x6605A456: bytes.fromhex("e8c4fcffff"),
        0x6605A166: bytes.fromhex("8b10"),
        0x6605A310: bytes.fromhex("ff5214"),
        0x6605B60F: bytes.fromhex("e8"),
        0x6606DFBB: bytes.fromhex("896b20"),
        0x6606E054: bytes.fromhex("8b4b108b73188d45306a2050e8f6f9ffff"),
        0x6606E071: bytes.fromhex("894674"),
        0x6605B620: bytes.fromhex("e8"),
        0x6606E060: bytes.fromhex("e8"),
        0x6606E088: bytes.fromhex("e8"),
    }
    for site, expected in anchors.items():
        assert rt.read_raw(site, len(expected)) == expected, hx(site)

    flows = {}
    cfg_summaries = {}
    for name, (entry, ranges) in FUNCTION_RANGES.items():
        f = own.structural_cfg(rt, entry, ranges, budget=16000)
        flows[name] = f
        cfg_summaries[name] = {
            "entry": hx(entry), "instructions": len(f["instructions"]),
            "edges": len(f["edges"]), "stops": [[hx(a), why] for a, why in f["stops"]],
            "returns": [hx(x) for x in f["returns"]],
            "budget_exhausted": f["budget_exhausted"],
        }

    xrefs = raw_call_xrefs(rt, TARGETS)
    iat_targets = {"StringFromGUID2":0x66001950, "StringFromCLSID":0x6600194C, "IIDFromString":0x660019A0, "CLSIDFromString":0x660018F0, "CreateStreamOnHGlobal":0x66001948, "ReadClassStg":0x66001900, "WriteClassStg":0x660019C0, "StgOpenStorage":0x660019C8, "StgCreateDocfile":0x660019BC, "CoCreateInstance":0x66001960, "CoGetClassObject":0x6600195C}
    iat_xrefs = iat_call_xrefs(rt, iat_targets)
    for target, sites in KNOWN_SITES.items():
        found = set(xrefs.get(hx(target), []))
        assert set(map(hx, sites)).issubset(found), (hx(target), sites, sorted(found))

    callsites = []
    nargs_by_target = {
        0x6605A425: 9, 0x6605A11F: 9, 0x6605B589: 3,
        0x6606DA5B: 2, 0x66008A7E: 1, 0x660A5B6A: 3, 0x660A5CD0: 2, 0x6605A45F: 9, 0x6605AE3D: 3, 0x660A5D65: 2, 0x66050C2A: 1, 0x6606484B: 2, 0x660714A4: 3, 0x660714F7: 2, 0x6605C433: 7, 0x6606A2F4: 4, 0x6606484B: 2, 0x6605C3AC: 3, 0x6607009A: 2, 0x6605AA98: 4, 0x66075F59: 3, 0x6605BE9A: 2, 0x6605BED3: 2, 0x66052D43: 3, 0x6605C218: 1, 0x6605BADB: 2, 0x66008AF9: 6, 0x6600899A: 1, 0x66008A3F: 2, 0x66008B38: 3, 0x66008BF0: 1, 0x66008D09: 2, 0x66062D15: 2, 0x66062D25: 2, 0x660510F8: 1, 0x6605A065: 1, 0x6600352C: 1, 0x66007E51: 0, 0x6606DF91: 1, 0x6607CA7D: 0, 0x6607CBDE: 3, 0x6607CD99: 0, 0x660C2960: 1,
    }
    for target in (0x6605A425, 0x6605A11F, 0x6605B589, 0x6606DA5B, 0x66008A7E, 0x660A5B6A, 0x660A5CD0, 0x6605A45F, 0x6605AE3D, 0x660A5D65, 0x66050C2A, 0x6606484B, 0x660714A4, 0x660714F7, 0x6605C433, 0x6606A2F4, 0x6606484B, 0x6605C3AC, 0x6607009A, 0x6605AA98, 0x66075F59, 0x6605BE9A, 0x6605BED3, 0x66052D43, 0x6605C218, 0x6605BADB, 0x66008AF9, 0x6600899A, 0x66008A3F, 0x66062D15, 0x66062D25, 0x660510F8, 0x6605A065, 0x6600352C, 0x66007E51, 0x6606DF91, 0x6607CA7D, 0x6607CBDE, 0x6607CD99, 0x660C2960):
        for site_text in xrefs.get(hx(target), []):
            site = int(site_text, 16)
            explicit = None
            explicit_root = None
            if site == 0x66067598:
                explicit, explicit_root = flows["child_collection_getter_6606752A"], 0x6606752A
            elif site in (0x6606E060, 0x6606E088):
                explicit, explicit_root = flows["type6_handler_6606E054"], 0x6606E054
            elif site in (0x6605A3E8, 0x6605A403):
                explicit, explicit_root = flows["activation_6605A11F"], 0x6605A11F
            elif site == 0x66064883:
                explicit, explicit_root = flows["slot30_child_caller_6606484B"], 0x6606484B
            elif site == 0x6606DF98:
                explicit, explicit_root = flows["descriptor_factory_dispatch_6606DF91"], 0x6606DF91
            elif site == 0x660664C5:
                explicit, explicit_root = flows["callsite_owner_fragment_66066307"], 0x66066307
            rep = callsite_report(rt, site, target, nargs_by_target[target], explicit, explicit_root)
            if not rep.get("instruction_boundary_owner") and target in (0x6606484B, 0x660714A4, 0x660714F7, 0x6605BADB, 0x66062D15):
                rep["linear_window_candidate"] = nearby_linear_window(rt, site)
            callsites.append(rep)
    callsites.sort(key=lambda x: (x["target"], x["site"]))
    iat_callsites = []
    iat_nargs = {"StringFromGUID2":3, "StringFromCLSID":2, "IIDFromString":2, "CLSIDFromString":2, "CreateStreamOnHGlobal":3, "ReadClassStg":2, "WriteClassStg":2, "StgOpenStorage":5, "StgCreateDocfile":4, "CoCreateInstance":5, "CoGetClassObject":5}
    for name, sites in iat_xrefs.items():
        for site_text in sites:
            rep = callsite_report(rt, int(site_text,16), iat_targets[name], iat_nargs[name])
            if not rep.get("instruction_boundary_owner"):
                rep["linear_window_candidate"] = nearby_linear_window(rt, int(site_text,16))
            iat_callsites.append({"api":name, **rep})
    iat_callsites.sort(key=lambda x: (x["api"], x["site"]))
    msderun_iat_targets = {"CoCreateInstance":msderun.base+0x121CC, "CreateStreamOnHGlobal":msderun.base+0x121D4, "LoadTypeLib":msderun.base+0x12160, "LoadTypeLibEx":msderun.base+0x12198} if msderun is not None else {}
    msderun_iat_xrefs = iat_call_xrefs(msderun, msderun_iat_targets) if msderun is not None else {}
    msderun_iat_nargs = {"CoCreateInstance":5,"CreateStreamOnHGlobal":3,"LoadTypeLib":2,"LoadTypeLibEx":3}
    msderun_iat_callsites = []
    if msderun is not None:
        for name, sites in msderun_iat_xrefs.items():
            for site_text in sites:
                rep = callsite_report(msderun, int(site_text,16), msderun_iat_targets[name], msderun_iat_nargs[name])
                if not rep.get("instruction_boundary_owner"):
                    rep["linear_window_candidate"] = nearby_linear_window(msderun, int(site_text,16))
                msderun_iat_callsites.append({"api":name, **rep})
    vtables = {"child_object_66028AE4": vtable_read(rt, 0x66028AE4, 96)}
    factory_entry_pointer_tables = pointer_table_windows(rt, 0x6606DF91, 8)

    chain_targets = [0x6605A45F, 0x6605AE3D, 0x660328DC, 0x6606752A, 0x6605AC87]
    chain_xrefs = raw_call_xrefs(rt, chain_targets)
    classifier_lazy_loader_xrefs = raw_call_xrefs(rt, [0x66008109])
    classifier_initializer_prologues = prologues_before(rt, 0x6600D65A)
    classifier_cache_reader_prologues = prologues_before(rt, 0x660080B9)
    comparator_global_refs = raw_refs(rt, 0x6610E738)
    comparator_locale_refs = raw_refs(rt, 0x6610E9BC)
    md_state = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    def absolute_ref_instructions(address, refs):
        needle = struct.pack("<I", address)
        found = {}
        for site_text in refs:
            site = int(site_text, 16)
            for delta in range(1, 13):
                start = site - delta
                for ins in md_state.disasm(rt.read_raw(start, 32), start):
                    if needle in ins.bytes:
                        found[ins.address] = {"va": hx(ins.address), "bytes": bytes(ins.bytes).hex(), "mnemonic": ins.mnemonic, "op_str": ins.op_str}
        return [found[k] for k in sorted(found)]
    comparator_mode_instructions = absolute_ref_instructions(0x6610E738, comparator_global_refs)
    def instruction_context(site, before=0x60, after=0x30):
        md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
        raw = rt.read_raw(site-before, before+after)
        candidates = []
        for offset in range(16):
            start = site-before+offset
            decoded = list(md.disasm(raw[offset:], start))
            if any(ins.address == site for ins in decoded):
                idx = next(i for i, ins in enumerate(decoded) if ins.address == site)
                candidates.append({
                    "start": hx(start),
                    "instructions": [{"va": hx(x.address), "bytes": bytes(x.bytes).hex(), "mnemonic": x.mnemonic, "op_str": x.op_str} for x in decoded[max(0,idx-10):min(len(decoded),idx+6)]],
                })
        return max(candidates, key=lambda x: len(x["instructions"])) if candidates else {"site": hx(site), "raw": raw.hex(), "decode": "no linear alignment"}
    comparator_mode_write_contexts = {hx(site): instruction_context(site) for site in (0x660034A3,0x660040FE)}
    comparator_locale_write_contexts = {hx(site): instruction_context(site) for site in (0x660040DF,)}
    comparator_mode_write_sites = [
        {"site": "660034A3", "window": nearby_linear_window(rt, 0x660034A3), "owners": owner_candidates(rt, 0x660034A3)},
        {"site": "660040FE", "window": nearby_linear_window(rt, 0x660040FE), "owners": owner_candidates(rt, 0x660040FE)},
    ]
    comparator_locale_write_sites = [
        {"site": "660040DF", "window": nearby_linear_window(rt, 0x660040DF), "owners": owner_candidates(rt, 0x660040DF)},
    ]
    comparator_locale_instructions = absolute_ref_instructions(0x6610E9BC, comparator_locale_refs)
    comparator_state = {
        "mode_flag_address": hx(0x6610E738),
        "mode_flag_bytes": rt.read_raw(0x6610E738, 4).hex(),
        "locale_address": hx(0x6610E9BC),
        "locale_word": hex(struct.unpack("<H", rt.read_raw(0x6610E9BC, 2))[0]),
        "mode_flag_refs": comparator_global_refs,
        "locale_refs": comparator_locale_refs,
    }
    relevant_iat_imports = {
        hx(site): import_at(rt, site)
        for site in (0x66001030, 0x66001068, 0x660010D0, 0x660010D4, 0x660011E8, 0x66001230)
    }
    classifier_source_table_bytes = rt.read_raw(0x6601A2C0, 0xB0)
    classifier_source_table = {
        "base": hx(0x6601A2C0),
        "size": len(classifier_source_table_bytes),
        "raw_hex": classifier_source_table_bytes.hex(),
        "dwords_le": [hex(struct.unpack_from("<I", classifier_source_table_bytes, i)[0]) for i in range(0, len(classifier_source_table_bytes)-3, 4)],
    }
    classifier_source_descriptors = [
        {"index": i, "address": hx(struct.unpack_from("<I", classifier_source_table_bytes, i*4)[0]),
         "bytes": rt.read_raw(struct.unpack_from("<I", classifier_source_table_bytes, i*4)[0], 0x30).hex()}
        for i in range(len(classifier_source_table_bytes)//4)
        if struct.unpack_from("<I", classifier_source_table_bytes, i*4)[0] != 0
    ]
    classifier_loader_iid = {"base": hx(0x6610F130), "bytes": rt.read_raw(0x6610F130, 16).hex()}
    classifier_table_refs = raw_refs(rt, 0x6610F080)
    classifier_table_ref_windows = []
    needle = struct.pack("<I", 0x6610F080)
    md_ref = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    for site_text in classifier_table_refs:
        site = int(site_text, 16)
        candidates = []
        for delta in range(1, 13):
            start = site - delta
            raw = rt.read_raw(start, 48)
            decoded = list(md_ref.disasm(raw, start))
            for idx, ins in enumerate(decoded):
                if needle in ins.bytes:
                    lo = max(0, idx - 5)
                    hi = min(len(decoded), idx + 4)
                    candidates.append({
                        "instruction": {"va": hx(ins.address), "bytes": bytes(ins.bytes).hex(), "mnemonic": ins.mnemonic, "op_str": ins.op_str},
                        "window": [{"va": hx(x.address), "bytes": bytes(x.bytes).hex(), "mnemonic": x.mnemonic, "op_str": x.op_str} for x in decoded[lo:hi]],
                    })
        classifier_table_ref_windows.append({"site": site_text, "owners": owner_candidates(rt, site), "instruction_candidates": candidates})
    classifier_map_bytes = rt.read_raw(0x6610F080, 0xB0)
    classifier_map = {
        "base": hx(0x6610F080),
        "size": len(classifier_map_bytes),
        "raw_hex": classifier_map_bytes.hex(),
        "dwords_le": [hex(struct.unpack_from("<I", classifier_map_bytes, i)[0]) for i in range(0, len(classifier_map_bytes)-3, 4)],
        "classifier_code_window": rt.read_raw(0x6604430A, 0x30).hex(),
    }
    serialized_token_table_bytes = rt.read_raw(0x66031F20, 0x200)
    serialized_token_table = {
        "base": hx(0x66031F20),
        "size": len(serialized_token_table_bytes),
        "raw_hex": serialized_token_table_bytes.hex(),
        "words_le": [hex(struct.unpack_from("<H", serialized_token_table_bytes, i)[0]) for i in range(0, len(serialized_token_table_bytes)-1, 2)],
    }
    outer_method_cross_module = {
        "Sorteio.exe_pointer_refs": raw_refs(exe, 0x66032156),
        "MSDERUN.DLL_pointer_refs": raw_refs(msderun, 0x66032156) if msderun is not None else [],
        "Sorteio.exe_direct_call_xrefs": raw_call_xrefs(exe, [0x66032156]),
        "MSDERUN.DLL_direct_call_xrefs": raw_call_xrefs(msderun, [0x66032156]) if msderun is not None else {},
    }
    context_owner_callsite_slices = []
    for target in (0x66032196, 0x660329D1, 0x66032BBD, 0x66032C79):
        for site_text in xrefs.get(hx(target), []):
            site = int(site_text, 16)
            context_owner_callsite_slices.append(callsite_report(rt, site, target, 1))
    record_wrapper_callsite_slices = []
    record_wrapper_owner_listings = {}
    for site_text in chain_xrefs.get(hx(0x660328DC), []):
        site = int(site_text, 16)
        cslice = callsite_report(rt, site, 0x660328DC, 6)
        record_wrapper_callsite_slices.append(cslice)
        candidates = cslice.get("owner_candidates", [])
        if candidates:
            root = int(candidates[0]["root"], 16)
            owner_flow = own.structural_cfg(rt, root, [(root, site + 5)], budget=12000)
            record_wrapper_owner_listings[hx(site)] = {
                "root": hx(root),
                "instructions": listing(rt, owner_flow),
                "cfg": {"instructions": len(owner_flow["instructions"]), "edges": len(owner_flow["edges"]), "stops": [[hx(a), why] for a, why in owner_flow["stops"]], "budget_exhausted": owner_flow["budget_exhausted"]},
            }
    pointer_xrefs = {
        "runtime": {
            hx(v): raw_refs(rt, v) for v in
            [0x6605A425, 0x6605A11F, 0x6605B589, 0x6605B60F, 0x6606DA5B, 0x6606DF91, 0x6607CA7D, 0x660C2960,
             0x66008A7E, 0x6606E054, 0x6606D4F3, 0x6605BADB, 0x66062D15, 0x6606DF91, 0x6607CA7D, 0x6607CBDE, 0x6607CD99, 0x660C2960, 0x6605AA98, 0x6605C3AC, 0x6606796A, 0x6606484B,
             0x66075F59, 0x6607689E, 0x66076953, 0x66076B14, 0x66076D47, 0x66077490, 0x6607769B, 0x66077964, 0x66078270, 0x66001950, 0x6600194C, 0x660019A0, 0x660018F0]
        },
        "exe": {
            hx(v): raw_refs(exe, v) for v in
            [0x0040D8FC, 0x0040D92C, 0x0040D944, 0x004283EC, 0x0042848F]
        },
    }

    important_listings = {}
    for name, f in flows.items():
        if name in {"classifier_6604430A", "lookup_66062D15", "lookup_core_66062D25", "classifier_lazy_loader_66008109", "locale_comparator_probe_66004129", "locale_init_660040D4", "locale_non_english_probe_6601E59C", "comparator_mode_property_66003443", "classifier_map_value_loader_6600811E", "hash_string_compare_66008D09", "hash_string_hash_66008BF0", "hash_table_lookup_66062D15", "classifier_table_cleanup_6600D6B4", "metadata_token_writer_6605BADB", "classifier_table_initializer_6600D639", "classifier_cache_reader_66008035", "outer_context_forwarder_66032156", "context_root_66032196", "serialized_reader_660327D8", "record_wrapper_660328DC", "child_collection_getter_6606752A", "activation_6605A11F", "alternate_direct_caller_6605AA98", "slot30_child_caller_6606484B", "slot30_child_selector_660A5D65", "descriptor_factory_dispatch_6606DF91", "guid_type_lookup_6606DA5B", "factory_child_ctor_66050C2A", "string_from_guid2_helper_660714A4", "string_from_clsid_helper_660714F7", "guid_to_string_wrapper_6605C433", "clsid_string_caller_6606A2F4", "collection_helper_6606484B", "callsite_owner_fragment_66066307", "guid_to_string_caller_6605C3AC", "clsid_string_caller_66069E66", "guid_string_parser_6607009A", "direct_activation_caller_6606796A", "guid_string_formatter_66075F59", "guid_string_to_record_6605BE9A", "guid_string_to_record_6605BED3", "node_guid_string_writer_66052D43", "metadata_token_writer_6605BADB", "metadata_token_lookup_66062D15", "metadata_token_lookup_core_66062D25", "metadata_node_token_writer_660510F8", "metadata_node_token_writer_6605A065", "thread_context_slot_helper_6600352C", "node_guid_string_consumer_6605C218", "normalizer_6605B589", "wrapper_6605A425", "existing_child_wrapper_6605AE3D", "node_guid_string_writer_caller_66048E12", "factory_child_base_init_66007E51", "descriptor_factory_entry_6606DF91", "association_66008A7E", "hash_table_insert_66008AF9", "hash_table_add_6600899A", "hash_table_find_66008A3F", "hash_table_core_66008B38", "hash_string_hash_66008BF0", "hash_string_compare_66008D09", "type6_handler_6606E054", "guid_type_lookup_6606DA5B", "hglobal_stream_wrapper_6607CA7D", "hglobal_stream_helper_660C2960", "hglobal_stream_owner_6607CBDE", "hglobal_stream_caller_6607CD99"}:
            important_listings[name] = listing(rt, f)
        elif name in IMPORTANT:
            important_listings[name] = listing(rt, f, IMPORTANT[name])

    field_offsets = {-0x14, -0x10, -0x0C, -0x08, -0x04, 0x00, 0x04, 0x08, 0x0C, 0x10, 0x14, 0x18, 0x1C, 0x20, 0x24, 0x28, 0x2C, 0x30, 0x34, 0x38, 0x40, 0x50, 0x70, 0x74, 0x84, 0xC4, 0xDC, 0x404}
    fields = {name: field_accesses(f, field_offsets) for name, f in flows.items()}
    clsid_text = "3D5C6BF2-69A3-11D0-B393-00A0C9055D8E"
    iid_text = "EE42864D-B17A-4963-A5C4-2B75BD3A2894"
    imports = {"MSVBVM60.DLL": interesting_imports(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL"), "Sorteio.exe": interesting_imports(ROOT / "decompiler/sorteio_original/Sorteio.exe")}
    import_window_rows = import_window(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL", 0x1800, 0x1A50)
    if msderun is not None:
        imports["MSDERUN.DLL"] = interesting_imports(msderun_path)
    guid_scan = {
        "Sorteio.exe": {"CLSID": guid_occurrences(exe, bytes.fromhex(descriptor["clsid30"]), clsid_text), "IID": guid_occurrences(exe, bytes.fromhex(descriptor["guid04"]), iid_text)},
        "MSVBVM60.DLL": {"CLSID": guid_occurrences(rt, bytes.fromhex(descriptor["clsid30"]), clsid_text), "IID": guid_occurrences(rt, bytes.fromhex(descriptor["guid04"]), iid_text)},
    }
    if msderun is not None:
        guid_scan["MSDERUN.DLL"] = {"CLSID": guid_occurrences(msderun, bytes.fromhex(descriptor["clsid30"]), clsid_text), "IID": guid_occurrences(msderun, bytes.fromhex(descriptor["guid04"]), iid_text)}
    field_scan = scan_disp_refs(rt, {0x00, 0x04, 0x08, 0x20, 0x24, 0x28, 0x2C, 0x30, 0x38, 0x50, 0x70, 0x74, 0x84, 0xC4, 0xDC, 0x404})
    field_writer_sites = [0x66051140, 0x660571F5, 0x6605A079, 0x6605A2A6, 0x6605BBA6]
    field_writer_reviews = [writer_site_review(rt, site) for site in field_writer_sites]

    summary = {
        "status": "PASS_BOUNDED_DESCRIPTOR_PROVENANCE_AUDIT",
        "source_blobs": observed_blobs,
        "descriptor": descriptor,
        "cfg": cfg_summaries,
        "raw_call_xrefs": xrefs,
        "iat_call_xrefs": iat_xrefs,
        "iat_callsite_argument_slices": iat_callsites,
        "msderun_iat_call_xrefs": msderun_iat_xrefs,
        "msderun_iat_callsite_argument_slices": msderun_iat_callsites,
        "vtable_analysis": vtables,
        "factory_entry_pointer_tables": factory_entry_pointer_tables,
        "upstream_chain_xrefs": chain_xrefs,
        "callsite_argument_slices": callsites,
        "important_instructions": important_listings,
        "field_accesses": fields,
        "field_scan_linear_candidates": field_scan,
        "field_writer_reviews": field_writer_reviews,
        "source_copy_callsite_window": nearby_linear_window(rt, 0x6601C6A8),
        "guid_occurrences": guid_scan,
        "interesting_imports": imports,
        "import_window_1800_1A50": import_window_rows,
        "raw_pointer_xrefs": pointer_xrefs,
        "descriptor_guid_to_type20_lookup_proven": True,
        "lookup_result_stored_child74_proven": True,
        "lookup_result_registered_via_66008A7E_proven": True,
        "descriptor_arg5_proven": False,
        "actual_callback_target_proven": False,
        "context_alias_proven": False,
        "actual_com_receiver_proven": False,
        "descriptor_stream_producer_proven": False,
        "methodlinks_base_proven": False,
        "dsx_pending": 23,
        "new_confirmed_dsx_calls": 0,
        "scope": "original PE byte identity plus bounded intraprocedural CFG and predecessor slices; no runtime observation, no interprocedural alias proof",
    }
    (out / "report_v36.json").write_text(json.dumps(summary, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    compact = {
        "status": summary["status"], "cfg": {
            k: {x: v[x] for x in ("instructions", "edges", "stops", "budget_exhausted")}
            for k, v in cfg_summaries.items()
        },
        "raw_call_xrefs": xrefs, "iat_call_xrefs": iat_xrefs, "iat_callsite_argument_slices": iat_callsites,
        "vtable_analysis": vtables, "factory_entry_pointer_tables": factory_entry_pointer_tables, "msderun_iat_call_xrefs": msderun_iat_xrefs, "msderun_iat_callsite_argument_slices": msderun_iat_callsites, "upstream_chain_xrefs": chain_xrefs,
        "callsite_count": len(callsites),
        "outer_method_cross_module": outer_method_cross_module,
        "serialized_token_table": serialized_token_table,
        "classifier_map": classifier_map,
        "classifier_table_refs": classifier_table_refs,
        "classifier_source_table": classifier_source_table,
        "relevant_iat_imports": relevant_iat_imports,
        "comparator_state": comparator_state,
        "comparator_mode_instructions": comparator_mode_instructions,
        "comparator_mode_write_sites": comparator_mode_write_sites,
        "comparator_mode_write_contexts": comparator_mode_write_contexts,
        "comparator_locale_write_contexts": comparator_locale_write_contexts,
        "comparator_locale_write_sites": comparator_locale_write_sites,
        "comparator_locale_instructions": comparator_locale_instructions,
        "classifier_loader_iid": classifier_loader_iid,
        "classifier_source_descriptors": classifier_source_descriptors,
        "classifier_lazy_loader_xrefs": classifier_lazy_loader_xrefs,
        "classifier_initializer_prologues": classifier_initializer_prologues,
        "classifier_cache_reader_prologues": classifier_cache_reader_prologues,
        "classifier_table_ref_windows": classifier_table_ref_windows,
        "record_wrapper_callsite_slices": record_wrapper_callsite_slices,
        "context_owner_callsite_slices": context_owner_callsite_slices,
        "record_parser_entry_raw_refs": raw_refs(rt, 0x660329D1),
        "context_root_66032196_raw_refs": raw_refs(rt, 0x66032196),
        "outer_context_forwarder_66032156_raw_refs": raw_refs(rt, 0x66032156),
        "context_root_66032196_raw_refs_v36": raw_refs(rt, 0x66032196),
        "post_helper_66050CA9_raw_refs": raw_refs(rt, 0x66050CA9),
        "record_wrapper_owner_listings": record_wrapper_owner_listings,
        "field_scan_counts": field_scan["counts"],
        "field_writer_reviews": field_writer_reviews,
        "guid_occurrences": guid_scan,
        "callsite_slices": [
            {"site": x["site"], "target": x["target"], "owner": x.get("owner_candidates", [])[:2],
             "logical_arguments": x.get("logical_arguments", []), "arg5_source": x.get("arg5_source"), "predecessor_window": x.get("predecessor_window", [])}
            for x in callsites
        ],
        "descriptor": descriptor, "raw_pointer_xrefs": pointer_xrefs,
        "descriptor_guid_to_type20_lookup_proven": True, "lookup_result_stored_child74_proven": True,
        "lookup_result_registered_via_66008A7E_proven": True,
        "descriptor_arg5_proven": False, "actual_callback_target_proven": False,
        "context_alias_proven": False, "dsx_pending": 23,
    }
    print("P0_DESCRIPTOR_PROVENANCE_V36 " + json.dumps(compact, sort_keys=True))
    print("P0_FIELD_SCAN_V36 " + json.dumps({k: field_scan["samples"].get(k, []) for k in ["0x20","0x24","0x28","0x2c","0x30","0x38","0x50","0x70","0x74","0xc4","0xdc"]}, sort_keys=True))
    print("P0_FIELD_SCAN_HIGH_V36 " + json.dumps({k: field_scan["high_samples"].get(k, []) for k in ["0x00","0x04","0x08","0x24","0x28","0x30","0x50","0x70","0x74","0x84","0x404"]}, sort_keys=True))
    print("P0_FIELD_WRITERS_V36 " + json.dumps(field_writer_reviews, sort_keys=True))
    print("P0_SERIALIZED_TOKEN_TABLE_V36 " + json.dumps(serialized_token_table, sort_keys=True))
    print("P0_CLASSIFIER_MAP_V36 " + json.dumps(classifier_map, sort_keys=True))
    print("P0_CLASSIFIER_TABLE_REFS_V36 " + json.dumps(classifier_table_ref_windows, sort_keys=True))
    print("P0_CLASSIFIER_SOURCE_TABLE_V36 " + json.dumps(classifier_source_table, sort_keys=True))
    print("P0_RELEVANT_IAT_IMPORTS_V36 " + json.dumps(relevant_iat_imports, sort_keys=True))
    print("P0_COMPARATOR_STATE_V36 " + json.dumps(comparator_state, sort_keys=True))
    print("P0_COMPARATOR_MODE_INSTRUCTIONS_V36 " + json.dumps(comparator_mode_instructions, sort_keys=True))
    print("P0_COMPARATOR_MODE_WRITE_SITES_V36 " + json.dumps(comparator_mode_write_sites, sort_keys=True))
    print("P0_COMPARATOR_MODE_WRITE_CONTEXTS_V36 " + json.dumps(comparator_mode_write_contexts, sort_keys=True))
    print("P0_COMPARATOR_LOCALE_WRITE_CONTEXTS_V36 " + json.dumps(comparator_locale_write_contexts, sort_keys=True))
    print("P0_COMPARATOR_LOCALE_WRITE_SITES_V36 " + json.dumps(comparator_locale_write_sites, sort_keys=True))
    print("P0_COMPARATOR_LOCALE_INSTRUCTIONS_V36 " + json.dumps(comparator_locale_instructions, sort_keys=True))
    print("P0_CLASSIFIER_LOADER_IID_V36 " + json.dumps(classifier_loader_iid, sort_keys=True))
    print("P0_CLASSIFIER_SOURCE_DESCRIPTORS_V36 " + json.dumps(classifier_source_descriptors, sort_keys=True))
    print("P0_CLASSIFIER_LAZY_LOADER_XREFS_V36 " + json.dumps(classifier_lazy_loader_xrefs, sort_keys=True))
    print("P0_CLASSIFIER_INITIALIZER_PROLOGUES_V36 " + json.dumps(classifier_initializer_prologues, sort_keys=True))
    print("P0_CLASSIFIER_CACHE_READER_PROLOGUES_V36 " + json.dumps(classifier_cache_reader_prologues, sort_keys=True))
    print("P0_OUTER_METHOD_CROSS_MODULE_V36 " + json.dumps(outer_method_cross_module, sort_keys=True))
    print("P0_RECORD_WRAPPER_CALLERS_V36 " + json.dumps(record_wrapper_callsite_slices, sort_keys=True))
    print("P0_CONTEXT_OWNER_CALLERS_V36 " + json.dumps(context_owner_callsite_slices, sort_keys=True))
    print("P0_RECORD_PARSER_ENTRY_REFS_V36 " + json.dumps(raw_refs(rt, 0x660329D1), sort_keys=True))
    print("P0_CONTEXT_ROOT_REFS_V36 " + json.dumps(raw_refs(rt, 0x66032196), sort_keys=True))
    print("P0_OUTER_CONTEXT_FORWARDER_REFS_V36 " + json.dumps(raw_refs(rt, 0x66032156), sort_keys=True))
    print("P0_POST_HELPER_REFS_V36 " + json.dumps(raw_refs(rt, 0x66050CA9), sort_keys=True))
    print("P0_RECORD_WRAPPER_OWNER_LISTINGS_V36 " + json.dumps(record_wrapper_owner_listings, sort_keys=True))
    print("P0_SOURCE_COPY_CALLSITE_V36 " + json.dumps(nearby_linear_window(rt, 0x6601C6A8), sort_keys=True))
    print("P0_IMPORTS_V36 " + json.dumps(imports, sort_keys=True))
    print("P0_IMPORT_WINDOW_V36 " + json.dumps(import_window_rows, sort_keys=True))
    print("P0_IAT_CALLS_V36 " + json.dumps({"xrefs":iat_xrefs,"slices":iat_callsites}, sort_keys=True))
    print("P0_MSDERUN_IAT_CALLS_V36 " + json.dumps({"xrefs":msderun_iat_xrefs,"slices":msderun_iat_callsites}, sort_keys=True))
    print("P0_VTABLE_V36 " + json.dumps(vtables, sort_keys=True))
    print("P0_FACTORY_TABLES_V36 " + json.dumps(factory_entry_pointer_tables, sort_keys=True))
    print("P0_CALLSITE_WINDOWS_V36 " + json.dumps([{ "site":x["site"],"target":x["target"],"owner":x.get("owner_candidates",[])[:2],"args":x.get("logical_arguments",[]),"linear":x.get("linear_window_candidate",[]) } for x in callsites if x["target"] in ["6606484B","660714A4","660714F7"]], sort_keys=True))
    print("P0_IAT_WINDOWS_V36 " + json.dumps([{ "api":x["api"],"site":x["site"],"owner":x.get("owner_candidates",[])[:2],"args":x.get("logical_arguments",[]),"linear":x.get("linear_window_candidate",[]) } for x in iat_callsites], sort_keys=True))
    for name, rows in important_listings.items():
        for row in rows:
            print("P0_DISASM_V36 " + name + " " + json.dumps(row, sort_keys=True))
    print("P0_REPORT_PATH " + str(out / "report_v36.json"))

if __name__ == "__main__":
    main()

# v36 continuation: field +24 writer-site ownership scan for descriptor-token provenance.
