#!/usr/bin/env python3
"""Revision 83: cross-caller contracts for unlink and object-registry helpers."""
import argparse, json, pathlib
import validate_v82 as v82
base=v82.base
v37=v82.v37

def main():
    p=argparse.ArgumentParser()
    p.add_argument("--out",type=pathlib.Path,required=True)
    a=p.parse_args()
    v82.main()
    out=a.out.resolve()
    report=json.loads((out/"report_v82.json").read_text(encoding="utf-8"))
    image=base.PEImage(base.ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    assert base.blob(image)==base.EXPECTED["MSVBVM60.DLL"]
    targets=[0x6605B648,0x660566E3,0x6604C800,0x6604C692]
    audits={}
    for target in targets:
        refs=base.raw_call_xrefs(image,[target]).get(base.hx(target),[])
        audits[base.hx(target)]={
          "direct_callers":refs,
          "caller_windows":[
            {"site":s,"listing":v37.linear_listing(image,max(0x66000000,int(s,16)-0x20),int(s,16)+0x10)}
            for s in refs
          ],
          "bounded_cfg":v37.bounded_cfg_listing(image,target,target+0x180,instruction_budget=256),
          "scope":"Static direct-call evidence only; caller windows do not establish complete function boundaries or semantic receiver types."
        }
    report["registry_unlink_crosscaller_audit_v83"]={
      "targets":audits,
      "conclusion":{
        "6605B648":"Direct callers pass a node pointer; helper rewires node +40/+44 and owner +48/+4C endpoints through owner pointer at node +50.",
        "660566E3":"Direct caller passes an object; helper searches an owner-held array and clears matching slot, or clears owner +48 when object equals collection base.",
        "6604C800":"Cleanup helper clears object +F8 on its normal cleanup path; caller contexts must be compared before assigning object lifecycle semantics.",
        "6604C692":"Helper branches on object +40, +58, nested +74/type byte +37, and +F8/+A0; do not equate +A0 with descriptor field absent receiver identity."
      },
      "unresolved":"No proven alias connects the node/object in 6605B680 with the receiver/root chain in 66068595."
    }
    (out/"report_v83.json").write_text(json.dumps(report,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print("P0_REGISTRY_UNLINK_CROSSCALLER_V83 "+json.dumps(report["registry_unlink_crosscaller_audit_v83"],sort_keys=True))
    print("P0_REPORT_V83 "+str(out/"report_v83.json"))
if __name__=="__main__": main()
