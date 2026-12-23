#!/usr/bin/env python3
"""Validate versioned error-flow evidence; does not reconstruct from the uncommitted source dump."""
import argparse,csv,json,pathlib,re
from collections import Counter


def validate_recovered_callee(evidence_dir):
 recovered=evidence_dir.parent/'02_CODIGO_RECUPERADO'/'basSenhaMes.bas'
 raw=recovered.read_bytes()
 lines=raw.decode('cp1252',errors='replace').splitlines()
 call_re=re.compile(r'^\s*loc_([0-9A-F]{8}):.*\bcall\s+0048F4B0h?\b',re.I)
 call_sites=[m.group(1).upper() for line in lines if (m:=call_re.match(line))]
 assert call_sites==['0048A7DB','0048A7FE','0048ADA9','0048B0AC','0048BBD6','0048BED9','0048C807','0048CB0A']
 start=next(i for i,line in enumerate(lines) if re.match(r'^\s*Private Sub Proc_8_4_48F4B0\(\)',line,re.I))
 end=next(i for i in range(start+1,len(lines)) if re.match(r'^\s*End Sub\b',lines[i],re.I))
 body=lines[start:end+1]
 instruction_count=sum(bool(re.match(r'^\s*loc_[0-9A-F]{8}:',line,re.I)) for line in body)
 assert instruction_count==244
 helper_re=re.compile(r'\bcall\s+\[[^\]]+\]\s*;\s*(__vba\w+)',re.I)
 helpers=Counter(m.group(1) for line in body if (m:=helper_re.search(line)))
 expected={
  '__vbaOnError':1,'__vbaVarDup':1,'__vbaStrMove':1,'__vbaVarMove':1,
  '__vbaFreeStr':1,'__vbaFreeVarList':3,'__vbaStrCopy':2,'__vbaFreeStrList':2,
  '__vbaObjSet':2,'__vbaHresultCheckObj':2,'__vbaFreeObjList':2,
  '__vbaResume':2,'__vbaExitProc':1,'__vbaFreeVar':1,
 }
 assert dict(helpers)==expected
 return {
  'status':'PASS_RECOVERED_CALLEE_STATIC_INVENTORY',
  'recovered_listing_path':'decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas',
  'callee':'Proc_8_4_48F4B0',
  'callee_instruction_count':instruction_count,
  'direct_call_sites':call_sites,
  'annotated_iat_helper_call_counts':dict(sorted(helpers.items())),
  'argument_semantics_inferred':False,
  'authorization_values_extracted':False,
  'limits':'Validates the committed recovered disassembly listing only; does not reanalyze the original binary or infer argument semantics.'
}


def validate_shared_opaque_dispatch_calls(evidence_dir):
    """Check only the repeated call/return/branch skeleton in the recovered listing."""
    recovered=evidence_dir.parent/'02_CODIGO_RECUPERADO'/'basSenhaMes.bas'
    lines=recovered.read_bytes().decode('cp1252',errors='replace').splitlines()
    proc_re=re.compile(r"^\s*Private Sub (Proc_8_\d+_[0-9A-F]+)\(\).*?'([0-9A-F]{6,8})",re.I)
    ins_re=re.compile(r"^\s*loc_([0-9A-F]{8}):\s+(.+?)\s*$",re.I)
    procedures=[]
    current=None
    for line in lines:
        pm=proc_re.match(line)
        if pm:
            current={"name":pm.group(1),"entry":pm.group(2).upper().zfill(8),"instructions":[]}
            procedures.append(current)
        if current is not None:
            im=ins_re.match(line)
            if im:
                raw=im.group(2).split(';',1)[0].strip()
                parts=raw.split(None,1)
                current["instructions"].append({
                    "site":im.group(1).upper(),
                    "mnemonic":parts[0].lower(),
                    "operands":parts[1].strip() if len(parts)>1 else ""
                })
            if line.strip() in ("End Sub","End Function"):
                current=None

    expected_sites=["0048CF0D","0048D4BF","0048DB3E","0048F158","0048F5DE","0048FC10","0049005B"]
    rows=[]
    for proc in procedures:
        ins=proc["instructions"]
        calls=[i for i,x in enumerate(ins) if x["mnemonic"]=="call" and re.fullmatch(r"004D89D0h?",x["operands"],re.I)]
        if not calls:
            continue
        assert len(calls)==1, f"expected one 004D89D0 call in {proc['name']}"
        ci=calls[0]
        assert ci>=4
        args=ins[ci-4:ci]
        assert [x["mnemonic"] for x in args]==["lea","push","lea","push"]
        assert args[0]["operands"].startswith(("edx,","eax,","ecx,"))
        assert args[1]["operands"] in ("edx","eax","ecx")
        assert args[2]["operands"].startswith(("edx,","eax,","ecx,"))
        assert args[3]["operands"] in ("edx","eax","ecx")

        after=ins[ci+1:]
        result_index=next((i for i,x in enumerate(after)
            if x["mnemonic"]=="mov" and re.search(r",\s*eax$",x["operands"],re.I)),None)
        assert result_index==0, f"EAX result not stored immediately in {proc['name']}"
        free_index=next((i for i,x in enumerate(after)
            if x["mnemonic"]=="call" and re.search(r"\[004012C8h?\]",x["operands"],re.I)),None)
        assert free_index is not None and free_index>result_index
        assert any(x["mnemonic"]=="push" and re.fullmatch(r"00000002h?",x["operands"],re.I)
            for x in after[result_index+1:free_index])
        assert any(x["mnemonic"]=="add" and re.fullmatch(r"esp,\s*0000000Ch?",x["operands"],re.I)
            for x in after[free_index+1:])

        comparisons=[]
        for i,x in enumerate(after[free_index+1:],start=free_index+1):
            m=re.fullmatch(r"(var_[0-9A-F]+),\s*0000000([345])h?",x["operands"],re.I) if x["mnemonic"]=="cmp" else None
            if m:
                comparisons.append((i,m.group(1).lower(),int(m.group(2))))
                if len(comparisons)==3:
                    break
        assert [x[2] for x in comparisons]==[3,4,5], f"unexpected discriminator sequence in {proc['name']}"
        assert len({x[1] for x in comparisons})==1, f"comparison local differs in {proc['name']}"
        branches=[]
        for index,local,value in comparisons:
            assert index+1<len(after) and after[index+1]["mnemonic"]=="jz"
            branches.append({
                "discriminator":value,
                "compare_site":after[index]["site"],
                "branch_site":after[index+1]["site"],
                "branch_target":after[index+1]["operands"].upper().removesuffix("H")
            })
        last_branch_index=comparisons[-1][0]+1
        default=next((x for x in after[last_branch_index+1:] if x["mnemonic"]=="jmp"),None)
        assert default is not None
        rows.append({
            "procedure":proc["name"],
            "procedure_entry":proc["entry"],
            "call_site":ins[ci]["site"],
            "callee_target":"004D89D0",
            "argument_push_count":2,
            "return_register":"EAX",
            "result_store_site":after[0]["site"],
            "string_cleanup_call_site":after[free_index]["site"],
            "string_cleanup_helper":"__vbaFreeStrList",
            "discriminator_branches":branches,
            "default_jump_site":default["site"],
            "default_jump_target":default["operands"].upper().removesuffix("H")
        })

    rows.sort(key=lambda x:int(x["call_site"],16))
    assert [x["call_site"] for x in rows]==expected_sites
    assert len(rows)==7
    assert all([b["discriminator"] for b in x["discriminator_branches"]]==[3,4,5] for x in rows)

    with (evidence_dir/"procedure-error-flow.csv").open(encoding="utf-8",newline="") as f:
        error_rows={row["entry"]:row for row in csv.DictReader(f)}
    proc_by_entry={proc["entry"]:proc for proc in procedures}
    for row in rows:
        proc=proc_by_entry[row["procedure_entry"]]
        instructions=proc["instructions"]
        address_index={item["site"]:i for i,item in enumerate(instructions)}
        resume_pairs=[
            (site,mode)
            for site,mode in (part.split(":",1) for part in error_rows[row["procedure_entry"]]["resume_sites_and_modes"].split(";"))
        ]
        resume_fe=next(site for site,mode in resume_pairs if mode=="FFFFFFFE")
        resume_ff=next(site for site,mode in resume_pairs if mode=="FFFFFFFF")

        def reaches(start,end):
            if start not in address_index or end not in address_index:
                return False
            pending=[address_index[start]]
            visited=set(pending)
            while pending:
                index=pending.pop()
                if index==address_index[end]:
                    return True
                item=instructions[index]
                successors=[]
                if item["mnemonic"]=="jmp":
                    match=re.fullmatch(r"([0-9A-F]{8})h?",item["operands"],re.I)
                    if match and match.group(1).upper() in address_index:
                        successors.append(address_index[match.group(1).upper()])
                elif item["mnemonic"].startswith("j"):
                    match=re.fullmatch(r"([0-9A-F]{8})h?",item["operands"],re.I)
                    if match and match.group(1).upper() in address_index:
                        successors.append(address_index[match.group(1).upper()])
                    if index+1<len(instructions):
                        successors.append(index+1)
                elif not item["mnemonic"].startswith("ret") and index+1<len(instructions):
                    successors.append(index+1)
                for successor in successors:
                    if successor not in visited:
                        visited.add(successor)
                        pending.append(successor)
            return False

        target_fe=row["discriminator_branches"][1]["branch_target"]
        target_ff=row["discriminator_branches"][2]["branch_target"]
        reachability={
            "discriminator_4_to_FFFFFFFE_resume":reaches(target_fe,resume_fe),
            "discriminator_4_to_FFFFFFFF_resume":reaches(target_fe,resume_ff),
            "discriminator_5_to_FFFFFFFE_resume":reaches(target_ff,resume_fe),
            "discriminator_5_to_FFFFFFFF_resume":reaches(target_ff,resume_ff)
        }
        assert reachability=={
            "discriminator_4_to_FFFFFFFE_resume":True,
            "discriminator_4_to_FFFFFFFF_resume":False,
            "discriminator_5_to_FFFFFFFE_resume":False,
            "discriminator_5_to_FFFFFFFF_resume":True
        }, f"Resume path isolation failed in {row['procedure']}: {reachability}"
        row["resume_path_validation"]={
            "discriminator_4_target":target_fe,
            "resume_FFFFFFFE_call":resume_fe,
            "discriminator_5_target":target_ff,
            "resume_FFFFFFFF_call":resume_ff,
            "direct_cfg_reachability":reachability
        }

    return {
        "status":"PASS_SHARED_OPAQUE_DISPATCH_CALL_SKELETON",
        "call_count":len(rows),
        "callee_target":"004D89D0",
        "procedures":rows,
        "common_shape":{
            "arguments":"two stack-pushed local string addresses; string values are not extracted",
            "return":"EAX stored to a local before string cleanup",
            "cleanup":"__vbaFreeStrList with count 2",
            "control_flow":"same raw discriminator sequence 3, 4, 5; per-procedure branch destinations preserved"
        },
        "semantic_status":"STRUCTURAL_ONLY_CALLEE_AND_DISCRIMINATOR_MEANINGS_UNRESOLVED",
        "authorization_values_extracted":False,
        "credential_logic_reconstructed":False,
        "limits":"Validates the committed recovered disassembly only. It does not identify the callee implementation, decode string contents, infer the meanings of return discriminators, or reproduce the uncommitted low-level dump."
    }


def validate_recordset_receiver_calls(evidence_dir):
    """Verify the same local COM receiver at every recovered Collect/Update call."""
    recovered=evidence_dir.parent/'02_CODIGO_RECUPERADO'/'basSenhaMes.bas'
    lines=recovered.read_bytes().decode('cp1252',errors='replace').splitlines()
    proc_re=re.compile(r"^\s*Private Sub (Proc_8_\d+_[0-9A-F]+)\(\).*?'([0-9A-F]{6,8})",re.I)
    ins_re=re.compile(r"^\s*loc_([0-9A-F]{8}):\s+(.+?)\s*$",re.I)
    current=None
    procedures=[]
    for line in lines:
        pm=proc_re.match(line)
        if pm:
            current={"name":pm.group(1),"entry":pm.group(2).upper().zfill(8),"instructions":[]}
            procedures.append(current)
        if current is not None:
            im=ins_re.match(line)
            if im:
                raw,_,comment=im.group(2).partition(";")
                parts=raw.strip().split(None,1)
                current["instructions"].append({
                    "site":im.group(1).upper(),
                    "mnemonic":parts[0].lower(),
                    "operands":parts[1].strip() if len(parts)>1 else "",
                    "comment":comment.strip()
                })
            if line.strip() in ("End Sub","End Function"):
                current=None

    main=next(proc for proc in procedures if proc["entry"]=="00489B40")
    instructions=main["instructions"]
    by_site={row["site"]:i for i,row in enumerate(instructions)}
    collect_sites=[
        "0048AA91","0048ACF2","0048AFDC","0048B2DF",
        "0048B8BE","0048BB1F","0048BE09","0048C10C",
        "0048C4EF","0048C750","0048CA3A","0048CD3D"
    ]
    update_sites=["0048B406","0048C233","0048CE64"]
    results=[]

    for site,expected_slot,kind in (
        *((site,0x100,"Collect") for site in collect_sites),
        *((site,0xAC,"Update") for site in update_sites)
    ):
        assert site in by_site, f"missing {kind} callsite {site}"
        index=by_site[site]
        call=instructions[index]
        prior=instructions[index-4:index]
        assert len(prior)==4
        first=re.fullmatch(r"([a-z]+),\s*var_19C",prior[0]["operands"],re.I)
        second=re.fullmatch(r"([a-z]+),\s*\[([a-z]+)\]",prior[1]["operands"],re.I)
        third=re.fullmatch(r"([a-z]+),\s*var_19C",prior[2]["operands"],re.I)
        fourth=re.fullmatch(r"([a-z]+)",prior[3]["operands"],re.I)
        slot=re.fullmatch(r"\[([a-z]+)\+([0-9A-F]+)h\]",call["operands"],re.I)
        assert prior[0]["mnemonic"]=="mov" and first
        assert prior[1]["mnemonic"]=="mov" and second and second.group(2).lower()==first.group(1).lower()
        assert prior[2]["mnemonic"]=="mov" and third
        assert prior[3]["mnemonic"]=="push" and fourth and fourth.group(1).lower()==third.group(1).lower()
        assert call["mnemonic"]=="call" and slot
        assert slot.group(1).lower()==second.group(1).lower()
        assert int(slot.group(2),16)==expected_slot
        hresult=next((row for row in instructions[index+1:index+20]
            if row["mnemonic"]=="call" and "__vbaHresultCheckObj" in row["comment"]),None)
        assert hresult is not None, f"missing HRESULT check after {kind} {site}"
        results.append({
            "kind":kind,
            "call_site":site,
            "receiver_local":"var_19C",
            "vtable_slot":f"{expected_slot:04X}",
            "receiver_load_site":prior[1]["site"],
            "receiver_push_site":prior[3]["site"],
            "hresult_check_site":hresult["site"]
        })

    assert len([row for row in results if row["kind"]=="Collect"])==12
    assert len([row for row in results if row["kind"]=="Update"])==3
    assert {row["receiver_local"] for row in results}=={"var_19C"}
    assert {row["vtable_slot"] for row in results if row["kind"]=="Collect"}=={"0100"}
    assert {row["vtable_slot"] for row in results if row["kind"]=="Update"}=={"00AC"}
    return {
        "status":"PASS_SHARED_RECORDSET_RECEIVER_CALLS",
        "collect_call_count":12,
        "collect_vtable_slot":"0100",
        "update_call_count":3,
        "update_vtable_slot":"00AC",
        "shared_receiver_local":"var_19C",
        "same_static_receiver_local_across_all_15_calls":True,
        "call_sites":results,
        "limits":"Proves the same recovered local receiver and vtable slots in the committed listing. It does not independently establish runtime COM identity or decode any Variant/field payload."
    }


def validate_proc_8_4_call_abi(evidence_dir):
    """Check the repeated stack-address argument shape at the eight direct callers."""
    recovered=evidence_dir.parent/'02_CODIGO_RECUPERADO'/'basSenhaMes.bas'
    lines=recovered.read_bytes().decode('cp1252',errors='replace').splitlines()
    proc_re=re.compile(r"^\s*Private Sub (Proc_8_\d+_[0-9A-F]+)\(\).*?'([0-9A-F]{6,8})",re.I)
    ins_re=re.compile(r"^\s*loc_([0-9A-F]{8}):\s+(.+?)\s*$",re.I)
    current=None
    procedures=[]
    for line in lines:
        pm=proc_re.match(line)
        if pm:
            current={"name":pm.group(1),"entry":pm.group(2).upper().zfill(8),"instructions":[]}
            procedures.append(current)
        if current is not None:
            im=ins_re.match(line)
            if im:
                raw=im.group(2).split(";",1)[0].strip()
                parts=raw.split(None,1)
                current["instructions"].append({
                    "site":im.group(1).upper(),
                    "mnemonic":parts[0].lower(),
                    "operands":parts[1].strip() if len(parts)>1 else ""
                })
            if line.strip() in ("End Sub","End Function"):
                current=None

    main=next(proc for proc in procedures if proc["entry"]=="00489B40")
    instructions=main["instructions"]
    by_site={row["site"]:i for i,row in enumerate(instructions)}
    call_sites=["0048A7DB","0048A7FE","0048ADA9","0048B0AC","0048BBD6","0048BED9","0048C807","0048CB0A"]
    results=[]
    for site in call_sites:
        assert site in by_site, f"missing Proc_8_4_48F4B0 caller {site}"
        index=by_site[site]
        assert instructions[index]["mnemonic"]=="call"
        assert re.fullmatch(r"0048F4B0h?",instructions[index]["operands"],re.I)
        args=instructions[index-6:index]
        assert len(args)==6
        assert [row["mnemonic"] for row in args]==["lea","push","lea","push","lea","push"]
        for pair in range(0,6,2):
            source=re.fullmatch(r"([a-z]+),\s*(var_[0-9A-F]+)",args[pair]["operands"],re.I)
            pushed=re.fullmatch(r"([a-z]+)",args[pair+1]["operands"],re.I)
            assert source and pushed and source.group(1).lower()==pushed.group(1).lower()
        results.append({
            "call_site":site,
            "target":"0048F4B0",
            "stack_argument_count":3,
            "argument_form":"three addresses of caller-local slots",
            "argument_values_decoded":False
        })
    return {
        "status":"PASS_PROC_8_4_CALL_ABI_SHAPE",
        "callee":"Proc_8_4_48F4B0",
        "direct_caller_count":len(results),
        "caller_sites":results,
        "common_stack_shape":"three caller-local addresses pushed right-to-left",
        "semantic_status":"STRUCTURAL_ONLY_ARGUMENT_TYPES_AND_MEANINGS_UNRESOLVED",
        "authorization_values_extracted":False,
        "limits":"Validates the recovered listing call-site shape only; it does not decode argument contents or infer the helper's business purpose."
    }

def main():
 ap=argparse.ArgumentParser(); ap.add_argument('--evidence-dir',required=True,type=pathlib.Path); ap.add_argument('--out',required=True,type=pathlib.Path); a=ap.parse_args()
 summary=json.loads((a.evidence_dir/'error-flow-summary.json').read_text(encoding='utf-8'))
 with (a.evidence_dir/'procedure-error-flow.csv').open(encoding='utf-8',newline='') as f: rows=list(csv.DictReader(f))
 assert summary['status']=='PASS_BASSENHAMES_ERROR_FLOW_STRUCTURE'
 assert summary['semantic_status']=='STRUCTURAL_ONLY_NO_AUTHORIZATION_OR_VARIANT_VALUES'
 assert summary['source']['size']==353773 and summary['source']['sha256']=='92caed55e8045fa91b78a396617c31eb873f6d4ca52839caf03d56f2942a12be'
 assert len(rows)==summary['procedure_count']==7
 assert all(int(r['onerror_registration_count'])==1 and int(r['resume_call_count'])==2 for r in rows)
 assert sum(int(r['hresult_check_count']) for r in rows)==summary['total_hresult_checks']==79
 assert sum(int(r['vba_end_count']) for r in rows)==summary['total_vba_end_calls']==1
 assert summary['total_resume_calls']==14 and summary['total_onerror_registrations']==7
 assert summary['total_exception_handler_registrations']==7
 assert summary['shared_exception_handler_targets']==['0040C696']
 assert summary['shared_onerror_iat_slots']==['004010F8']
 assert summary['shared_resume_iat_slots']==['0040107C']
 assert all(int(r['exception_handler_registration_count'])==1 and r['exception_handler_targets']=='0040C696' for r in rows)
 assert all(r['onerror_iat_slots']=='004010F8' and r['resume_iat_slots']=='0040107C;0040107C' for r in rows)
 assert summary['main_proc0']['exception_handler_sites']=='00489B46'
 assert summary['main_proc0']['onerror_iat_slots']=='004010F8'
 assert summary['main_proc0']['resume_iat_slots']=='0040107C;0040107C'
 assert summary['main_proc0']['resume_sites_and_modes']=='0048D0E0:FFFFFFFE;0048D0F1:FFFFFFFF'
 flow=summary['main_control_flow_slice']
 assert flow['opaque_callee_call_site']=='0048CF0D' and flow['opaque_callee_target']=='004D89D0'
 assert flow['return_value_storage_chain']==['0048CF12: var_1A0 = EAX','0048CF2B: EAX = var_1A0','0048CF31: var_2D0 = EAX']
 assert [(x['compare_site'],x['branch_site'],x['branch_target']) for x in flow['branch_discriminators']]==[('0048CF37','0048CF3E','0048CF64'),('0048CF40','0048CF47','0048D0D7'),('0048CF4D','0048CF54','0048D0E8')]
 assert [(x['push_site'],x['opaque_mode'],x['resume_call']) for x in flow['resume_paths']]==[('0048D0DE','FFFFFFFE','0048D0E0'),('0048D0EF','FFFFFFFF','0048D0F1')]
 assert flow['default_exit_jump']=='0048D0F7'
 recovered_callee=validate_recovered_callee(a.evidence_dir)
 shared_dispatch=validate_shared_opaque_dispatch_calls(a.evidence_dir)
 recordset_receiver=validate_recordset_receiver_calls(a.evidence_dir)
 proc_8_4_abi=validate_proc_8_4_call_abi(a.evidence_dir)
 report={'status':'PASS_VERSIONED_ERROR_FLOW_EVIDENCE_INTEGRITY','recovered_callee':recovered_callee,'shared_opaque_dispatch':shared_dispatch,'recordset_receiver':recordset_receiver,'proc_8_4_call_abi':proc_8_4_abi,'source_reanalysis_performed':False,'procedure_rows':len(rows),'exception_handler_registrations':7,'shared_exception_handler_targets':['0040C696'],'onerror_registrations':7,'shared_onerror_iat_slots':['004010F8'],'resume_calls':14,'shared_resume_iat_slots':['0040107C'],'hresult_checks':79,'vba_end_calls':1,'source_sha256':summary['source']['sha256'],'limits':'Validates committed evidence only; original low-level source dump is not in the repository and this job does not reproduce the source analysis.'}
 a.out.mkdir(parents=True,exist_ok=False); (a.out/'validation.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8'); print(json.dumps(report,indent=2))
if __name__=='__main__': main()
