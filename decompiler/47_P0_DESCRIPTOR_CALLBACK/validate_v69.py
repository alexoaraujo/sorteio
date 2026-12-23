#!/usr/bin/env python3
"""Revision 69: trace the descriptor argument-4 object chain and scan candidate field writers."""
import argparse
import json
import pathlib
import struct

import capstone as cs
from capstone.x86_const import X86_OP_MEM

import validate_v68 as v68

v67 = v68.v67
v66 = v67.v66
v65 = v66.v65
v64 = v65.v64
v63 = v64.v63
v62 = v63.v62
v61 = v62.v61
v60 = v61.v60
v59 = v60.v59
v58 = v59.v58
v57 = v58.v57
v56 = v57.v56
v55 = v56.v55
v54 = v55.v54
v53 = v54.v53
v52 = v53.v52
v51 = v52.v51
v50 = v51.v50
v49 = v50.v49
v48 = v49.v48
v47 = v48.v47
v46 = v47.v46
v45 = v46.v45
v44 = v45.v44
v43 = v44.v43
v42 = v43.v42
v41 = v42.v41
v40 = v41.v40
v39 = v68.v39
v37 = v68.v37
base = v68.base


def executable_sections(image):
    pe = struct.unpack_from("<I", image.data, 0x3c)[0]
    count = struct.unpack_from("<H", image.data, pe + 6)[0]
    opt_size = struct.unpack_from("<H", image.data, pe + 20)[0]
    table = pe + 24 + opt_size
    result = []
    for index in range(count):
        off = table + index * 40
        name = image.data[off:off + 8].split(b"\\0", 1)[0].decode("ascii", "replace")
        virtual_size, rva, raw_size, raw_ptr = struct.unpack_from("<4I", image.data, off + 8)
        flags = struct.unpack_from("<I", image.data, off + 36)[0]
        if flags & 0x20000000 and raw_size:
            result.append({
                "name": name,
                "va": image.base + rva,
                "raw": image.data[raw_ptr:raw_ptr + raw_size],
            })
    return result


def candidate_field_writers(image):
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    md.skipdata = True
    writes = {0x28: [], 0xa0: []}
    references = {0x28: [], 0xa0: []}
    write_mnemonics = {
        "mov", "movabs", "movd", "movq", "movss", "movsd",
        "add", "sub", "and", "or", "xor", "inc", "dec", "xchg",
        "cmpxchg", "stosb", "stosw", "stosd", "stosq", "neg", "not",
        "shl", "shr", "sar", "rol", "ror", "btc", "btr", "bts",
    }
    section_stats = []
    total_instructions = 0
    for section in executable_sections(image):
        section_count = 0
        for ins in md.disasm(section["raw"], section["va"]):
            section_count += 1
            if ins.mnemonic == ".byte":
                continue
            if not ins.operands:
                continue
            for index, operand in enumerate(ins.operands):
                if operand.type != X86_OP_MEM:
                    continue
                disp = operand.mem.disp & 0xffffffff
                if disp not in references:
                    continue
                item = {
                    "va": base.hx(ins.address),
                    "bytes": bytes(ins.bytes).hex(),
                    "mnemonic": ins.mnemonic,
                    "op_str": ins.op_str,
                    "operand_index": index,
                    "section": section["name"],
                }
                references[disp].append(item)
                if index == 0 and ins.mnemonic.lower() in write_mnemonics:
                    writes[disp].append(item)
        total_instructions += section_count
        section_stats.append({
            "name": section["name"],
            "va": base.hx(section["va"]),
            "raw_size": len(section["raw"]),
            "linear_instruction_count": section_count,
        })
    return {
        "writes": writes,
        "references": references,
        "sections": section_stats,
        "linear_instruction_count": total_instructions,
        "classification": (
            "heuristic: operand 0 is memory and mnemonic is in the explicit "
            "write-like set; every candidate requires CFG and receiver validation"
        ),
    }

def audit(image, entry, end, budget=2048):
    cfg = v37.bounded_cfg_listing(image, entry, end, instruction_budget=budget)
    return {
        "entry": base.hx(entry),
        "cfg": cfg,
        "direct_call_xrefs": base.raw_call_xrefs(image, [entry]).get(base.hx(entry), []),
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", type=pathlib.Path, required=True)
    args = parser.parse_args()

    v68.main()
    out = args.out.resolve()
    report = json.loads((out / "report_v68.json").read_text(encoding="utf-8"))
    image = base.PEImage(base.ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image) == base.EXPECTED["MSVBVM60.DLL"]

    # Parent method 66068595 supplies argument 4 to wrapper 66032156.
    parent = audit(image, 0x66068595, 0x66068660)
    wrapper = audit(image, 0x66032156, 0x66032196)
    descriptor = audit(image, 0x66032196, 0x66032600)
    a0_getter = audit(image, 0x66068516, 0x660685A0)
    nested_helper = audit(image, 0x66032876, 0x66032A80)

    # Byte locks anchor the key stack/field operations from the reviewed listings.
    locks = {
        0x660685C5: "8b4730",
        0x660685D4: "ff7058",
        0x660685D7: "ff702c",
        0x660685DA: "e8779bfcff",
        0x66032168: "e829000000",
        0x66032382: "8b4514",
        0x66032389: "8bb8a0000000",
        0x66032391: "8b4728",
        0x66032394: "894374",
        0x66068589: "8b83a0000000",
        0x6606858f: "8901",
    }
    for address, expected in locks.items():
        assert image.read_raw(address, len(bytes.fromhex(expected))) == bytes.fromhex(expected), base.hx(address)

    writers = candidate_field_writers(image)
    # A linear executable-section sweep is a candidate generator, not a CFG proof.
    report["descriptor_argument4_subobject_provenance_v69"] = {
        "source_identity": base.blob(image),
        "parent_method_66068595": parent,
        "wrapper_66032156": wrapper,
        "descriptor_66032196": descriptor,
        "a0_getter_66068516": a0_getter,
        "nested_helper_66032876": nested_helper,
        "argument_chain": [
            "66068595: EAX=[EDI+30h]",
            "66068595: pushes [EAX+58h], [EAX+2Ch], and calls 66032156",
            "66032156: forwards its fourth incoming argument as descriptor arg4",
            "66032196: EAX=[EBP+14h] (arg4); EDI=[EAX+A0h]",
            "66032196: EAX=[EDI+28h]; stores EAX in [EBX+74h]",
        ],
        "field_writer_candidates": {
            "object_plus_28": writers["writes"][0x28],
            "object_plus_A0": writers["writes"][0xa0],
            "references_plus_28": writers["references"][0x28],
            "references_plus_A0": writers["references"][0xa0],
            "sections": writers["sections"],
            "linear_instruction_count": writers["linear_instruction_count"],
            "classification": writers["classification"],
        },
        "scope": (
            "The parent-to-argument4-to-A0-to-28 read chain is statically anchored. "
            "The section sweep only enumerates possible field writers; it does not "
            "prove receiver identity, constructor ownership, aliasing, or lifetime."
        ),
    }
    (out / "report_v69.json").write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    print("P0_DESCRIPTOR_ARGUMENT4_SUBOBJECT_V69 " + json.dumps(
        report["descriptor_argument4_subobject_provenance_v69"], sort_keys=True
    ))
    print("P0_REPORT_V69 " + str(out / "report_v69.json"))


if __name__ == "__main__":
    main()
