#!/usr/bin/env python3
"""AUD-951: map the shared global ADODB.Connection lifecycle and redact credentials."""
from __future__ import annotations
import argparse,csv,json,re,uuid
from bisect import bisect_right
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

CONSTRUCTOR_PATTERN=bytes.fromhex("68 A8 C0 4D 00 68 54 96 41 00 FF 15 9C 12 40 00")
GLOBAL_SLOT="0x004DC0A8";CLASS_DESCRIPTOR="0x00419654";CONNECTION_STRING_SLOT="0x004DC0AC"
CONNECTION15_IID="00000515-0000-0010-8000-00AA006D2EA4"

def parse_procedure_index(text):
    entries=[]
    for line in text.splitlines():
        m=re.search(r"(.+?)\s+Address:\s*([0-9A-Fa-f]{6,8})\s*$",line)
        if m:entries.append((int(m.group(2),16),m.group(1).strip()))
    entries.sort()
    return entries

def map_procedure(entries,va):
    starts=[x[0] for x in entries]
    i=bisect_right(starts,va)-1
    return entries[i][1] if i>=0 else "(no preceding procedure index entry)"

def extract_procedure(text,name):
    m=re.search(r"^(?:Public|Private)\s+(?:Sub|Function|Property)\s+"+re.escape(name)+r"\b",text,re.I|re.M)
    if not m:raise ValueError(f"procedure {name} not found")
    end=re.search(r"^End (?:Sub|Function|Property)\s*$",text[m.end():],re.I|re.M)
    if not end:raise ValueError(f"procedure {name} terminator not found")
    return text[m.start():m.end()+end.end()]

def va_bytes(pe,raw,va,size):
    off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
    return raw[off:off+size]

def utf16z_at_va(pe,raw,va,max_bytes=128):
    b=va_bytes(pe,raw,va,max_bytes)
    b=b[:len(b)-(len(b)%2)]
    return b.decode("utf-16le",errors="replace").split("\x00",1)[0]

def scan_constructor_sites(binary_path,procedure_index):
    raw=Path(binary_path).read_bytes()
    pe=pefile.PE(data=raw,fast_load=True)
    if pe.FILE_HEADER.Machine!=0x14c:raise ValueError("Sorteio.exe is not PE32 x86")
    section=next((s for s in pe.sections if s.Name.rstrip(b"\x00")==b".text"),None)
    if section is None:raise ValueError(".text section missing")
    lo=section.PointerToRawData;hi=lo+section.SizeOfRawData
    entries=parse_procedure_index(procedure_index)
    sites=[];pos=lo
    while True:
        pos=raw.find(CONSTRUCTOR_PATTERN,pos,hi)
        if pos<0:break
        va=pe.OPTIONAL_HEADER.ImageBase+section.VirtualAddress+(pos-lo)
        sites.append({"site_va":f"0x{va:08X}","procedure":map_procedure(entries,va),
          "global_slot":GLOBAL_SLOT,"class_descriptor":CLASS_DESCRIPTOR,"constructor_import_iat":"0x0040129C"})
        pos+=1
    return raw,pe,sites

def audit(binary_path,source_text,procedure_index_text,ado_xref_text,iat_text,connection_typelib,ado_chain):
    raw,pe,sites=scan_constructor_sites(binary_path,procedure_index_text)
    source=source_text
    helper=extract_procedure(source,"Proc_5_0_485DD0")
    transform=extract_procedure(source,"Proc_14_15_4AE070")
    global_open=extract_procedure(source,"Proc_14_13_4ACC40")
    data_env=extract_procedure(source,"Proc_1_0_47ACD0")
    required_helper=("GetSetting","SaveSetting","Nm_Server","Nm_Database","User","Password","StrConexao","driver={SQL SERVER}","UID=","PWD=","database=","Proc_004AE070")
    if not all(x.lower() in helper.lower() for x in required_helper):raise ValueError("connection settings helper evidence incomplete")
    if not all(x.lower() in transform.lower() for x in ("xor","hex","asc","chr")):raise ValueError("credential transform is not corroborated as XOR/hex")
    labels={"provider_set":("004ACD17","84"),"connection_string_set":("004ACD7B","24"),"open":("004ACDE3","50"),"state_get":("004ACE41","88")}
    for key,(va,slot) in labels.items():
        if not re.search(r"loc_"+va+r":\s*Unknown_VTable_Call\[[^\]]*\+0*"+slot+r"h",global_open,re.I):
            raise ValueError(f"Connection15 {key} label/slot not found")
    if "Set var_D4 = &H4DC0A8" not in global_open:raise ValueError("global connection receiver slot missing")
    if "Proc_00485DD0(var_D4, var_D4, eax)" not in global_open:raise ValueError("connection string helper call missing")
    if "4DC0AC" not in helper:raise ValueError("global StrConexao slot not referenced by settings helper")
    if not all(x in data_env for x in ("Data Source","Initial Catalog","User ID","Password")):
        raise ValueError("DataEnvironment property-bag settings not found")
    if "4DC0A8" in data_env:raise ValueError("DataEnvironment path unexpectedly references global connection slot")

    typelib_iid=connection_typelib["interface"]["iid"].upper()
    if typelib_iid!=CONNECTION15_IID:raise ValueError("Connection15 TypeLib IID mismatch")
    methods={(m["name"],m["invkind"]):m for m in connection_typelib["interface"]["methods"]}
    expected={("ConnectionString","PROPERTYPUT"):"0x24",("Provider","PROPERTYPUT"):"0x84",("Open","FUNC"):"0x50",("State","PROPERTYGET"):"0x88"}
    for key,slot in expected.items():
        if int(methods[key]["native_byte_offset"],16)!=int(slot,16):raise ValueError(f"Connection15 TypeLib offset mismatch for {key}")

    iat=list(csv.DictReader(iat_text.splitlines()))
    new2=next((r for r in iat if r["iat_va"].upper()=="0040129C"),None)
    if not new2 or new2["import_name"]!="__vbaNew2":raise ValueError("0040129C is not resolved to __vbaNew2")
    xrefs=list(csv.DictReader(ado_xref_text.splitlines()))
    open_rows=[r for r in xrefs if r["interface"]=="Connection15" and r["member"]=="Open"]
    byva={r["call_va"].upper():r for r in open_rows}
    if "004ACDE3" not in byva or "0047B5A6" not in byva:raise ValueError("expected Connection15.Open labels missing from ADO xref")

    provider=utf16z_at_va(pe,raw,0x0041DEB0)
    if provider!="SQLOLEDB":raise ValueError(f"unexpected Provider BSTR {provider!r}")
    iid=uuid.UUID(bytes_le=va_bytes(pe,raw,0x00418F44,16))
    if str(iid).upper()!=CONNECTION15_IID:raise ValueError("native IID at 00418F44 is not Connection15")
    md=Cs(CS_ARCH_X86,CS_MODE_32)
    off=pe.get_offset_from_rva(0x004ACD65-pe.OPTIONAL_HEADER.ImageBase)
    ins=list(md.disasm(raw[off:off+8],0x004ACD65))
    strcon_load=next((x for x in ins if x.address==0x004ACD65),None)
    if not strcon_load or strcon_load.mnemonic!="mov" or "0x4dc0ac" not in strcon_load.op_str.lower():
        raise ValueError("native ConnectionString source load at 004ACD65 not verified")
    off=pe.get_offset_from_rva(0x0047B5AE-pe.OPTIONAL_HEADER.ImageBase)
    env_ins=list(md.disasm(raw[off:off+8],0x0047B5AE))
    env_call=next((x for x in env_ins if x.address==0x0047B5AE),None)
    if not env_call or env_call.mnemonic!="call" or "0x50" not in env_call.op_str.lower():
        raise ValueError("DataEnvironment Connection.Open opcode not verified")
    off=pe.get_offset_from_rva(0x004ACDE2-pe.OPTIONAL_HEADER.ImageBase)
    global_ins=list(md.disasm(raw[off:off+8],0x004ACDE2))
    global_call=next((x for x in global_ins if x.address==0x004ACDE2),None)
    if not global_call or global_call.mnemonic!="call" or "0x50" not in global_call.op_str.lower():
        raise ValueError("global Connection.Open opcode not verified")

    if ado_chain["connection"]["descriptor_va"].upper()!="0x00419654" or ado_chain["connection"]["class_name"]!="ADODB.Connection":
        raise ValueError("AUD-945 does not confirm descriptor 00419654 as ADODB.Connection")
    if len(sites)!=60:raise ValueError(f"expected 60 global constructor sequences, found {len(sites)}")
    unique_procs=sorted({x["procedure"] for x in sites})
    if len(unique_procs)!=38:raise ValueError(f"expected 38 indexed procedures, found {len(unique_procs)}")

    settings_keys=["User","Password","Nm_Server","Nm_Database","StrConexao"]
    return {
      "format":"AUD-951-global-ado-connection-lifecycle-v1",
      "status":"GLOBAL_ADODB_CONNECTION_LIFECYCLE_MAPPED",
      "global_connection":{"global_slot":GLOBAL_SLOT,"class_descriptor":CLASS_DESCRIPTOR,"class_name":"ADODB.Connection",
        "constructor_iat":"0x0040129C","constructor_import":"__vbaNew2","lazy_constructor_sequence_count":len(sites),
        "indexed_procedure_count":len(unique_procs),"procedures":unique_procs,"constructor_sites":sites},
      "connection15_typelib":{"interface":connection_typelib["interface"]["name"],"iid":typelib_iid,
        "native_slots":{f"{n}.{k}":v for (n,k),v in expected.items()},"raw_oVft_normalization":"native byte offset = FUNCDESC.oVft / 2"},
      "global_open_sequence":{"procedure":"Proc_14_13_4ACC40","provider_set":{"label_va":"004ACD17","slot":"0x84","bstr_va":"0041DEB0","value":provider},
        "connection_string_set":{"label_va":"004ACD7B","slot":"0x24","global_bstr_pointer_slot":CONNECTION_STRING_SLOT,"native_load_va":"004ACD65"},
        "open":{"label_va":"004ACDE3","opcode_va":"004ACDE2","slot":"0x50","interface_iid_va":"00418F44","interface_iid":str(iid).upper()},
        "state_get":{"label_va":"004ACE41","slot":"0x88"},"helper":"Proc_5_0_485DD0"},
      "connection_settings":{"settings_section":"Conexao","keys":settings_keys,
        "connection_string_global_slot":CONNECTION_STRING_SLOT,
        "template":"driver={SQL SERVER};server=<server>;UID=<user>;PWD=<redacted>;database=<database>",
        "credential_handling":{"source":"VB6 GetSetting/SaveSetting","transform_procedure":"Proc_14_15_4AE070",
          "transform_classification":"reversible XOR/hex string obfuscation","credential_values_decoded":False,"credential_values_in_report":False}},
      "dataenvironment_connection":{"procedure":"Proc_1_0_47ACD0","open_callsite_label_va":"0047B5A6","actual_opcode_va":"0047B5AE",
        "receiver":"DataEnvironment-owned local connection object (frame slot -0x1CC)","global_slot_004DC0A8_used":False,
        "property_bag_fields":["Data Source","Initial Catalog","User ID","Password"],
        "interpretation":"Separate DataEnvironment connection path; do not conflate with the shared global Connection at 004DC0A8."},
      "counts":{"global_lazy_constructor_sequences":len(sites),"indexed_procedures":len(unique_procs),
        "connection15_open_catalog_rows":len(open_rows)},
      "limitations":["Credential values and any live registry settings were not read or decoded; the report intentionally redacts UID/PWD.",
        "The provider and connection-string template are recovered statically; no database connection was attempted.",
        "The literal combination Provider=SQLOLEDB and driver={SQL SERVER} is what the binary sets/builds; runtime compatibility was not tested.",
        "The Connection.Open call at 004ACDE3 passes three empty BSTR arguments; exact native placement of the optional Options=-1 argument remains a separate ABI detail.",
        "Procedure mapping for the 60 constructor patterns uses the nearest preceding procedure-index Address entry.",
        "The DataEnvironment-owned Connection.Open at 0047B5A6 is distinct from the shared global Connection object."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    for n in ("binary","source","procedure-index","ado-xref","iat","connection-typelib","ado-chain","out-json","out-csv"):
        ap.add_argument("--"+n,type=Path,required=True)
    a=ap.parse_args()
    r=audit(a.binary,a.source.read_text(encoding="cp1252",errors="replace"),a.procedure_index.read_text(encoding="cp1252",errors="replace"),
      a.ado_xref.read_text(encoding="utf-8-sig"),a.iat.read_text(encoding="utf-8-sig"),
      json.loads(a.connection_typelib.read_text(encoding="utf-8")),json.loads(a.ado_chain.read_text(encoding="utf-8")))
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.DictWriter(f,fieldnames=["site_va","procedure","global_slot","class_descriptor","constructor_import_iat"]);w.writeheader();w.writerows(r["global_connection"]["constructor_sites"])
    print(json.dumps({k:r[k] for k in ("status","counts","global_open_sequence","connection_settings","dataenvironment_connection")},indent=2))
if __name__=="__main__":main()
