#!/usr/bin/env python3
"""Static TLS allocation, local field provenance and wrapper CFG audit."""
import argparse
import json
import pathlib
import struct
import sys

import capstone as cs
from capstone.x86_const import X86_OP_MEM, X86_OP_IMM, X86_REG_INVALID

ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage, blob, require, own, import_at
from review import raw_rel32, rd32

def hx(v):
    return f"{v:08X}"

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--out", required=True, type=pathlib.Path)
    a = p.parse_args()
    out = a.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(), "fresh external output")
    out.mkdir(parents=True)
    rt = PEImage(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    require(blob(rt) == "794c35890febf980e4d86402a72bb58d83139110", "original blob")
    md = cs.Cs(cs.CS_ARCH_X86, cs.CS_MODE_32)
    md.detail = True
    def direct(site, target):
        b = rt.read_raw(site, 5)
        require(b[0] == 0xe8 and (site+5+struct.unpack_from("<i", b, 1)[0]) & 0xffffffff == target, "edge "+hx(site))
    for site, target in [(0x66093AB4,0x660729C0),(0x66072E1C,0x66072CD6),
                         (0x660036AB,0x660037A6),(0x66072A01,0x660036F0),
                         (0x66072D0A,0x660036F0),(0x66072A50,0x66003810),
                         (0x66072D5D,0x66003810)]:
        direct(site,target)
    require(import_at(rt,0x660010D0) == ("kernel32.dll","HeapAlloc"), "HeapAlloc IAT")
    require(rt.read_raw(0x660037FA,3) == bytes.fromhex("89462c"), "field write")
    require(rt.read_raw(0x6600589E,3) == bytes.fromhex("8b402c"), "field read")
    specs = {
        "initializer": (0x660037A6, [(0x660037A6,0x66003810),(0x6601E684,0x6601E704)]),
        "startup": (0x66003634, [(0x66003634,0x660036F0),(0x6601E9DB,0x6601EA80)]),
        "wrapper_a": (0x660729C0, [(0x660729C0,0x66072A6D)]),
        "wrapper_b": (0x66072CD6, [(0x66072CD6,0x66072DC0)]),
        "helper_a": (0x660724AD, [(0x660724AD,0x66072513)]),
        "helper_b": (0x660723CA, [(0x660723CA,0x660724AD)]),
        "getter_existing": (0x660034EB, [(0x660034EB,0x6600352C),(0x6601EB7A,0x6601EBB0)]),
        "cleanup_a": (0x6600EDD0, [(0x6600EDD0,0x6600EE63),(0x6601EB83,0x6601EC30)]),
        "cleanup_b": (0x6600EE63, [(0x6600EE63,0x6600EF63),(0x6601E68B,0x6601E790)]),
        "factory": (0x6606E3BC, [(0x6606E3BC,0x6606E544)]),
        "accessor": (0x6606E544, [(0x6606E544,0x6606E581)]),
        "accessor_followup": (0x6606E581, [(0x6606E581,0x6606E681)]),
        "accessor_fallback": (0x66044F4B, [(0x66044F4B,0x66045180)]),
        "reader": (0x66005887, [(0x66005887,0x660058C0)]),
        "setter": (0x66003810, [(0x66003810,0x6600384E)]),
    }
    def fmt(va, raw):
        i = next(md.disasm(bytes.fromhex(raw), va))
        imp = None
        if i.group(cs.CS_GRP_CALL) and i.operands and i.operands[0].type == X86_OP_MEM:
            m = i.operands[0].mem
            if m.base == X86_REG_INVALID and m.index == X86_REG_INVALID:
                try:
                    imp = list(import_at(rt,m.disp & 0xffffffff))
                except (ValueError,struct.error):
                    pass
        fields = [{"operand":j,"base":i.reg_name(o.mem.base),"index":i.reg_name(o.mem.index),
                   "displacement":o.mem.disp,"access":o.access}
                  for j,o in enumerate(i.operands) if o.type == X86_OP_MEM and o.mem.disp in (0x2c,0x30,0xebc)]
        return dict(va=hx(va),bytes=raw,instruction=i.mnemonic+" "+i.op_str,imported_call=imp,fields=fields)
    flows = {}
    for name,(entry,ranges) in specs.items():
        f = own.structural_cfg(rt,entry,ranges,budget=1024)
        flows[name] = dict(instructions=[fmt(va,b) for va,b in sorted(f["instructions"].items())],
                           edges=[[hx(x),hx(y)] for x,y in f["edges"]],
                           stops=[[hx(x),y] for x,y in f["stops"]],
                           returns=[hx(x) for x in f["returns"]],calls=f["calls"],
                           budget_exhausted=f["budget_exhausted"])
    require(not flows["initializer"]["stops"], "initializer regression")
    require(any(x["va"]=="660037CF" and x["imported_call"]==["kernel32.dll","HeapAlloc"] for x in flows["initializer"]["instructions"]), "allocation")
    # Reader and incoming caller sites are known instruction boundaries, not presumed function entries.
    windows = {}
    for name,start,end in [("reader_suffix",0x66005887,0x660058B0),
                           ("incoming_a",0x66093AB4,0x66093AE4),
                           ("incoming_b",0x66072E1C,0x66072E4C),
                           ("accessor_caller_suffix",0x6604B0C1,0x6604B105),
                           ("startup_reader_suffix",0x660035FF,0x66003634)]:
        windows[name] = [fmt(i.address,bytes(i.bytes).hex()) for i in md.disasm(rt.read_raw(start,end-start),start)]
    targets = ["660037A6","66003810","660729C0","66072CD6","66005887","660724AD","660723CA","660034EB"]
    refs = raw_rel32(rt,targets)
    summary = dict(status="PASS_BOUNDED_TLS_ALLOCATION_AUDIT",source_blob=blob(rt),
                   flows={n:dict(instructions=len(f["instructions"]),edges=len(f["edges"]),stops=f["stops"],returns=f["returns"],budget_exhausted=f["budget_exhausted"]) for n,f in flows.items()},
                   raw_rel32_candidates=refs,local_field_accesses={n:[x for x in f["instructions"] if x["fields"]] for n,f in flows.items()},
                   actual_com_receiver_proven=False,actual_context_alias_proven=False,
                   methodlinks_base_proven=False,descriptor_stream_producer_proven=False,dsx_pending=23)
    # Classify raw rel32 opcodes and immediate successor instructions. No caller
    # boundary / alias proof is inferred from a candidate or a suffix decode.
    reader_candidates = []
    for site_hex in refs["66005887"]:
        site = int(site_hex,16)
        raw = rt.read_raw(site,5)
        require(raw[0] in (0xe8,0xe9), "raw candidate opcode")
        tail = [fmt(i.address,bytes(i.bytes).hex()) for i in md.disasm(rt.read_raw(site+5,20),site+5)]
        reader_candidates.append(dict(site=site_hex,opcode="CALL" if raw[0]==0xe8 else "JMP",
                                      suffix=tail[:4],boundary_proven=False))
    # Independent code-root candidates: exact rel32 targets in executable
    # sections whose first bytes are a conventional EBP frame prologue.
    # Neither raw source encodings nor prologues certify function ownership.
    from bisect import bisect_right
    from collections import defaultdict
    roots = defaultdict(list)
    pe = struct.unpack_from("<I", rt.data, 60)[0]
    sec = pe + 24 + struct.unpack_from("<H", rt.data, pe+20)[0]
    executable = []
    for idx in range(struct.unpack_from("<H",rt.data,pe+6)[0]):
        off = sec+40*idx
        rva,n,raw_off = struct.unpack_from("<III",rt.data,off+12)
        flags = struct.unpack_from("<I",rt.data,off+36)[0]
        if flags & 0x20000000:
            executable.append((rt.base+rva,rt.data[raw_off:raw_off+n]))
    for base,raw in executable:
        pos=0
        while (j:=raw.find(b"\xe8",pos)) >= 0:
            pos=j+1
            if j+5>len(raw): continue
            target=(base+j+5+struct.unpack_from("<i",raw,j+1)[0]) & 0xffffffff
            if base<=target<=base+len(raw)-3 and raw[target-base:target-base+3]==b"\x55\x8b\xec":
                roots[target].append(base+j)
    sorted_roots=sorted(roots)
    cached={}
    proven_roots={name:int(spec[0]) for name,spec in specs.items()}
    root_reports=[]
    for row in reader_candidates:
        site=int(row["site"],16)
        hits=[]
        for name,f in flows.items():
            if any(c["va"]==site and c["target"]==0x66005887 for c in f["calls"]):
                hits.append(dict(root=hx(proven_roots[name]),kind="existing_review_root",name=name))
        end=bisect_right(sorted_roots,site)
        for entry in reversed(sorted_roots[max(0,end-6):end]):
            if site-entry>4096: continue
            if entry not in cached:
                f=own.structural_cfg(rt,entry,[(entry,entry+4096)],budget=1500)
                cached[entry]=f
            f=cached[entry]
            if any(c["va"]==site and c["target"]==0x66005887 for c in f["calls"]):
                hits.append(dict(root=hx(entry),kind="raw_rel32_target_ebp_prologue_candidate",
                                 incoming_raw_refs=len(roots[entry]),stops=len(f["stops"]),
                                 budget_exhausted=f["budget_exhausted"]))
        row["rooted_observations"]=hits
        row["structural_candidate_reached"]=bool(hits)
        row["boundary_proven"]=any(h["kind"]=="existing_review_root" for h in hits)
    summary["reader_root_review"] = dict(raw_sites=len(reader_candidates),
        reached_from_reviewed_roots=sum(x["boundary_proven"] for x in reader_candidates),
        reached_from_candidate_roots=sum(x["structural_candidate_reached"] for x in reader_candidates),
        no_root_hit=sum(not x["structural_candidate_reached"] for x in reader_candidates),
        candidate_root_count=len(cached),owner_identity_proven=False,
        scope="bounded direct CFG from reviewed or raw rel32/prologue candidate roots")
    direct(0x6606E551,0x66005887)
    direct(0x6604B0C1,0x6606E544)
    require(rt.read_raw(0x6606E525,6)==bytes.fromhex("8981bc0e0000"),"factory EBC write")
    require(rt.read_raw(0x6606E55D,6)==bytes.fromhex("8b80bc0e0000"),"accessor EBC read")
    summary["ebc_bridge"] = dict(factory_writer="6606E525",accessor_reader="6606E55D",
        accessor_reader_call="6606E551",accessor_incoming_call="6604B0C1",
        payload_bytes=0xEC0,field_end=0xEBC+4,field_fits_payload=True,
        actual_context_alias_proven=False,actual_receiver_proven=False)
    # Targeted owner search, including frame-less functions: raw call target
    # and aligned pointer-cell candidates within 512 bytes of the accessor caller.
    target_site=0x6604B0C1
    owner_seeds=defaultdict(set)
    for base,raw in executable:
        pos=0
        while (j:=raw.find(b"\xe8",pos)) >= 0:
            pos=j+1
            if j+5>len(raw): continue
            dest=(base+j+5+struct.unpack_from("<i",raw,j+1)[0]) & 0xffffffff
            if target_site-512<=dest<=target_site:
                owner_seeds[dest].add("raw_call_target")
    for rva,n,off in rt.raw_sections:
        raw=rt.data[off:off+n]
        for j in range((-rva)%4,len(raw)-3,4):
            dest=struct.unpack_from("<I",raw,j)[0]
            if target_site-512<=dest<=target_site:
                owner_seeds[dest].add("aligned_pointer_cell")
    owner_hits=[]
    for entry,origins in sorted(owner_seeds.items()):
        f=own.structural_cfg(rt,entry,[(entry,entry+2048)],budget=1024)
        if not any(c["va"]==target_site and c["target"]==0x6606E544 for c in f["calls"]): continue
        listing=[fmt(v,b) for v,b in sorted(f["instructions"].items())]
        owner_hits.append(dict(entry=hx(entry),origins=sorted(origins),instructions=len(listing),
                               edges=len(f["edges"]),stops=[[hx(x),y] for x,y in f["stops"]],
                               budget_exhausted=f["budget_exhausted"],listing=listing))
    summary["accessor_owner_candidates"] = dict(seeds=len(owner_seeds),
        hits=[{k:v for k,v in h.items() if k!="listing"} for h in owner_hits],
        actual_owner_proven=False)
    (out/"accessor_owner_candidates.json").write_text(json.dumps(owner_hits,indent=2)+"\n")
    for h in owner_hits:
        for row in h["listing"]:
            print("owner_candidate_"+h["entry"],json.dumps(row,separators=(",",":")))
    summary["factory_and_followup_raw_refs"] = raw_rel32(rt,["6606E3BC","6606E544","6606E581","66044F4B"])
    import uuid
    summary["factory_guid_cells"] = {hx(va):str(uuid.UUID(bytes_le=rt.read_raw(va,16))) for va in (0x660307C0,0x6601A0F0)}
    # Record exact pointer cells, not merely a matching value. Adjacent words
    # are context only and do not by themselves identify a vtable or installer.
    pointer_cells=[]
    pointer_bytes=struct.pack("<I",0x6604B0AA)
    for rva,n,off in rt.raw_sections:
        raw=rt.data[off:off+n]
        for j in range((-rva)%4,len(raw)-3,4):
            if raw[j:j+4]!=pointer_bytes: continue
            cell=rt.base+rva+j
            neighbors=[dict(va=hx(rt.base+rva+k),value=hx(struct.unpack_from("<I",raw,k)[0]))
                       for k in range(max(0,j-16),min(len(raw)-3,j+20),4)]
            pointer_cells.append(dict(cell=hx(cell),neighbors=neighbors))
    require(pointer_cells,"owner pointer cells")
    summary["accessor_owner_pointer_cells"]=pointer_cells
    # A raw factory call candidate is revalidated as a direct instruction
    # encoding; search bounded possible owner roots independently.
    direct(0x66068F65,0x6606E3BC)
    all_call_targets=defaultdict(list)
    for base,raw in executable:
        pos=0
        while (j:=raw.find(b"\xe8",pos))>=0:
            pos=j+1
            if j+5>len(raw): continue
            dest=(base+j+5+struct.unpack_from("<i",raw,j+1)[0])&0xffffffff
            if base<=dest<base+len(raw):
                all_call_targets[dest].append(base+j)
    all_aligned_targets=defaultdict(list)
    for rva,n,off in rt.raw_sections:
        raw=rt.data[off:off+n]
        for j in range((-rva)%4,len(raw)-3,4):
            dest=struct.unpack_from("<I",raw,j)[0]
            if any(base<=dest<base+len(data) for base,data in executable):
                all_aligned_targets[dest].append(rt.base+rva+j)
    union=sorted(set(all_call_targets)|set(all_aligned_targets))
    extra_cache={}
    def candidate_hits(site,dest,max_distance=2048,limit=12):
        hits=[]
        end=bisect_right(union,site)
        for entry in reversed(union[max(0,end-limit):end]):
            if entry==site or site-entry>max_distance: continue
            if entry not in extra_cache:
                extra_cache[entry]=own.structural_cfg(rt,entry,[(entry,entry+4096)],budget=1500)
            f=extra_cache[entry]
            if any(c["va"]==site and c["target"]==dest for c in f["calls"]):
                hits.append(dict(entry=hx(entry),incoming_raw_calls=len(all_call_targets[entry]),
                    aligned_pointer_cells=[hx(v) for v in all_aligned_targets[entry]],
                    instructions=len(f["instructions"]),edges=len(f["edges"]),
                    stops=[[hx(v),reason] for v,reason in f["stops"]],
                    budget_exhausted=f["budget_exhausted"]))
        return hits
    factory_owners=candidate_hits(0x66068F65,0x6606E3BC,4096,24)
    for h in factory_owners:
        f=extra_cache[int(h["entry"],16)]
        for va,b in sorted(f["instructions"].items()):
            if abs(va-0x66068F65)<=80:
                print("factory_owner_"+h["entry"],json.dumps(fmt(va,b),separators=(",",":")))
    residual=[r for r in reader_candidates if not r["structural_candidate_reached"]]
    for row in residual:
        row["expanded_root_observations"]=candidate_hits(int(row["site"],16),0x66005887)
    recovered=sum(bool(r["expanded_root_observations"]) for r in residual)
    summary["expanded_reader_roots"]=dict(previously_unreached=len(residual),
        new_candidate_hits=recovered,remaining_no_hit=len(residual)-recovered,
        additional_roots_examined=len(extra_cache),actual_owner_proven=False)
    summary["factory_caller_review"]=dict(site="66068F65",target="6606E3BC",
        owner_candidates=factory_owners,actual_owner_proven=False)
    # Cross-check the previous association audit, rather than treating the
    # already known type-20 path as a newly recovered runtime observation.
    assoc=json.loads((ROOT/"decompiler/36_P0_ASSOCIATION_FACTORY/evidence.json").read_text())
    for addr in ("66068EFE","660099B4","6604DE99"):
        if addr in assoc["rt_locks"]:
            data=bytes.fromhex(assoc["rt_locks"][addr])
            require(rt.read_raw(int(addr,16),len(data))==data,"association lock "+addr)
    for site,target in [(0x66068E7B,0x66068EFE),(0x66068F27,0x660099B4),
                        (0x6601BAA7,0x6604DE99),(0x6604DE9C,0x66009A5E)]:
        direct(site,target)
    assoc_flows={}
    for name in ("host_creation","nonnull_allocator","type20_constructor","type20_init"):
        ranges=assoc["ranges"][name]
        f=own.structural_cfg(rt,ranges[0][0],ranges,budget=2048)
        assoc_flows[name]=dict(entry=hx(f["entry"]),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            budget_exhausted=f["budget_exhausted"])
    summary["association_revalidation"]=dict(cfg=assoc_flows,host_caller="66068E7B",
        descriptor_call="66068F27",type20_constructor="6604DE99",
        type20_main_table="66028A80",type20_secondary_table="660289D0",
        conditional_static_path=True,actual_receiver_proven=False)
    # Determine the contiguous run of executable pointer cells around the
    # confirmed cell. A run is not itself a vtable boundary.
    def is_exec(v):
        return any(b<=v<b+len(raw) for b,raw in executable)
    anchor=0x660288FC
    require(rd32(rt,anchor)==0x6604B0AA,"owner cell")
    lo=hi=anchor
    for _ in range(256):
        if not is_exec(rd32(rt,lo-4)): break
        lo-=4
    for _ in range(256):
        if not is_exec(rd32(rt,hi+4)): break
        hi+=4
    table_values={v:rd32(rt,v) for v in range(lo,hi+4,4)}
    # Identify exact immediate instruction encodings with an absolute pointer
    # in the contiguous run. Try bounded backwards decode at each raw reference.
    # Only direct MOV mem,imm can be a store; MOV reg,imm needs later def-use.
    refs_to_run=defaultdict(list)
    for base,raw in executable:
        for offset in range(len(raw)-3):
            val=struct.unpack_from("<I",raw,offset)[0]
            if val not in table_values: continue
            site=base+offset
            for start in range(max(base,site-8),site):
                window=raw[start-base:start-base+15]
                i=next(md.disasm(window,start,count=1),None)
                if i is None or i.mnemonic!="mov" or len(i.operands)!=2: continue
                if i.operands[1].type!=X86_OP_IMM or i.imm_size!=4 or i.address+i.imm_offset!=site: continue
                if (i.operands[1].imm&0xffffffff)!=val: continue
                dest=i.operands[0]
                kind="direct_memory_store" if dest.type==X86_OP_MEM else "register_load"
                refs_to_run[val].append(dict(site=hx(start),imm_site=hx(site),kind=kind,
                    instruction=i.mnemonic+" "+i.op_str,bytes=bytes(i.bytes).hex(),
                    base_reg=i.reg_name(dest.mem.base) if dest.type==X86_OP_MEM else None,
                    displacement=dest.mem.disp if dest.type==X86_OP_MEM else None))
    # Corroborate memory stores from bounded direct CFGs starting at raw call
    # or aligned pointer seeds. Keep candidate roots distinct from proven ABI.
    def roots_for_instruction(site,expected):
        hits=[]
        end=bisect_right(union,site)
        for entry in reversed(union[max(0,end-32):end]):
            if site-entry>2048: continue
            if entry not in extra_cache:
                extra_cache[entry]=own.structural_cfg(rt,entry,[(entry,entry+4096)],budget=1500)
            f=extra_cache[entry]
            if f["instructions"].get(site)==expected:
                hits.append(dict(root=hx(entry),instructions=len(f["instructions"]),
                    stops=[[hx(a),b] for a,b in f["stops"]],
                    incoming_raw_calls=len(all_call_targets[entry]),
                    aligned_pointer_cells=[hx(v) for v in all_aligned_targets[entry]]))
        return hits
    table_refs=[]
    for base,rr in sorted(refs_to_run.items()):
        for row in rr:
            row["candidate_roots"]=roots_for_instruction(int(row["site"],16),row["bytes"])
            row["base_candidate"]=hx(base)
            row["slot_for_anchor"]=anchor-base if base<=anchor else None
            table_refs.append(row)
    summary["owner_table_review"]=dict(anchor=hx(anchor),target=hx(table_values[anchor]),
        pointer_run_start=hx(lo),pointer_run_end=hx(hi),pointer_cells=len(table_values),
        direct_store_candidates=[r for r in table_refs if r["kind"]=="direct_memory_store"],
        register_load_candidates=[r for r in table_refs if r["kind"]=="register_load"],
        installed_base_runtime_proven=False)
    (out/"owner_table.json").write_text(json.dumps(dict(cells={hx(k):hx(v) for k,v in table_values.items()},
        references=table_refs),indent=2)+"\n")
    # Broader bounded search only for the previously unclassified candidates.
    last=[r for r in residual if not r["expanded_root_observations"]]
    for row in last:
        row["third_root_observations"]=candidate_hits(int(row["site"],16),0x66005887,8192,48)
    third=sum(bool(r["third_root_observations"]) for r in last)
    summary["third_reader_review"]=dict(previously_unreached=len(last),new_candidate_hits=third,
        remaining_no_hit=len(last)-third,total_reached=len(reader_candidates)-len(last)+third,
        actual_owner_proven=False)
    # Pin the observed installers and inspect the full rooted constructor.
    stores=[(0x6604A275,"c706a0880266"),(0x6604A27B,"c7460490880266"),
        (0x6604A282,"c7460c80880266"),(0x6604A289,"c7461070880266"),
        (0x6604A290,"c7461458880266")]
    ctor=own.structural_cfg(rt,0x6604A263,[(0x6604A263,0x6604A330)],budget=256)
    for site,expected in stores:
        require(ctor["instructions"].get(site)==expected,"rooted installer "+hx(site))
    require(0x660288A0+0x5C==anchor,"slot arithmetic")
    constructor_refs=raw_rel32(rt,["6604A263"])
    constructor_owners=[]
    for ss in constructor_refs["6604A263"]:
        site=int(ss,16)
        hit=candidate_hits(site,0x6604A263,8192,48)
        descriptor_hit=[]
        for name in ("host_creation","nonnull_allocator","type20_constructor","type20_init"):
            ranges=assoc["ranges"][name]
            f=own.structural_cfg(rt,ranges[0][0],ranges,budget=2048)
            if any(c["va"]==site and c["target"]==0x6604A263 for c in f["calls"]):
                descriptor_hit.append(name)
                for v,b in sorted(f["instructions"].items()):
                    if abs(v-site)<100:
                        print("descriptor_ctor_caller_"+name,json.dumps(fmt(v,b),separators=(",",":")))
        for h in hit:
            f=extra_cache[int(h["entry"],16)]
            for v,b in sorted(f["instructions"].items()):
                if abs(v-site)<100:
                    print("ctor_owner_"+h["entry"],json.dumps(fmt(v,b),separators=(",",":")))
        constructor_owners.append(dict(site=ss,root_candidates=hit,association_cfg_hits=descriptor_hit))
    summary["owner_constructor_review"]=dict(entry="6604A263",instructions=len(ctor["instructions"]),
        edges=len(ctor["edges"]),stops=[[hx(v),r] for v,r in ctor["stops"]],
        budget_exhausted=ctor["budget_exhausted"],calls=ctor["calls"],incoming=constructor_owners,
        main_table="660288A0",slot_candidate=0x5c,
        runtime_instance_proven=False)
    for v,b in sorted(ctor["instructions"].items()):
        print("owner_constructor",json.dumps(fmt(v,b),separators=(",",":")))
    # Candidate cold fragments: seed only destinations of raw direct branches
    # or conventional prologues. A hit is weaker than a function-root hit.
    branch_targets=defaultdict(set)
    for base,raw in executable:
        for j in range(len(raw)-5):
            op=raw[j]
            if op==0xe9:
                dest=(base+j+5+struct.unpack_from("<i",raw,j+1)[0])&0xffffffff
            elif op==0x0f and 0x80<=raw[j+1]<=0x8f:
                dest=(base+j+6+struct.unpack_from("<i",raw,j+2)[0])&0xffffffff
            elif op==0xeb or 0x70<=op<=0x7f:
                dest=base+j+2+struct.unpack_from("<b",raw,j+1)[0]
            else:
                continue
            if base<=dest<base+len(raw):
                branch_targets[dest].add(base+j)
    branch_seeds=sorted(branch_targets)
    remaining=[r for r in last if not r["third_root_observations"]]
    fragment_cache={}
    for row in remaining:
        site=int(row["site"],16)
        end=bisect_right(branch_seeds,site)
        hits=[]
        for entry in reversed(branch_seeds[max(0,end-40):end]):
            if entry==site or site-entry>512: continue
            if entry not in fragment_cache:
                fragment_cache[entry]=own.structural_cfg(rt,entry,[(entry,entry+1024)],budget=512)
            f=fragment_cache[entry]
            if any(c["va"]==site and c["target"]==0x66005887 for c in f["calls"]):
                hits.append(dict(entry=hx(entry),incoming_raw_branch_count=len(branch_targets[entry]),
                    instructions=len(f["instructions"]),stops=len(f["stops"]),
                    budget_exhausted=f["budget_exhausted"]))
        row["cold_fragment_candidates"]=hits
    summary["reader_fragment_review"]=dict(sites=len(remaining),
        sites_with_candidate_fragment=sum(bool(r["cold_fragment_candidates"]) for r in remaining),
        fragment_roots_examined=len(fragment_cache),function_owner_proven=False,
        scope="raw branch destination only; does not increase function-root coverage")
    # Confirm the callback cells and preserve the distinction between a
    # proposed 0x40-byte record layout and a proved dispatch.
    direct(0x6604A313,0x6604A263)
    direct(0x6604A26E,0x66044389)
    direct(0x6604A2C0,0x6604A218)
    allocator=own.structural_cfg(rt,0x6604A2DC,[(0x6604A2DC,0x6604A334)],budget=256)
    require(any(c["va"]==0x6604A313 and c["target"]==0x6604A263 for c in allocator["calls"]),"allocator edge")
    require(not allocator["stops"] and not allocator["budget_exhausted"],"allocator closure")
    require(rt.read_raw(0x6604A2F1,5)==bytes.fromhex("68a0010000"),"allocation size")
    require(rt.read_raw(0x6604A32E,2)==bytes.fromhex("8901"),"out publication")
    records=[]
    clsid="3d5c6bf2-69a3-11d0-b393-00a0c9055d8e"
    for cell in (0x6610E3E4,0x6610E424):
        require(rd32(rt,cell)==0x6604A2DC,"callback cell "+hx(cell))
        base=cell-0x14
        fields=[]
        for address in range(base,base+0x40,4):
            value=rd32(rt,address)
            fields.append(dict(offset=address-base,va=hx(address),value=hx(value),
                points_to_code=is_exec(value),literal_references=[hx(v) for v in own.raw_refs(rt,address)]))
        guid_at_base=str(uuid.UUID(bytes_le=rt.read_raw(base,16)))
        records.append(dict(callback_cell=hx(cell),candidate_base=hx(base),
            candidate_guid=guid_at_base,equals_de_clsid=(guid_at_base==clsid),fields=fields,
            layout_proven=False))
    helper_review={}
    for name,entry,limit in [("base_helper",0x66044389,0x66044789),
                              ("derived_helper",0x6604A218,0x6604A263)]:
        f=own.structural_cfg(rt,entry,[(entry,limit)],budget=1024)
        helper_review[name]=dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],budget_exhausted=f["budget_exhausted"])
        for va,b in sorted(f["instructions"].items()):
            print("owner_"+name,json.dumps(fmt(va,b),separators=(",",":")))
    summary["owner_callback_review"]=dict(allocator_cfg=dict(instructions=len(allocator["instructions"]),
        edges=len(allocator["edges"]),stops=allocator["stops"]),record_candidates=records,
        helpers=helper_review,actual_dispatch_proven=False)
    (out/"callback_records.json").write_text(json.dumps(records,indent=2)+"\n")
    # Decode exact references to candidate record bases and their +38 cells,
    # retaining roots and operand positions; do not equate raw bytes with xrefs.
    record_xrefs=[]
    for literal,operand_site in [(0x6610E410,0x6605B93D),(0x6610E3D0,0x6605B94C),
                                  (0x6610E408,0x66002D2E),(0x6610E448,0x66002D39)]:
        require(rd32(rt,operand_site)==literal,"record raw ref "+hx(operand_site))
        decoded=[]
        for start in range(operand_site-10,operand_site):
            i=next(md.disasm(rt.read_raw(start,15),start,count=1),None)
            if i is None: continue
            imm=i.imm_size==4 and i.address+i.imm_offset==operand_site
            disp=i.disp_size==4 and i.address+i.disp_offset==operand_site
            if not (imm or disp): continue
            row=fmt(start,bytes(i.bytes).hex())
            row["operand_kind"]="immediate" if imm else "displacement"
            row["roots"]=roots_for_instruction(start,row["bytes"])
            decoded.append(row)
            for hit in row["roots"]:
                f=extra_cache[int(hit["root"],16)]
                for v,b in sorted(f["instructions"].items()):
                    if abs(v-start)<=90:
                        print("record_root_"+hit["root"],json.dumps(fmt(v,b),separators=(",",":")))
        record_xrefs.append(dict(literal=hx(literal),operand_site=hx(operand_site),decodes=decoded))
    callbacks={}
    for name,entry,limit in [("callback10",0x6604A455,0x6604AC80),
                              ("callback18",0x6604A334,0x6604A348),
                              ("callback18_target",0x6604A348,0x6604A455),
                              ("selector",0x6605B922,0x6605B952),
                              ("metadata_builder",0x6600811E,0x6600899A)]:
        ranges=[(entry,limit)]
        if name=="metadata_builder": ranges.append((0x6601C675,0x6601C720))
        f=own.structural_cfg(rt,entry,ranges,budget=4096)
        listing=[fmt(v,b) for v,b in sorted(f["instructions"].items())]
        callbacks[name]=dict(entry=hx(entry),instructions=len(listing),edges=len(f["edges"]),
            stops=[[hx(v),r] for v,r in f["stops"]],calls=f["calls"],
            returns=[hx(v) for v in f["returns"]],budget_exhausted=f["budget_exhausted"])
        for row in listing:
            print(name,json.dumps(row,separators=(",",":")))
    # Check the known indexed type table as an independent source of record
    # addresses. A matching cell is static evidence, not the invocation.
    table_candidates=[]
    for record in (0x6610E3D0,0x6610E410,0x6610DCB8,0x6610DCF8):
        cells=[]
        for index in range(0x2b):
            va=0x6601A2C0+index*4
            if rd32(rt,va)==record:
                cells.append(dict(index=index,cell=hx(va)))
        table_candidates.append(dict(record=hx(record),indexed_cells=cells,
             raw_refs=[hx(v) for v in own.raw_refs(rt,record)]))
    summary["record_consumer_review"]=dict(xrefs=record_xrefs,callbacks=callbacks,
        indexed_table=table_candidates,actual_dispatch_proven=False)
    (out/"record_consumers.json").write_text(json.dumps(summary["record_consumer_review"],indent=2)+"\n")
    # Record selection and builder chain. Record identity after builder
    # requires def-use, not merely the presence of +14 memory operands.
    direct(0x6605B943,0x6600811E)
    direct(0x6604A340,0x6604A348)
    selector_incoming=raw_rel32(rt,["6605B922"])
    selector_owners=[]
    for ss in selector_incoming["6605B922"]:
        site=int(ss,16)
        hits=candidate_hits(site,0x6605B922,8192,48)
        selector_owners.append(dict(site=ss,hits=hits))
        for h in hits:
            f=extra_cache[int(h["entry"],16)]
            for va,b in sorted(f["instructions"].items()):
                if abs(va-site)<=80:
                    print("record_selector_owner_"+h["entry"],json.dumps(fmt(va,b),separators=(",",":")))
    builder=own.structural_cfg(rt,0x6600811E,[(0x6600811E,0x6600899A),(0x6601C675,0x6601C720)],budget=4096)
    field_candidates=[]
    for va,b in sorted(builder["instructions"].items()):
        i=next(md.disasm(bytes.fromhex(b),va))
        if any(o.type==X86_OP_MEM and o.mem.disp in (0x10,0x14,0x18,0x38) for o in i.operands):
            field_candidates.append(fmt(va,b))
    summary["record_builder_review"]=dict(selector_incoming=selector_owners,
        field_candidates=field_candidates,scope="displacement only, not proven record alias",
        callback14_dispatch_proven=False)
    (out/"record_builder.json").write_text(json.dumps(summary["record_builder_review"],indent=2)+"\n")
    direct(0x6601F88E,0x6605B922)
    # Backward branch targets are candidate fragment roots, not function owners.
    selector_fragments=[]
    site=0x6601F88E
    end=bisect_right(branch_seeds,site)
    for entry in reversed(branch_seeds[max(0,end-64):end]):
        if entry==site or site-entry>512: continue
        f=own.structural_cfg(rt,entry,[(entry,entry+1024)],budget=512)
        if any(c["va"]==site and c["target"]==0x6605B922 for c in f["calls"]):
            selector_fragments.append(dict(entry=hx(entry),instructions=len(f["instructions"]),
                edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
                incoming_branch_sites=[hx(v) for v in sorted(branch_targets[entry])]))
            for va,b in sorted(f["instructions"].items()):
                if abs(va-site)<=64:
                    print("selector_fragment_"+hx(entry),json.dumps(fmt(va,b),separators=(",",":")))
    summary["selector_fragment_review"]=dict(site=hx(site),hits=selector_fragments,
        function_owner_proven=False)
    # Map cold exits back to main function, independently of field aliases.
    summary["builder_cold_edges"]=[[hx(a),hx(b)] for a,b in builder["edges"]
        if a>=0x6601C675 and a<0x6601C720 or b>=0x6601C675 and b<0x6601C720]
    # Recover the hot owner and its explicitly linked cold regions, without
    # promoting a raw branch target to a verified entry or an indirect call
    # displacement to an identified callback.
    direct(0x6601F871,0x660C6334)
    direct(0x6601F8AD,0x6605B909)
    direct(0x6601F89B,0x66008A7E)
    hot=0x66008D98
    cold_ranges=[(0x6601F800,0x6601FA20)]
    hot_seeds=[v for v in union if hot-0x800<=v<=hot]
    hot_owners=[]
    for entry in hot_seeds:
        f=own.structural_cfg(rt,entry,[(entry,0x66008F00)]+cold_ranges,budget=2048)
        if (hot,0x6601F86C) not in f["edges"]: continue
        if not any(c["va"]==0x6601F88E and c["target"]==0x6605B922 for c in f["calls"]): continue
        hot_owners.append(dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],incoming_raw_calls=len(all_call_targets[entry]),
            aligned_pointer_cells=[hx(v) for v in all_aligned_targets[entry]],
            budget_exhausted=f["budget_exhausted"]))
        for v,b in sorted(f["instructions"].items()):
            if v>=0x6601F800 or abs(v-hot)<=100 or v<entry+36:
                print("hot_owner_"+hx(entry),json.dumps(fmt(v,b),separators=(",",":")))
    selector_extended={}
    for name,entry,limit in [("alternative",0x6605B909,0x6605B922),
            ("metadata_source",0x660C6334,0x660C6734),
            ("association_target",0x66008A7E,0x66008D00)]:
        ranges=assoc["ranges"]["association"] if name=="association_target" else [(entry,limit)]
        f=own.structural_cfg(rt,entry,ranges,budget=2048)
        indirect=[]
        for v,b in sorted(f["instructions"].items()):
            i=next(md.disasm(bytes.fromhex(b),v))
            if i.group(cs.CS_GRP_CALL) and i.operands and i.operands[0].type==X86_OP_MEM and i.operands[0].mem.disp in (0x10,0x14,0x18):
                indirect.append(fmt(v,b))
            print("selector_extended_"+name,json.dumps(fmt(v,b),separators=(",",":")))
        selector_extended[name]=dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],returns=[hx(v) for v in f["returns"]],
            candidate_callback_displacements=indirect,budget_exhausted=f["budget_exhausted"])
    summary["selector_owner_extended"]=dict(hot_site=hx(hot),candidate_seeds=len(hot_seeds),
        owners=hot_owners,helpers=selector_extended,callback14_dispatch_proven=False,
        function_owner_runtime_proven=False)
    (out/"selector_owner_extended.json").write_text(json.dumps(summary["selector_owner_extended"],indent=2)+"\n")
    # The alternative selector supplies a third literal record. Compare cells
    # rather than guessing its type from proximity or treating code pointers as calls.
    alt_record=[]
    for base in (0x6610E3D0,0x6610E410,0x6610F600):
        fields=[dict(offset=o,value=hx(rd32(rt,base+o)),points_to_code=is_exec(rd32(rt,base+o)))
                for o in range(0,0x40,4)]
        alt_record.append(dict(base=hx(base),fields=fields,
            raw_base_refs=[hx(v) for v in own.raw_refs(rt,base)]))
    direct(0x6605B91A,0x6600811E)
    require(rd32(rt,0x6605B912)==0x6610F600,"alternate literal")
    # Inspect the use of the second physical argument of the common builder.
    # Record stack-frame reads and possible indirect calls, not alias assertions.
    arg_reads=[]
    for va,b in sorted(builder["instructions"].items()):
        i=next(md.disasm(bytes.fromhex(b),va))
        if any(o.type==X86_OP_MEM and i.reg_name(o.mem.base)=="ebp" and o.mem.disp==0xc for o in i.operands):
            arg_reads.append(fmt(va,b))
            print("record_arg_read",json.dumps(fmt(va,b),separators=(",",":")))
    summary["record_comparison_extended"]=dict(records=alt_record,
        hot_owner_incoming=raw_rel32(rt,["66008D68"]),builder_arg2_stack_reads=arg_reads,
        scope="literal and stack operand observations only",
        callback14_dispatch_proven=False)
    (out/"record_comparison_extended.json").write_text(json.dumps(summary["record_comparison_extended"],indent=2)+"\n")
    # Targeted continuation: the local metadata return is not an object
    # identity proof. Preserve the observed store and trace downstream calls.
    direct(0x6601C6A8,0x6605BADB)
    direct(0x66008AC8,0x66008AF9)
    direct(0x66008ADA,0x6600899A)
    require(builder["instructions"].get(0x66008239)=="8933","record pointer store")
    require(builder["instructions"].get(0x66008833)=="8bc3","metadata return")
    require(rd32(rt,0x6610F614)==0x660444E9,"alternate factory cell")
    downstream={}
    for name,entry,ranges in [
        ("association_allocator",0x66008AF9,[(0x66008AF9,0x66008D68)]),
        ("collection_insert",0x6600899A,assoc["ranges"]["insertion"]),
        ("metadata_initializer",0x6605BADB,[(0x6605BADB,0x6605BDDB)]),
        ("alternative_factory",0x660444E9,[(0x660444E9,0x66044600)])]:
        f=own.structural_cfg(rt,entry,ranges,budget=2048)
        indirect=[]
        for va,b in sorted(f["instructions"].items()):
            i=next(md.disasm(bytes.fromhex(b),va))
            if i.group(cs.CS_GRP_CALL) and i.operands and i.operands[0].type==X86_OP_MEM:
                indirect.append(fmt(va,b))
            print("record_downstream_"+name,json.dumps(fmt(va,b),separators=(",",":")))
        downstream[name]=dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],returns=[hx(v) for v in f["returns"]],
            indirect_candidates=indirect,budget_exhausted=f["budget_exhausted"])
    summary["record_downstream_review"]=dict(routines=downstream,
        metadata_store="66008239",metadata_return="66008833",
        actual_callback14_dispatch_proven=False,actual_receiver_proven=False)
    (out/"record_downstream_review.json").write_text(json.dumps(summary["record_downstream_review"],indent=2)+"\n")
    # Recover the association producer, and a bounded local symbolic slice
    # of indirect calls. A double dereference is not automatically metadata.
    from capstone.x86_const import X86_OP_REG
    direct(0x66008B0B,0x66008B38)
    producer=own.structural_cfg(rt,0x66008B38,[(0x66008B38,0x66008C0A),(0x6601DA1E,0x6601DA90)],budget=1024)
    for va,b in sorted(producer["instructions"].items()):
        print("record_producer",json.dumps(fmt(va,b),separators=(",",":")))
    summary["record_producer_review"]=dict(entry="66008B38",instructions=len(producer["instructions"]),
        edges=len(producer["edges"]),stops=[[hx(v),r] for v,r in producer["stops"]],
        calls=producer["calls"],returns=[hx(v) for v in producer["returns"]],
        incoming=raw_rel32(rt,["66008B38"]),budget_exhausted=producer["budget_exhausted"])
    direct(0x66008B55,0x66008BF0)
    direct(0x66008BD9,0x66008D09)
    direct(0x6607B4FC,0x66008B38)
    helpers={}
    for name,entry,ranges in [
        ("hash_selector",0x66008BF0,[(0x66008BF0,0x66008C0A)]),
        ("metadata_compare",0x66008D09,[(0x66008D09,0x66008D68),(0x6601E610,0x6601E660)]),
        ("method_lookup",0x66008C0A,[(0x66008C0A,0x66008D09),(0x6601C1B0,0x6601C1E0)])]:
        f=own.structural_cfg(rt,entry,ranges,budget=1024)
        helpers[name]=dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],returns=[hx(v) for v in f["returns"]])
        for va,b in sorted(f["instructions"].items()):
            print("record_helper_"+name,json.dumps(fmt(va,b),separators=(",",":")))
    incoming=candidate_hits(0x6607B4FC,0x66008B38,8192,48)
    for h in incoming:
        f=extra_cache[int(h["entry"],16)]
        for va,b in sorted(f["instructions"].items()):
            if abs(va-0x6607B4FC)<160:
                print("record_producer_caller_"+h["entry"],json.dumps(fmt(va,b),separators=(",",":")))
    summary["record_producer_helpers"]=dict(helpers=helpers,caller_candidates=incoming,
        callback14_dispatch_proven=False)
    # Reuse the conservative local state interpreter, but limit the scan to
    # exact rooted CFG instruction paths, never linear decoding of data.
    sys.path.insert(0,str(ROOT/"decompiler/26_DEF_USE"))
    from def_use import State
    def slices(f):
        pred=defaultdict(list)
        for a,b in f["edges"]: pred[b].append(a)
        candidates=[]
        for va,b in sorted(f["instructions"].items()):
            ins=next(md.disasm(bytes.fromhex(b),va))
            if not ins.group(cs.CS_GRP_CALL) or not ins.operands or ins.operands[0].type==X86_OP_IMM: continue
            chain=[va]
            while len(chain)<32 and len(pred[chain[-1]])==1:
                p=pred[chain[-1]][0]
                if p not in f["instructions"] or p in chain: break
                chain.append(p)
            st=State()
            event=None
            for a in reversed(chain):
                i=next(md.disasm(bytes.fromhex(f["instructions"][a]),a))
                event=st.step(i)
            if not event or event[0]!="call":continue
            target=event[1]["target"]["expression"]
            if "+0x14" not in target and not(ins.operands[0].type==X86_OP_MEM and ins.operands[0].mem.disp==0x14):continue
            candidates.append(dict(site=hx(va),expression=target,definitions=event[1]["target"]["definitions"],
                chain=[hx(x) for x in reversed(chain)],instruction=ins.mnemonic+" "+ins.op_str,
                actual_record_alias_proven=False))
        return candidates
    # Find raw CALL [reg+14h] / JMP candidates by decoding exact FF /2,/4
    # encodings with mod=01 or 10. Verify paths from candidate roots.
    raw_slot14=[]
    for base,raw in executable:
        start=0
        while (j:=raw.find(b"\xff",start))>=0:
            start=j+1
            if j+2>=len(raw): continue
            modrm=raw[j+1]
            if (modrm>>3)&7!=2 or (modrm>>6) not in (1,2): continue
            i=next(md.disasm(raw[j:j+15],base+j,count=1),None)
            if i and i.group(cs.CS_GRP_CALL) and i.operands and i.operands[0].type==X86_OP_MEM and i.operands[0].mem.disp==0x14:
                raw_slot14.append((i.address,bytes(i.bytes).hex()))
    # Bound work using at most 12 nearest candidate roots for each site.
    slot_hits=[]
    for site,raw in raw_slot14:
        end=bisect_right(union,site)
        hits=[]
        for entry in reversed(union[max(0,end-12):end]):
            if site-entry>2048 or entry==site: continue
            if entry not in extra_cache:
                extra_cache[entry]=own.structural_cfg(rt,entry,[(entry,entry+4096)],budget=1500)
            f=extra_cache[entry]
            if f["instructions"].get(site)!=raw: continue
            for row in slices(f):
                if row["site"]==hx(site):
                    hits.append(dict(root=hx(entry),**row))
            if hits:break
        if hits:slot_hits.append(hits[0])
    # Structural and expression-level candidates only. Don't select a
    # factory without proving the particular metadata record at the call.
    summary["record_slot14_scan"]=dict(raw_call_candidates=len(raw_slot14),
        rooted_candidate_hits=len(slot_hits),double_load_expression_candidates=sum(x["expression"].count("load32(")>=2 for x in slot_hits),
        actual_callback14_dispatch_proven=False)
    (out/"record_slot14_candidates.json").write_text(json.dumps(slot_hits,indent=2)+"\n")
    for row in slot_hits:
        if row["expression"].count("load32(")>=2: print("slot14_candidate",json.dumps(row,separators=(",",":")))
    # Resolve literal references to the hash callback global. Static PE data
    # is not assumed to be the live value. Distinguish exact operand matches
    # and candidate rooted stores from raw byte hits.
    globals_review=[]
    for cell in (0x6610EC38,0x6610E738):
        try: initial=hx(rd32(rt,cell))
        except (ValueError,struct.error): initial=None
        refs_review=[]
        for operand in own.raw_refs(rt,cell):
            if not is_exec(operand): continue
            for va in range(operand-8,operand):
                try: i=next(md.disasm(rt.read_raw(va,15),va,count=1),None)
                except (ValueError,struct.error): continue
                if not i: continue
                if not ((i.disp_size==4 and va+i.disp_offset==operand) or
                        (i.imm_size==4 and va+i.imm_offset==operand)): continue
                row=fmt(va,bytes(i.bytes).hex())
                row["absolute_memory_operands"]=[dict(index=k,access=o.access,size=o.size)
                    for k,o in enumerate(i.operands) if o.type==X86_OP_MEM and
                    not o.mem.base and not o.mem.index and (o.mem.disp&0xffffffff)==cell]
                if not row["absolute_memory_operands"] and not any(o.type==X86_OP_IMM and (o.imm&0xffffffff)==cell for o in i.operands):continue
                row["roots"]=roots_for_instruction(va,row["bytes"])
                refs_review.append(row)
        globals_review.append(dict(cell=hx(cell),initial_raw_value=initial,
            exact_operand_candidates=refs_review,live_value_proven=False))
    summary["record_hash_global_review"]=globals_review
    # Include register-indirect CALLs in a focused scan: raw memory loads at
    # displacement +14 followed within 48 bytes by FF /2 mod=11. Verify
    # actual instruction boundaries and a unique-predecessor expression.
    raw_loads=[]
    reg_sites=set()
    for base,raw in executable:
        start=0
        while (j:=raw.find(b"\x8b",start))>=0:
            start=j+1
            if j+2>=len(raw) or raw[j+1]>>6 not in (1,2):continue
            i=next(md.disasm(raw[j:j+15],base+j,count=1),None)
            if not i or len(i.operands)!=2 or i.operands[0].type!=X86_OP_REG or i.operands[1].type!=X86_OP_MEM or i.operands[1].mem.disp!=0x14:continue
            raw_loads.append(i.address)
            for k in range(j+i.size,min(j+48,len(raw)-1)):
                if raw[k]==0xff and (raw[k+1]&0xf8)==0xd0:
                    reg_sites.add(base+k)
    reg_hits=[]
    for site in sorted(reg_sites):
        end=bisect_right(union,site)
        for entry in reversed(union[max(0,end-12):end]):
            if site-entry>2048 or entry==site:continue
            if entry not in extra_cache:
                extra_cache[entry]=own.structural_cfg(rt,entry,[(entry,entry+4096)],budget=1500)
            f=extra_cache[entry]
            if site not in f["instructions"]:continue
            ins=next(md.disasm(bytes.fromhex(f["instructions"][site]),site))
            if not ins.group(cs.CS_GRP_CALL) or ins.operands[0].type!=X86_OP_REG:continue
            hits=[r for r in slices(f) if r["site"]==hx(site) and "+0x14" in r["expression"]]
            if hits:
                reg_hits.append(dict(root=hx(entry),**hits[0]))
                break
    summary["record_slot14_register_scan"]=dict(raw_load_candidates=len(raw_loads),
        nearby_raw_register_calls=len(reg_sites),rooted_expression_hits=len(reg_hits),
        actual_callback14_dispatch_proven=False,
        scope="MOV reg,[base+14] within 48 raw bytes of CALL reg; bounded predecessor slice")
    (out/"record_slot14_register_candidates.json").write_text(json.dumps(reg_hits,indent=2)+"\n")
    for row in reg_hits:print("slot14_register_candidate",json.dumps(row,separators=(",",":")))
    # Lock argument provenance in the known association path. The pointer
    # from metadata+24 is a key argument, not the metadata pointer itself.
    association_flow=own.structural_cfg(rt,0x66008A7E,assoc["ranges"]["association"],budget=256)
    for va,expected in [(0x66008ABD,"6a01"),(0x66008AC0,"57"),(0x66008AC2,"ff7724"),
                        (0x66008AC5,"ff7624"),(0x66008AC8,"e82c000000")]:
        require(association_flow["instructions"].get(va)==expected,"association argument "+hx(va))
    summary["association_key_review"]=dict(site="66008AC8",key_argument="DWORD[metadata+24h]",
        context_argument="DWORD[this+24h]",associated_value_argument="metadata pointer",
        mode_argument=1,conditional_path=True,actual_callback14_dispatch_proven=False)
    # Recover both installed hash implementations and the installer.
    # No inference of live selection from zero-initialized file data.
    hash_specs=[
        ("installer",0x66004838,[(0x66004838,0x6600490E),(0x6601DB5D,0x6601DC20)]),
        ("hash_a",0x66063D9D,[(0x66063D9D,0x66063E80)]),
        ("hash_b",0x6600490E,[(0x6600490E,0x66004A00)])]
    hash_impl={}
    for name,entry,ranges in hash_specs:
        f=own.structural_cfg(rt,entry,ranges,budget=1024)
        hash_impl[name]=dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],returns=[hx(v) for v in f["returns"]],budget_exhausted=f["budget_exhausted"],
            incoming=raw_rel32(rt,[hx(entry)]))
        for v,b in sorted(f["instructions"].items()):
            print("hash_impl_"+name,json.dumps(fmt(v,b),separators=(",",":")))
        if name=="installer":
            require(f["instructions"].get(0x6600487B)=="c70538ec10669d3d0666","hash installer A")
            require(f["instructions"].get(0x66004887)=="c70538ec10660e490066","hash installer B")
    summary["hash_implementation_review"]=dict(routines=hash_impl,
        cell="6610EC38",static_targets=["66063D9D","6600490E"],
        runtime_choice_proven=False,callback14_dispatch_proven=False)
    # Ordered review 1: locale helper; review 2: rooted caller of installer.
    direct(0x66003D32,0x66004838)
    for site in (0x6601DB65,0x6601DB79,0x6601DB93):
        direct(site,0x66063D28)
    locale=own.structural_cfg(rt,0x66063D28,[(0x66063D28,0x66063D9D)],budget=512)
    caller_candidates=candidate_hits(0x66003D32,0x66004838,8192,48)
    for va,b in sorted(locale["instructions"].items()):
        print("locale_helper",json.dumps(fmt(va,b),separators=(",",":")))
    for h in caller_candidates:
        f=extra_cache[int(h["entry"],16)]
        for va,b in sorted(f["instructions"].items()):
            if abs(va-0x66003D32)<=100 or va<int(h["entry"],16)+32:
                print("locale_caller_"+h["entry"],json.dumps(fmt(va,b),separators=(",",":")))
    # Ordered 3-5: exact operand references for table producers, plus immutable
    # table bytes. The signed-byte lookup uses addresses base-128..base+127.
    table_review=[]
    for base,size in [(0x661108B4,2),(0x661106B0,512),(0x66019738,256)]:
        start=base-128 if base==0x66019738 else base
        raw=rt.read_raw(start,size)
        refs_review=[]
        for operand in own.raw_refs(rt,base):
            if not is_exec(operand):continue
            for va in range(operand-8,operand):
                try:i=next(md.disasm(rt.read_raw(va,15),va,count=1),None)
                except (ValueError,struct.error):continue
                if not i:continue
                if not ((i.disp_size==4 and va+i.disp_offset==operand) or
                        (i.imm_size==4 and va+i.imm_offset==operand)):continue
                if not any((o.type==X86_OP_MEM and (o.mem.disp&0xffffffff)==base) or
                           (o.type==X86_OP_IMM and (o.imm&0xffffffff)==base) for o in i.operands):continue
                row=fmt(va,bytes(i.bytes).hex())
                row["roots"]=roots_for_instruction(va,row["bytes"])
                if row["roots"]: refs_review.append(row)
        table_review.append(dict(base=hx(base),file_start=hx(start),length=size,raw_hex=raw.hex(),
            rooted_literal_references=refs_review,live_value_proven=False))
    summary["locale_table_review"]=dict(helper=dict(entry="66063D28",instructions=len(locale["instructions"]),
        edges=len(locale["edges"]),stops=[[hx(v),r] for v,r in locale["stops"]],
        calls=locale["calls"],returns=[hx(v) for v in locale["returns"]],budget_exhausted=locale["budget_exhausted"]),
        installer_caller_candidates=caller_candidates,tables=table_review,
        actual_callback14_dispatch_proven=False)
    (out/"locale_table_review.json").write_text(json.dumps(summary["locale_table_review"],indent=2)+"\n")
    # Ordered 1-5, explicit static contracts and a reproducible mapping.
    require(locale["instructions"].get(0x66063D39)=="8881b4081166","lead-byte store")
    require(locale["instructions"].get(0x66063D6F)=="888419b0061166","normalization store")
    require(locale["instructions"].get(0x66063D7F)=="ff05b8081166","table row counter")
    require(import_at(rt,0x66001210)==("kernel32.dll","LCMapStringA"),"mapping API")
    fullcaller=own.structural_cfg(rt,0x66003A8C,[(0x66003A8C,0x66004000),(0x6601CB17,0x6601CC80)],budget=2048)
    require(any(c["va"]==0x66003D32 and c["target"]==0x66004838 for c in fullcaller["calls"]),"rooted installer call")
    for va,b in sorted(fullcaller["instructions"].items()):
        if va>=0x6601CB17 or abs(va-0x66003D32)<80:
            print("locale_fullcaller",json.dumps(fmt(va,b),separators=(",",":")))
    # Map only the actually addressed bytes, keeping preceding storage distinct
    # from the nonnegative character table. No execution of the original PE.
    ascii_table=rt.read_raw(0x66019738,128)
    require(all(ascii_table[x]==x+32 for x in range(65,91)),"ASCII uppercase fold")
    require(all(ascii_table[x]==x for x in range(97,123)),"ASCII lowercase identity")
    def hash_ascii(data):
        h=0
        for x in data:
            if not 0<x<128:raise ValueError("ASCII-only model")
            h=((h<<2)|(h>>30))&0xffffffff
            h=(h+ascii_table[x])&0xffffffff
        return h
    require(hash_ascii(b"ABC")==hash_ascii(b"abc"),"synthetic casefold")
    require(hash_ascii(b"")==0,"synthetic empty")
    summary["locale_ordered_contracts"]=dict(caller_cfg=dict(entry="66003A8C",
        instructions=len(fullcaller["instructions"]),edges=len(fullcaller["edges"]),
        stops=[[hx(v),r] for v,r in fullcaller["stops"]],budget_exhausted=fullcaller["budget_exhausted"]),
        lead_byte_table=dict(base="661108B4",store="66063D39",counter="661108B8"),
        normalization_rows=dict(base="661106B0",store="66063D6F",row_size=256,
            file_bytes_zero=rt.read_raw(0x661106B0,512)==bytes(512),live_values_proven=False),
        ascii_mapping=dict(base="66019738",length=128,hex=ascii_table.hex(),
            uppercase_fold=True,lowercase_identity=True,synthetic_abc_hash=hash_ascii(b"ABC"),
            negative_index_scope="observed adjacent bytes only, not certified character table",
            synthetic_model_not_native_equivalence=True))
    # Ordered 6: audit record references and existing cache path. Distinguish
    # the pointer cells from a proven runtime instance and don't count raw refs.
    record_refs=[]
    for record in (0x6610DCB8,0x6610DCF8):
        require(rd32(rt,record+0x14)==0x66085131,"factory pointer")
        require(rd32(rt,record+0x10)==0x6608526D,"dispatcher pointer")
        for address in (record,record+0x10,record+0x14):
            raw_refs=own.raw_refs(rt,address)
            rooted=[]
            for operand in raw_refs:
                if not is_exec(operand):continue
                for va in range(operand-8,operand):
                    try:i=next(md.disasm(rt.read_raw(va,15),va,count=1),None)
                    except (ValueError,struct.error):continue
                    if not i:continue
                    if not ((i.imm_size==4 and va+i.imm_offset==operand) or
                            (i.disp_size==4 and va+i.disp_offset==operand)):continue
                    if not any((o.type==X86_OP_MEM and (o.mem.disp&0xffffffff)==address) or
                               (o.type==X86_OP_IMM and (o.imm&0xffffffff)==address) for o in i.operands):continue
                    row=fmt(va,bytes(i.bytes).hex())
                    hits=roots_for_instruction(va,row["bytes"])
                    if hits:rooted.append(dict(instruction=row,roots=hits))
            record_refs.append(dict(record=hx(record),field=hx(address),raw_refs=[hx(v) for v in raw_refs],rooted_refs=rooted))
    cache_specs=[("cache",0x66008097,0x66008109),("wrapper",0x66008109,0x6600811E),
                 ("cache_getter",0x6604430A,0x66044389),("record_factory",0x66085131,0x6608517D)]
    cache_review={}
    for name,entry,limit in cache_specs:
        f=own.structural_cfg(rt,entry,[(entry,limit)],budget=1024)
        cache_review[name]=dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],incoming=raw_rel32(rt,[hx(entry)]),slot14_slices=slices(f))
        for va,b in sorted(f["instructions"].items()):
            print("specific_record_"+name,json.dumps(fmt(va,b),separators=(",",":")))
    require(rd32(rt,0x6601A358)==0x6610DCB8,"indexed record")
    summary["specific_record_review"]=dict(records=record_refs,cache=cache_review,
        index26="6610DCB8",callback14_dispatch_proven=False,actual_receiver_proven=False)
    (out/"specific_record_review.json").write_text(json.dumps(summary["specific_record_review"],indent=2)+"\n")
    # Objective 6: follow the actual cache getter caller, not another generic
    # vtable scan. Include the previous cache cold exits, and inspect nearby
    # records for references to shared bases without asserting computed aliases.
    direct(0x6605B598,0x6604430A)
    getter_owners=candidate_hits(0x6605B598,0x6604430A,8192,48)
    for h in getter_owners:
        f=extra_cache[int(h["entry"],16)]
        for va,b in sorted(f["instructions"].items()):
            if abs(va-0x6605B598)<160:
                print("specific_getter_owner_"+h["entry"],json.dumps(fmt(va,b),separators=(",",":")))
    cache_full=own.structural_cfg(rt,0x66008097,[(0x66008091,0x66008109),(0x6601B6BE,0x6601B700)],budget=512)
    for va,b in sorted(cache_full["instructions"].items()):
        print("specific_cache_full",json.dumps(fmt(va,b),separators=(",",":")))
    # Candidate record group of four adjacent 40h windows. Literal references
    # to neighbors may be useful seeds, not proof of indexing or stride.
    neighbors=[]
    for base in range(0x6610DC38,0x6610DD79,0x40):
        fields=[hx(rd32(rt,base+o)) for o in range(0,0x40,4)]
        neighbors.append(dict(base=hx(base),dwords=fields,raw_literal_refs=[hx(v) for v in own.raw_refs(rt,base)]))
    # Enumerate every actual absolute/indexed use of the cache and type table.
    index_refs=[]
    for address in (0x6601A2C0,0x6610F080):
        for operand in own.raw_refs(rt,address):
            if not is_exec(operand):continue
            for va in range(operand-8,operand):
                try:i=next(md.disasm(rt.read_raw(va,15),va,count=1),None)
                except (ValueError,struct.error):continue
                if not i or i.disp_size!=4 or va+i.disp_offset!=operand:continue
                if not any(o.type==X86_OP_MEM and (o.mem.disp&0xffffffff)==address for o in i.operands):continue
                row=fmt(va,bytes(i.bytes).hex())
                hits=roots_for_instruction(va,row["bytes"])
                if hits:index_refs.append(dict(table=hx(address),instruction=row,roots=hits))
    summary["specific_record_cache_extended"]=dict(cache_cfg=dict(instructions=len(cache_full["instructions"]),
        edges=len(cache_full["edges"]),stops=[[hx(v),r] for v,r in cache_full["stops"]]),
        getter_owner_candidates=getter_owners,neighbor_windows=neighbors,indexed_references=index_refs,
        second_record_selection_proven=False,actual_callback14_dispatch_proven=False)
    (out/"specific_record_cache_extended.json").write_text(json.dumps(summary["specific_record_cache_extended"],indent=2)+"\n")
    # Final targeted receiver pass: full rooted cache, caller seeds and
    # references into the two 64-byte windows, including interior addresses.
    rooted_cache=own.structural_cfg(rt,0x66008035,[(0x66008035,0x66008109),(0x6601B6B7,0x6601B700)],budget=512)
    require(rooted_cache["instructions"].get(0x66008097)=="8b04bdc0a20166","indexed record load")
    require(rooted_cache["instructions"].get(0x660080DD)=="8934bd80f01066","cache publication")
    for va,b in sorted(rooted_cache["instructions"].items()):
        print("rooted_record_cache",json.dumps(fmt(va,b),separators=(",",":")))
    getter_caller_review=[]
    for ss in raw_rel32(rt,["6605B589"])["6605B589"]:
        site=int(ss,16)
        hits=candidate_hits(site,0x6605B589,8192,48)
        getter_caller_review.append(dict(site=ss,roots=hits))
        for hit in hits:
            f=extra_cache[int(hit["entry"],16)]
            for va,b in sorted(f["instructions"].items()):
                if abs(va-site)<=64:
                    print("getter_caller_"+hit["entry"],json.dumps(fmt(va,b),separators=(",",":")))
    interior=[]
    for base in (0x6610DCB8,0x6610DCF8):
        for field in range(base,base+0x40):
            rr=own.raw_refs(rt,field)
            if rr:interior.append(dict(record=hx(base),offset=field-base,refs=[hx(x) for x in rr]))
    summary["specific_record_final_probe"]=dict(rooted_cache=dict(entry="66008035",instructions=len(rooted_cache["instructions"]),
        edges=len(rooted_cache["edges"]),stops=[[hx(v),r] for v,r in rooted_cache["stops"]],incoming=raw_rel32(rt,["66008035"])),
        getter_caller_review=getter_caller_review,interior_literal_refs=interior,
        scope="literal byte references and bounded root candidates; computed references not excluded",
        second_record_selection_proven=False,actual_callback14_dispatch_proven=False)
    # Objective 6: examine the activation wrapper that consumes the returned
    # metadata pointer, plus the actual initialization of both record windows.
    direct(0x6605A456,0x6605A11F)
    direct(0x66032654,0x6605B589)
    direct(0x6601F2DA,0x6605B589)
    activation={}
    for name,entry,ranges in [
        ("activation",0x6605A11F,[(0x6605A11F,0x6605A425)]),
        ("getter_caller",0x660325B2,[(0x660325B2,0x660327D8)]),
        ("descriptor_lookup",0x660327D8,[(0x660327D8,0x66032AD8)])]:
        f=own.structural_cfg(rt,entry,ranges,budget=2048)
        activation[name]=dict(entry=hx(entry),instructions=len(f["instructions"]),
            edges=len(f["edges"]),stops=[[hx(v),r] for v,r in f["stops"]],
            calls=f["calls"],returns=[hx(v) for v in f["returns"]],slot14_slices=slices(f),
            budget_exhausted=f["budget_exhausted"])
        for va,b in sorted(f["instructions"].items()):
            print("record_activation_"+name,json.dumps(fmt(va,b),separators=(",",":")))
    init_sites=[]
    for address,operand in [(0x6610DCF0,0x66002B29),(0x6610DD30,0x66002B34)]:
        require(rd32(rt,operand)==address,"record field literal")
        for va in range(operand-8,operand):
            i=next(md.disasm(rt.read_raw(va,15),va,count=1),None)
            if not i or i.disp_size!=4 or va+i.disp_offset!=operand:continue
            if not any(o.type==X86_OP_MEM and (o.mem.disp&0xffffffff)==address for o in i.operands):continue
            hits=roots_for_instruction(va,bytes(i.bytes).hex())
            if not hits:continue
            init_sites.append(dict(record_field=hx(address),instruction=fmt(va,bytes(i.bytes).hex()),roots=hits))
            for h in hits:
                f=extra_cache[int(h["root"],16)]
                for v,b in sorted(f["instructions"].items()):
                    if abs(v-va)<64:print("record_init_"+h["root"],json.dumps(fmt(v,b),separators=(",",":")))
    # Revisit cold call as a candidate fragment, and relate to hot incoming
    # branches rather than claiming a new function based on a raw edge.
    site=0x6601F2DA
    fragments=[]
    for entry in reversed(branch_seeds[max(0,bisect_right(branch_seeds,site)-64):bisect_right(branch_seeds,site)]):
        if entry==site or site-entry>512:continue
        f=own.structural_cfg(rt,entry,[(entry,entry+1024)],budget=512)
        if not any(c["va"]==site and c["target"]==0x6605B589 for c in f["calls"]):continue
        fragments.append(dict(entry=hx(entry),incoming_branch_sites=[hx(v) for v in sorted(branch_targets[entry])],
            instructions=len(f["instructions"]),stops=[[hx(v),r] for v,r in f["stops"]]))
        for v,b in sorted(f["instructions"].items()):
            if abs(v-site)<96:print("record_cold_getter_"+hx(entry),json.dumps(fmt(v,b),separators=(",",":")))
    summary["specific_record_activation_probe"]=dict(routines=activation,initialization_sites=init_sites,
        cold_getter_fragments=fragments,second_record_selection_proven=False,actual_callback14_dispatch_proven=False,
        scope="rooted static instructions and local slices; not live record identity")
    (out/"specific_record_activation_probe.json").write_text(json.dumps(summary["specific_record_activation_probe"],indent=2)+"\n")
    # Prove the generic construction callback by a must-reaching-definition
    # analysis, rather than inferring its base from a +14 displacement.
    f=own.structural_cfg(rt,0x6605A11F,[(0x6605A11F,0x6605A425)],budget=2048)
    require(not f["stops"] and not f["budget_exhausted"],"activation CFG complete")
    for va,b in [(0x6605A15B,"8b4518"),(0x6605A166,"8b10"),(0x6605A16B,"8955f4"),
                 (0x6605A307,"8b7518"),(0x6605A30A,"8d4510"),(0x6605A30D,"50"),
                 (0x6605A30E,"53"),(0x6605A30F,"56"),(0x6605A310,"ff5214")]:
        require(f["instructions"].get(va)==b,"activation byte lock "+hx(va))
    # Lattice of possible reaching definitions (unknown, defining VA).
    # Treat calls as clobbering volatile registers; include partial aliases.
    from collections import deque
    succ=defaultdict(list)
    for a,b in f["edges"]:succ[a].append(b)
    def reaching_defs(register,aliases):
        states={f["entry"]:{None}}
        todo=deque([f["entry"]])
        while todo:
            va=todo.popleft()
            i=next(md.disasm(bytes.fromhex(f["instructions"][va]),va))
            writes={i.reg_name(r) for r in i.regs_access()[1]}
            out={va} if writes&aliases else states[va]
            if i.group(cs.CS_GRP_CALL):out={None}
            for dest in succ[va]:
                if dest not in f["instructions"]:continue
                merged=states.get(dest,set())|out
                if merged!=states.get(dest,set()):
                    states[dest]=merged
                    todo.append(dest)
        return states
    eax_defs=reaching_defs("eax",{"eax","ax","ah","al"})
    edx_defs=reaching_defs("edx",{"edx","dx","dh","dl"})
    require(eax_defs[0x6605A166]=={0x6605A15B},"metadata base must reach")
    require(edx_defs[0x6605A310]=={0x6605A166},"record pointer must reach callback")
    require(rd32(rt,0x6610DCB8+0x14)==rd32(rt,0x6610DCF8+0x14)==0x66085131,"conditional target")
    summary["generic_factory_dispatch_proof"]=dict(call="6605A310",function="6605A11F",
        metadata_arg="physical arg5 [EBP+18h]",record_load="6605A166",
        record_expression="DWORD[DWORD[EBP+18h]]",
        target_expression="DWORD[DWORD[DWORD[EBP+18h]]+14h]",
        eax_must_def=hx(next(iter(eax_defs[0x6605A166]))),
        edx_must_def=hx(next(iter(edx_defs[0x6605A310]))),
        pushed_arguments=["metadata pointer","object/context EBX","out &arg3"],
        conditional_static_targets=[dict(record=hx(v),target=hx(rd32(rt,v+0x14))) for v in (0x6610DCB8,0x6610DCF8,0x6610E3D0,0x6610E410,0x6610F600)],
        generic_dispatch_proven=True,particular_record_at_call_proven=False,
        second_record_selection_proven=False,actual_com_receiver_proven=False)
    (out/"generic_factory_dispatch_proof.json").write_text(json.dumps(summary["generic_factory_dispatch_proof"],indent=2)+"\n")
    summary["unreached_reader_sites"]=[r["site"] for r in remaining if not r["cold_fragment_candidates"]]
    summary["reader_candidate_opcodes"] = {op:sum(x["opcode"]==op for x in reader_candidates) for op in ("CALL","JMP")}
    (out/"reader_candidates.json").write_text(json.dumps(reader_candidates,indent=2)+"\n")
    for n,v in (("summary",summary),("flows",flows),("windows",windows)):
        (out/(n+".json")).write_text(json.dumps(v,indent=2)+"\n")
    print(json.dumps(summary,separators=(",",":")))
    for name,f in flows.items():
        for i in f["instructions"]:
            print(name,json.dumps(i,separators=(",",":")))
    for name,ins in windows.items():
        for i in ins:
            print(name,json.dumps(i,separators=(",",":")))

if __name__ == "__main__":
    main()
