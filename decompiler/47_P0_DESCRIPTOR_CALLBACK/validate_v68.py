#!/usr/bin/env python3
"""Revision 68: recover the containing function for 6605A1CF and inspect 66032876."""
import argparse
import json
import pathlib

import validate_v67 as v67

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
v39 = v40.v39
v37 = v39.v37
base = v39.base


def prologues(image, low, high):
    raw = image.read_raw(low, high-low)
    needle = bytes.fromhex("558bec")
    found=[]
    pos=0
    while True:
        pos=raw.find(needle,pos)
        if pos<0:
            break
        found.append(low+pos)
        pos+=1
    return found


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("--out",type=pathlib.Path,required=True)
    args=parser.parse_args()

    v67.main()
    out=args.out.resolve()
    report=json.loads((out/"report_v67.json").read_text(encoding="utf-8"))
    image=base.PEImage(base.ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image)==base.EXPECTED["MSVBVM60.DLL"]

    block=0x6605A1CF
    candidates=prologues(image,block-0x1000,block)
    reaching=[]
    for candidate in candidates:
        cfg=v37.bounded_cfg_listing(
            image,candidate,0x6605A450,stop_at=block,instruction_budget=2048
        )
        if cfg["reached_stop"]:
            reaching.append({
                "entry":base.hx(candidate),
                "cfg_to_block":cfg,
                "full_cfg":v37.bounded_cfg_listing(
                    image,candidate,0x6605A450,instruction_budget=2048
                ),
                "linear_listing":v37.linear_listing(image,candidate,0x6605A450),
                "direct_call_xrefs":base.raw_call_xrefs(image,[candidate]).get(base.hx(candidate),[]),
                "absolute_pointer_refs":base.raw_refs(image,candidate),
            })
    reaching.sort(key=lambda x:int(x["entry"],16),reverse=True)

    init_helper=0x66032876
    helper_cfg=v37.bounded_cfg_listing(
        image,init_helper,0x66032A80,instruction_budget=1536
    )
    helper_hits=[
        row for row in helper_cfg["instructions"]
        if any(token in row["op_str"] for token in ("0x28","0xa0","0x74","0x148"))
    ]

    report["a0_initializer_function_recovery_v68"]={
        "block_6605A1CF":base.hx(block),
        "prologue_candidate_count":len(candidates),
        "reaching_function_candidates":reaching,
        "initializer_helper_66032876":{
            "cfg":helper_cfg,
            "linear_listing":v37.linear_listing(image,init_helper,0x66032A80),
            "direct_call_xrefs":base.raw_call_xrefs(image,[init_helper]).get(base.hx(init_helper),[]),
            "absolute_pointer_refs":base.raw_refs(image,init_helper),
            "field_hits":helper_hits,
        },
        "scope":(
            "Function-entry and receiver-base recovery only. A vtable or class "
            "identity is not inferred from an isolated method address."
        ),
    }
    (out/"report_v68.json").write_text(
        json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8"
    )
    print("P0_A0_INITIALIZER_FUNCTION_V68 "+json.dumps(
        report["a0_initializer_function_recovery_v68"],sort_keys=True
    ))
    print("P0_REPORT_V68 "+str(out/"report_v68.json"))


if __name__=="__main__":
    main()
