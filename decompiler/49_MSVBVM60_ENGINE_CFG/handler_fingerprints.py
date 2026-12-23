#!/usr/bin/env python3
"""Conservative structural fingerprints for MSVBVM60 opcode handlers; no semantic guesses."""
import argparse,csv,json,pathlib,collections

def main():
 p=argparse.ArgumentParser(); p.add_argument('--graph',required=True,type=pathlib.Path); p.add_argument('--handlers',required=True,type=pathlib.Path); p.add_argument('--out',required=True,type=pathlib.Path); a=p.parse_args()
 g=json.loads(a.graph.read_text(encoding='utf-8')); hs=json.loads(a.handlers.read_text(encoding='utf-8'))
 ins={x['va']:x for x in g['instructions']}; byfrom=collections.defaultdict(list)
 for e in g['edges']:
  if e['kind']!='opcode_dispatch': byfrom[e['from']].append(e)
 handler_entries={h['target'] for h in hs}; dispatch=set(g['dispatch_sites']); indirect={x['va'] for x in g['indirect_exits']}; callmap=collections.defaultdict(list)
 for c in g['calls']: callmap[c['site']].append(c['target'])
 rows=[]
 for h in hs:
  entry=h['target']; seen=set(); todo=[entry]; branch_nodes=call_sites=0; external_targets=set(); terminal=collections.Counter(); mnemonic=collections.Counter(); mem=collections.Counter(); regwrites=collections.Counter()
  while todo:
   n=todo.pop()
   if n in seen or n not in ins: continue
   seen.add(n); x=ins[n]; m=x['mnemonic']; op=x['op_str']; mnemonic[m]+=1
   if '[' in op: mem[m]+=1
   if m.startswith('j'): branch_nodes+=1
   if n in callmap: call_sites+=len(callmap[n])
   # Stop at another handler entry: shared tails are reported, not silently merged.
   if n != entry and n in handler_entries:
    terminal['other_handler_entry']+=1; continue
   if n in dispatch:
    terminal['dispatch_site']+=1; continue
   if n in indirect:
    terminal['indirect_exit']+=1; continue
   es=byfrom.get(n,[])
   if not es:
    terminal['no_direct_successor']+=1; continue
   for e in es:
    if e['kind']=='unconditional_jump' and e['to'] not in ins: external_targets.add(e['to']); terminal['outside_graph']+=1
    elif e['to'] in ins: todo.append(e['to'])
    else: terminal['outside_graph']+=1
  rows.append({'target':entry,'opcodes':','.join(f'{v:02X}' for v in h['opcodes']),'opcode_count':len(h['opcodes']),'reachable_direct_cfg_instructions':len(seen),'conditional_or_unconditional_branches':branch_nodes,'direct_call_sites':call_sites,'dispatch_terminals':terminal['dispatch_site'],'indirect_exit_terminals':terminal['indirect_exit'],'other_handler_entry_terminals':terminal['other_handler_entry'],'other_terminals':sum(v for k,v in terminal.items() if k not in ('dispatch_site','indirect_exit','other_handler_entry')),'top_mnemonics':';'.join(f'{k}:{v}' for k,v in mnemonic.most_common(6)),'memory_instruction_counts':';'.join(f'{k}:{v}' for k,v in mem.most_common(5)),'scope':'direct intra-ENGINE graph only; opcode_dispatch edges excluded; not semantic classification'})
 a.out.mkdir(parents=True,exist_ok=False)
 with (a.out/'handler-fingerprints.csv').open('w',newline='',encoding='utf-8') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
 summary={'status':'PASS_HANDLER_STRUCTURAL_FINGERPRINTS','semantic_status':'NO_OPCODE_SEMANTICS_ASSIGNED','handler_count':len(rows),'unique_handler_targets':len({r['target'] for r in rows}),'direct_cfg_instruction_total':sum(r['reachable_direct_cfg_instructions'] for r in rows),'direct_call_site_total':sum(r['direct_call_sites'] for r in rows),'dispatch_edge_count_excluded':g['dispatch_edge_count'],'dispatch_sites':len(dispatch),'other_handler_entry_boundary_count':sum(r['other_handler_entry_terminals'] for r in rows),'all_targets_have_rows':len(rows)==g['unique_handler_count'],'source_graph_instruction_count':g['instruction_count'],'scope':'Per-entry reachability over existing direct CFG edges; excludes all opcode-dispatch edges and does not follow calls. Shared instruction tails may appear in multiple handler rows.'}
 assert summary['all_targets_have_rows']
 (a.out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8')
 print(json.dumps(summary,indent=2))
if __name__=='__main__': main()
