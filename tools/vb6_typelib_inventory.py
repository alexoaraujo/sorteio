#!/usr/bin/env python3
"""Inventário estático e genérico de TypeLib MSFT em arquivos PE.

Lê bytes de PE/OCX/DLL sem carregar o módulo, registrar COM ou executar código.
Emite JSON com TypeInfo/membros e CSV normalizado. A interpretação de flags,
tipos complexos e invkind é estrutural e deve ser validada contra a especificação
MSFT; nenhum binário é instanciado.
"""
from __future__ import annotations
import argparse
import csv
import json
import struct
import sys
import uuid
from pathlib import Path

VT = {0:"EMPTY",1:"NULL",2:"I2",3:"I4",4:"R4",5:"R8",6:"CY",7:"DATE",
      8:"BSTR",9:"DISPATCH",10:"ERROR",11:"BOOL",12:"VARIANT",13:"UNKNOWN",
      14:"DECIMAL",24:"VOID",25:"HRESULT",26:"PTR",27:"SAFEARRAY",
      28:"CARRAY",29:"USERDEFINED",36:"RECORD"}
INVKIND = {1:"FUNC",2:"PROPERTYGET",4:"PROPERTYPUT",8:"PROPERTYPUTREF"}
FUNCKIND = {0:"VIRTUAL",1:"PUREVIRTUAL",2:"NONVIRTUAL",3:"STATIC",4:"DISPATCH"}
PARAM_FLAGS = {1:"IN",2:"OUT",4:"LCID",8:"RETVAL",16:"OPTIONAL",32:"HAS_DEFAULT"}

def u16(b,o): return struct.unpack_from("<H",b,o)[0]
def u32(b,o): return struct.unpack_from("<I",b,o)[0]
def i32(b,o): return struct.unpack_from("<i",b,o)[0]

class UnsupportedTypelibFormat(ValueError):
    def __init__(self, format_name: str, payload: bytes, metadata: dict):
        super().__init__(f"recurso TypeLib {format_name} encontrado; formato não suportado")
        self.format_name = format_name
        self.payload = payload
        self.metadata = metadata

def checked_slice(data: bytes, off: int, size: int, what: str) -> bytes:
    if off < 0 or size < 0 or off + size > len(data):
        raise ValueError(f"{what}: intervalo fora do arquivo (off={off}, size={size})")
    return data[off:off+size]

def rva_to_offset(rva: int, sections: list[dict]) -> int | None:
    for s in sections:
        span=max(s["virtual_size"],s["raw_size"])
        if s["va"] <= rva < s["va"]+span:
            delta=rva-s["va"]
            if delta < s["raw_size"]: return s["raw"]+delta
    return None

def extract_typelib_resources(pe: bytes) -> tuple[list, list, dict]:
    if len(pe)<0x40 or pe[:2]!=b"MZ": raise ValueError("DOS/PE header ausente")
    peoff=u32(pe,0x3c)
    checked_slice(pe,peoff,24,"PE header")
    if pe[peoff:peoff+4]!=b"PE\0\0": raise ValueError("assinatura PE inválida")
    nsec=u16(pe,peoff+6); opt_size=u16(pe,peoff+20); opt=peoff+24
    magic=u16(pe,opt)
    if magic==0x10b: dd=opt+96
    elif magic==0x20b: dd=opt+112
    else: raise ValueError(f"Optional Header desconhecido: 0x{magic:04X}")
    rrva=u32(pe,dd+16); rsize=u32(pe,dd+20)
    base={"resource_rva":rrva,"resource_directory_size":rsize}
    if rrva == 0 or rsize == 0: return [],[],base
    st=opt+opt_size; sections=[]
    for i in range(nsec):
        o=st+i*40; checked_slice(pe,o,40,"section header")
        sections.append({"virtual_size":u32(pe,o+8),"va":u32(pe,o+12),
                         "raw_size":u32(pe,o+16),"raw":u32(pe,o+20)})
    root=rva_to_offset(rrva,sections)
    if root is None: raise ValueError("Resource directory RVA não mapeável")
    found=[]; unsupported=[]; visited=set()
    def resource_name(raw):
        if not raw&0x80000000: return raw&0xffff
        p=root+(raw&0x7fffffff); n=u16(checked_slice(pe,p,2,"resource name"),0)
        return checked_slice(pe,p+2,n*2,"resource name").decode("utf-16le","replace")
    def walk(directory,depth=0):
        if depth>8 or directory in visited: return
        visited.add(directory)
        hdr=checked_slice(pe,directory,16,"resource directory")
        count=u16(hdr,12)+u16(hdr,14)
        for i in range(count):
            e=directory+16+i*8; checked_slice(pe,e,8,"resource entry")
            name=resource_name(u32(pe,e)); child=u32(pe,e+4)
            if child&0x80000000:
                walk(root+(child&0x7fffffff),depth+1)
            else:
                de=root+child; checked_slice(pe,de,16,"resource data entry")
                rva=u32(pe,de); size=u32(pe,de+4); off=rva_to_offset(rva,sections)
                if off is not None and size:
                    blob=checked_slice(pe,off,size,"resource payload")
                    if blob.startswith(b"MSFT"): found.append((blob,[name],off,size))
                    elif blob.startswith(b"SLTG"): unsupported.append((blob,[name],off,size))
    walk(root)
    found.sort(key=lambda x:(x[2],x[3]))
    unsupported.sort(key=lambda x:(x[2],x[3]))
    base.update({"msft_resource_count":len(found),"sltg_resource_count":len(unsupported)})
    return found,unsupported,base


def extract_msft_resource(pe: bytes) -> tuple[bytes,dict]:
    found,unsupported,base=extract_typelib_resources(pe)
    if not found:
        if unsupported:
            blob,path,off,size=unsupported[0]
            raise UnsupportedTypelibFormat("SLTG",blob,{**base,"resource_path":path,"file_offset":off,"size":size})
        raise ValueError("recurso MSFT TypeLib não encontrado")
    blob,path,off,size=found[0]
    return blob,{**base,"resource_path":path,"file_offset":off,"size":size}

def read_name(segment: bytes, off: int):
    if off<0 or off+12>len(segment): return None
    n=u32(segment,off+8)&0xff
    if off+12+n>len(segment): return None
    return segment[off+12:off+12+n].decode("cp1252","replace")

def decode_type(raw: int, tdesc: bytes) -> str:
    if raw&0x80000000:
        vt=raw&0x0fff
        return VT.get(vt,f"VARTYPE_0x{vt:04X}")
    if raw<0 or raw+8>len(tdesc): return f"TDESC_OFFSET_0x{raw:X}"
    vt=u16(tdesc,raw); union=u16(tdesc,raw+2); inner=u16(tdesc,raw+4)
    if vt==26:
        prefix="ByRef " if union&0x4000 or union&0x8000 else ""
        if union&0x2000: return prefix+f"SAFEARRAY({VT.get(inner,hex(inner))})"
        return prefix+VT.get(inner,f"VARTYPE_0x{inner:04X}")
    if vt==27: return f"SAFEARRAY({VT.get(inner,hex(inner))})"
    return f"{VT.get(vt,hex(vt))}; union=0x{union:04X}; inner={inner}"

def parse_var_record(data: bytes, offset: int, tdesc: bytes) -> dict:
    checked_slice(data,offset,20,"MSFT_VarRecord")
    info=u32(data,offset); length=info&0xffff
    if length<20: raise ValueError(f"MSFT_VarRecord com tamanho inválido: {length}")
    checked_slice(data,offset,length,"MSFT_VarRecord")
    datatype=i32(data,offset+4); var_flags=u32(data,offset+8)
    varkind=struct.unpack_from("<h",data,offset+12)[0]
    vardesc_size=struct.unpack_from("<h",data,offset+14)[0]
    offs_value=i32(data,offset+16)
    return {"datatype":decode_type(datatype,tdesc),
        "raw_datatype":f"0x{datatype & 0xFFFFFFFF:08X}","flags":var_flags,
        "varkind":varkind,"vardesc_size":vardesc_size,
        "offs_value":offs_value,"record_size":length}

def member_name_table_offset(mem: int, block_size: int, function_count: int, variable_count: int) -> int:
    """Offset of the name-offset array after all function and variable MEMBERIDs."""
    return mem + 4 + block_size + (function_count + variable_count) * 4

def parse_msft(data: bytes) -> dict:
    if len(data)<0x54 or data[:4]!=b"MSFT": raise ValueError("cabeçalho MSFT inválido")
    flags=u32(data,0x14)
    count=u32(data,0x20)
    if count>4096: raise ValueError(f"TypeInfo count implausível: {count}")
    offsets=[u32(checked_slice(data,0x54+i*4,4,"TypeInfo offset"),0) for i in range(count)]
    # HELPDLLFLAG (0x100) inserts one DWORD after the TypeInfo offset table.
    segbase=0x54+count*4+(4 if flags&0x100 else 0)
    segments=[]
    for i in range(15):
        p=segbase+i*16; checked_slice(data,p,8,"segment descriptor")
        off,size=u32(data,p),u32(data,p+4)
        if size: checked_slice(data,off,size,f"segmento {i}")
        segments.append((off,size))
    def seg(i):
        off,size=segments[i]; return data[off:off+size]
    tseg,nseg,gseg,dseg=seg(0),seg(7),seg(5),seg(9)
    # The first GUID-table entry is the library GUID (LIBID); subsequent
    # entries are referenced by TypeInfo GUID offsets.
    library_guid=str(uuid.UUID(bytes_le=gseg[:16])) if len(gseg)>=16 else None
    typeinfos=[]
    for idx,rel in enumerate(offsets):
        if rel+0x60>len(tseg):
            typeinfos.append({"index":idx,"parse_error":"TypeInfo header truncado"}); continue
        mem=i32(tseg,rel+4); nfunc=u16(tseg,rel+0x18); nvars=u16(tseg,rel+0x1a)
        guidpos=i32(tseg,rel+0x2c); flags=u32(tseg,rel+0x30)
        nameoff=i32(tseg,rel+0x34); cbvft=u16(tseg,rel+0x4e)
        type_name=read_name(nseg,nameoff)
        iid=str(uuid.UUID(bytes_le=gseg[guidpos:guidpos+16])) if 0<=guidpos<=len(gseg)-16 else None
        if type_name is None and iid==library_guid and nfunc==0xFFFF and nvars==0xFFFF:
            typeinfos.append({"index":idx,"name":None,"iid":iid,
                "flags":f"0x{flags:08X}","function_count_declared":nfunc,
                "function_count_parsed":0,"variable_count_declared":nvars,
                "variable_count_parsed":0,"cbSizeVft":cbvft,
                "members":[],"variables":[],"record_kind":"library_guid_sentinel",
                "parse_error":"library GUID sentinel entry"})
            continue
        # Some registered MSDE builds include an anonymous module/global
        # TypeInfo entry with no name or GUID and a null member-block pointer.
        # Its declared counts are non-zero, but offset zero points at the MSFT
        # file header, not at a FUNCDESC/VARDESC block. Preserve the metadata
        # and continue parsing the named interfaces rather than dereferencing
        # the resource header as a member block.
        if type_name is None and iid is None and mem == 0 and (nfunc or nvars):
            typeinfos.append({"index":idx,"name":None,"iid":None,
                "flags":f"0x{flags:08X}","function_count_declared":nfunc,
                "function_count_parsed":0,"variable_count_declared":nvars,
                "variable_count_parsed":0,"cbSizeVft":cbvft,
                "members":[],"variables":[],
                "record_kind":"anonymous_typeinfo_null_member_block",
                "member_block_offset":mem,"name_offset":nameoff,"guid_offset":guidpos,
                "parse_error":"anonymous TypeInfo has no name/IID and null member-block offset; members not decoded"})
            continue
        if nfunc>4096 or nvars>4096:
            typeinfos.append({"index":idx,"name":type_name,"iid":iid,
                "flags":f"0x{flags:08X}","function_count_declared":nfunc,
                "function_count_parsed":0,"variable_count_declared":nvars,
                "variable_count_parsed":0,"cbSizeVft":cbvft,
                "members":[],"variables":[],
                "parse_error":"implausible function/variable count"})
            continue
        members=[]
        # TypeInfos without functions/variables may carry a sentinel or stale
        # member-block pointer. Do not dereference it when the declared counts
        # are both zero (seen in valid MSFT resources such as RichTx32).
        if (nfunc or nvars) and mem>=0 and mem+4<=len(data):
            block=u32(data,mem); p=mem+4; parsed=[]
            block_end=mem+4+block
            checked_slice(data,mem,4+block,"bloco de funções/variáveis")
            for fi in range(min(nfunc,4096)):
                if p+24>block_end: break
                info=u32(data,p); length=info&0xffff
                if length<24 or p+length>block_end: break
                ret=u32(data,p+4); vto=u16(data,p+12)&0xfffe
                fk=u32(data,p+16); nargs=u16(data,p+20)
                if nargs>256: break
                param_start=p+length-nargs*12
                if param_start<p+24: break
                params=[]
                for pi in range(nargs):
                    q=param_start+pi*12
                    pt=u32(data,q); pn=i32(data,q+4); pf=u32(data,q+8)
                    params.append({"name":read_name(nseg,pn),"type":decode_type(pt,dseg),
                        "raw_type":f"0x{pt:08X}","flags":pf,
                        "flag_names":[v for bit,v in PARAM_FLAGS.items() if pf&bit]})
                parsed.append({"return_type":decode_type(ret,dseg),
                    "vtable_offset":f"0x{vto:04X}","funckind":fk&7,
                    "funckind_name":FUNCKIND.get(fk&7,"UNKNOWN"),
                    "invkind":(fk>>3)&15,"invkind_name":INVKIND.get((fk>>3)&15,"UNKNOWN"),
                    "params":params})
                p+=length
            parsed_vars=[]
            for vi in range(min(nvars,4096)):
                if p+20>block_end: break
                try: var_record=parse_var_record(data,p,dseg)
                except ValueError: break
                if p+var_record["record_size"]>block_end: break
                parsed_vars.append(var_record)
                p+=var_record["record_size"]
            mstart=mem+4+block; nstart=member_name_table_offset(mem,block,nfunc,nvars)
            for fi,m in enumerate(parsed):
                if mstart+fi*4+4>len(data) or nstart+fi*4+4>len(data): break
                memid=u32(data,mstart+fi*4); mnoff=i32(data,nstart+fi*4)
                m.update({"name":read_name(nseg,mnoff),"memberid":memid,
                          "dispid":f"0x{memid:08X}"})
                members.append(m)
            variables=[]
            for vi,var in enumerate(parsed_vars):
                ix=nfunc+vi
                if mstart+ix*4+4>len(data) or nstart+ix*4+4>len(data): break
                memid=u32(data,mstart+ix*4); mnoff=i32(data,nstart+ix*4)
                var.update({"name":read_name(nseg,mnoff),"memberid":memid,
                            "dispid":f"0x{memid:08X}"})
                variables.append(var)
        else:
            variables=[]
            parsed_vars=[]
        typeinfos.append({"index":idx,"name":type_name,"iid":iid,
            "flags":f"0x{flags:08X}","function_count_declared":nfunc,
            "function_count_parsed":len(members),"variable_count_declared":nvars,
            "variable_count_parsed":len(variables),
            "cbSizeVft":cbvft,"members":members,"variables":variables})
    return {"format":"MSFT","library_guid":library_guid,
            "typeinfo_count":count,"typeinfos":typeinfos}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--binary",action="append",required=True,metavar="NAME=PATH",
                    help="PE/OCX/DLL a analisar; pode ser repetido")
    ap.add_argument("--typelib",action="append",default=[],metavar="NAME=PATH",
                    help="TypeLib MSFT avulsa (não embutida em PE); pode ser repetida")
    ap.add_argument("--out",type=Path,default=Path("vb6-typelib-report"))
    ap.add_argument("--skip-no-typelib",action="store_true",help="ignora PE sem recurso MSFT TypeLib; erros de parse de recursos encontrados continuam fatais")
    args=ap.parse_args()
    args.out.mkdir(parents=True,exist_ok=True)
    reports=[]
    skipped=[]
    sltg_resources=[]
    unsupported_msft_resources=[]
    for spec in args.binary:
        if "=" not in spec: ap.error("--binary exige NAME=PATH")
        name,path_text=spec.split("=",1); path=Path(path_text)
        raw=path.read_bytes()
        digest=__import__("hashlib").sha256(raw).hexdigest()
        msft_resources,sltg_payloads,base_meta=extract_typelib_resources(raw)
        if not msft_resources and not sltg_payloads:
            if args.skip_no_typelib:
                skipped.append({"binary_name":name,"path":str(path),"file_size":len(raw),
                    "sha256":digest,"reason":"no MSFT/SLTG TypeLib resource"})
                continue
            raise ValueError(f"{name}: recurso MSFT/SLTG TypeLib não encontrado")
        for index,(tlb,resource_path,file_offset,size) in enumerate(msft_resources):
            suffix=f"#MSFT-{index+1}" if len(msft_resources)>1 else ""
            meta={**base_meta,"resource_path":resource_path,"file_offset":file_offset,"size":size,"format":"MSFT"}
            try:
                parsed=parse_msft(tlb)
            except ValueError as exc:
                extracted=args.out/"unsupported-msft-resources"/(name+f"-MSFT-{index+1}.msft")
                extracted.parent.mkdir(parents=True,exist_ok=True)
                extracted.write_bytes(tlb)
                unsupported_msft_resources.append({"binary_name":name,"resource_index":index+1,
                    "source_path":str(path),"extracted_path":str(extracted),"file_size":len(raw),
                    "sha256":digest,"resource_size":size,"resource":meta,"error":str(exc)})
                continue
            reports.append({"binary_name":name+suffix,"container_name":name,"path":str(path),
                "file_size":len(raw),"sha256":digest,"resource":meta,"typelib":parsed})
        extracted_paths=[]
        for index,(payload,resource_path,file_offset,size) in enumerate(sltg_payloads):
            suffix=f"-{index+1}" if len(sltg_payloads)>1 else ""
            sltg_path=args.out/"sltg-resources"/(name+suffix+".sltg")
            sltg_path.parent.mkdir(parents=True,exist_ok=True)
            sltg_path.write_bytes(payload)
            extracted_paths.append(str(sltg_path))
            sltg_resources.append({"binary_name":name,"source_path":str(path),"extracted_path":str(sltg_path),
                "file_size":len(raw),"sha256":digest,"format":"SLTG",
                "resource":{**base_meta,"resource_path":resource_path,"file_offset":file_offset,"size":size,"format":"SLTG"}})
        if not msft_resources and sltg_payloads:
            skipped.append({"binary_name":name,"path":str(path),"file_size":len(raw),"sha256":digest,
                "reason":"unsupported SLTG TypeLib format","extracted_path":";".join(extracted_paths)})
    for spec in args.typelib:
        if "=" not in spec: ap.error("--typelib exige NAME=PATH")
        name,path_text=spec.split("=",1); path=Path(path_text)
        raw=path.read_bytes()
        if raw.startswith(b"SLTG"):
            if not args.skip_no_typelib: raise ValueError(f"{name}: TypeLib avulsa SLTG não suportada")
            sltg_path=args.out/"sltg-resources"/(name+".sltg")
            sltg_path.parent.mkdir(parents=True,exist_ok=True)
            sltg_path.write_bytes(raw)
            digest=__import__("hashlib").sha256(raw).hexdigest()
            sltg_resources.append({"binary_name":name,"source_path":str(path),"extracted_path":str(sltg_path),
                "file_size":len(raw),"sha256":digest,"format":"SLTG","resource":{"format":"raw standalone SLTG TypeLib"}})
            skipped.append({"binary_name":name,"path":str(path),"file_size":len(raw),"sha256":digest,
                "reason":"unsupported SLTG TypeLib format","extracted_path":str(sltg_path)})
            continue
        if not raw.startswith(b"MSFT"):
            if args.skip_no_typelib:
                skipped.append({"binary_name":name,"path":str(path),"file_size":len(raw),"sha256":__import__("hashlib").sha256(raw).hexdigest(),"reason":"raw TypeLib is not MSFT format"})
                continue
            raise ValueError(f"{name}: TypeLib avulsa não está no formato MSFT")
        parsed=parse_msft(raw)
        reports.append({"binary_name":name,"path":str(path),"file_size":len(raw),
            "sha256":__import__("hashlib").sha256(raw).hexdigest(),
            "resource":{"format":"raw MSFT TypeLib; not embedded in PE"},"typelib":parsed})
    result={"schema":"vb6-static-msft-typelib-inventory-v1",
            "safety":"bytes-only; no module loading, COM activation, registration or execution",
            "binaries":reports,"skipped_binaries":skipped,"sltg_resources":sltg_resources,"unsupported_msft_resources":unsupported_msft_resources,"candidate_binary_count":len(args.binary)+len(args.typelib)}
    args.out.mkdir(parents=True,exist_ok=True)
    (args.out/"typelib-inventory.json").write_text(json.dumps(result,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    with (args.out/"typelib-members.csv").open("w",newline="",encoding="utf-8-sig") as f:
        fields=["binary_name","typeinfo","iid","record_kind","member","dispid","invkind","invkind_name",
                "varkind","datatype","var_flags","vtable_offset","return_type","parameters",
                "function_count_declared","function_count_parsed","variable_count_declared","variable_count_parsed"]
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader()
        for b in reports:
            for ti in b["typelib"]["typeinfos"]:
                for m in ti.get("members",[]):
                    w.writerow({"binary_name":b["binary_name"],"typeinfo":ti.get("name"),
                        "iid":ti.get("iid"),"record_kind":"FUNCTION","member":m.get("name"),"dispid":m.get("dispid"),
                        "invkind":m.get("invkind"),"invkind_name":m.get("invkind_name"),
                        "vtable_offset":m.get("vtable_offset"),"return_type":m.get("return_type"),
                        "parameters":json.dumps(m.get("params",[]),ensure_ascii=False),
                        "function_count_declared":ti.get("function_count_declared"),
                        "function_count_parsed":ti.get("function_count_parsed"),
                        "variable_count_declared":ti.get("variable_count_declared"),
                        "variable_count_parsed":ti.get("variable_count_parsed")})
                for var in ti.get("variables",[]):
                    w.writerow({"binary_name":b["binary_name"],"typeinfo":ti.get("name"),
                        "iid":ti.get("iid"),"record_kind":"VARIABLE","member":var.get("name"),
                        "dispid":var.get("dispid"),"varkind":var.get("varkind"),
                        "datatype":var.get("datatype"),"var_flags":var.get("flags"),
                        "function_count_declared":ti.get("function_count_declared"),
                        "function_count_parsed":ti.get("function_count_parsed"),
                        "variable_count_declared":ti.get("variable_count_declared"),
                        "variable_count_parsed":ti.get("variable_count_parsed")})
    print(json.dumps({"binaries":len(reports),"skipped_no_msft_typelib":len(skipped),"candidate_binary_count":len(args.binary)+len(args.typelib),
        "typeinfos":sum(x["typelib"]["typeinfo_count"] for x in reports),
        "functions":sum(len(t.get("members",[])) for x in reports for t in x["typelib"]["typeinfos"]),
        "variables":sum(len(t.get("variables",[])) for x in reports for t in x["typelib"]["typeinfos"]),
        "output":str(args.out)},ensure_ascii=False))

if __name__=="__main__": main()
