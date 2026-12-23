#!/usr/bin/env python3
"""Validate versioned error-flow evidence; does not reconstruct from the uncommitted source dump."""
import argparse,csv,json,pathlib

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
 report={'status':'PASS_VERSIONED_ERROR_FLOW_EVIDENCE_INTEGRITY','source_reanalysis_performed':False,'procedure_rows':len(rows),'exception_handler_registrations':7,'shared_exception_handler_targets':['0040C696'],'onerror_registrations':7,'shared_onerror_iat_slots':['004010F8'],'resume_calls':14,'shared_resume_iat_slots':['0040107C'],'hresult_checks':79,'vba_end_calls':1,'source_sha256':summary['source']['sha256'],'limits':'Validates committed evidence only; original low-level source dump is not in the repository and this job does not reproduce the source analysis.'}
 a.out.mkdir(parents=True,exist_ok=False); (a.out/'validation.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8'); print(json.dumps(report,indent=2))
if __name__=='__main__': main()
