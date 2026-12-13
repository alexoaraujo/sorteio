#!/usr/bin/env python3
"""Extrai TypeLib MSFT de OCXs VB6 e correlaciona DISPIDs no listing do formulário.

Somente biblioteca padrão do Python. Não carrega nem executa os OCXs.
"""

from __future__ import annotations
import argparse
import json
import re
import struct
import uuid
from pathlib import Path

VT = {0:"EMPTY",1:"NULL",2:"I2/Integer",3:"I4/Long",4:"R4",5:"R8",6:"CY",
      7:"DATE",8:"BSTR",9:"DISPATCH",10:"ERROR",11:"BOOL/Boolean",
      12:"VARIANT",13:"UNKNOWN",14:"DECIMAL",24:"VOID",25:"HRESULT",
      26:"PTR",27:"SAFEARRAY",28:"CARRAY",29:"USERDEFINED",36:"RECORD"}
GETTERS = {0x39C:"Bilhete/ctrlCartela15",0x3D0:"Painel/ctrlPainel"}
DISPIDS = {
  0x60030009:("ctrlCartela15","Inicializa"),
  0x6003000A:("ctrlCartela15","TrocaCores"),
  0x6003000D:("ctrlCartela15","NumerosCartela"),
  0x6003000E:("ctrlCartela15","Sorteado"),
  0x60030005:("ctrlPainel","Bola"),
  0x60030006:("ctrlPainel","ZeraPainel"),
  0x68030000:("ambiguous","CorNaoSorteada/CorArmado_Fundo"),
  0x68030001:("ambiguous","CorUltimaSorteada/CorArmado_Numero"),
  0x68030002:("ambiguous","CorSorteada/CorSorteado_Fundo"),
}

def u16(b,o): return struct.unpack_from("<H",b,o)[0]
def u32(b,o): return struct.unpack_from("<I",b,o)[0]
def i32(b,o): return struct.unpack_from("<i",b,o)[0]

def rva_off(rva, sections):
    for s in sections:
        span=max(s["vsize"],s["rawsize"])
        if s["va"] <= rva < s["va"]+span:
            delta=rva-s["va"]
            if delta < s["rawsize"]: return s["raw"]+delta
    return None

def typelib_resource(pe):
    peoff=u32(pe,0x3c)
    if pe[peoff:peoff+4] != b"PE\0\0": raise ValueError("PE inválido")
    nsec=u16(pe,peoff+6); opt=peoff+24; magic=u16(pe,opt)
    dd=opt+(96 if magic==0x10b else 112)
    rrva=u32(pe,dd+16); rsize=u32(pe,dd+20)
    st=opt+u16(pe,peoff+20); sections=[]
    for i in range(nsec):
        o=st+i*40
        sections.append({"vsize":u32(pe,o+8),"va":u32(pe,o+12),
                         "rawsize":u32(pe,o+16),"raw":u32(pe,o+20)})
    root=rva_off(rrva,sections)
    if root is None: raise ValueError("Resource RVA não mapeável")
    found=[]
    def resname(raw):
        if not raw&0x80000000: return raw&0xffff
        p=root+(raw&0x7fffffff); n=u16(pe,p)
        return pe[p+2:p+2+n*2].decode("utf-16le","replace")
    def walk(d,prefix):
        for i in range(u16(pe,d+12)+u16(pe,d+14)):
            e=d+16+i*8; name=resname(u32(pe,e)); child=u32(pe,e+4)
            if child&0x80000000:
                walk(root+(child&0x7fffffff),prefix+[name])
            else:
                de=root+child; rva=u32(pe,de); size=u32(pe,de+4)
                off=rva_off(rva,sections)
                if off is not None and size:
                    blob=pe[off:off+size]
                    if blob.startswith(b"MSFT"): found.append((blob,prefix+[name],off,size))
    walk(root,[])
    if not found: raise ValueError("TYPELIB/MSFT não encontrado")
    blob,path,off,size=found[0]
    return blob,{"resource_path":path,"file_offset":off,"size":size,
                 "resource_rva":rrva,"resource_directory_size":rsize}

def name_at(seg,off):
    if off<0 or off+12>len(seg): return None
    n=u32(seg,off+8)&0xff
    return seg[off+12:off+12+n].decode("cp1252","replace")

def type_name(raw,tdesc):
    if raw&0x80000000:
        vt=raw&0x0fff
        return VT.get(vt,f"VARTYPE_0x{vt:04X}")
    if raw+8>len(tdesc): return f"TDESC_OFFSET_0x{raw:X}"
    vt=u16(tdesc,raw); union=u16(tdesc,raw+2); inner=u16(tdesc,raw+4)
    if vt==26:
        if union&0x2000: return f"ByRef SAFEARRAY({VT.get(inner,hex(inner))})"
        if union&0x4000 or union&0x8000: return f"ByRef {VT.get(inner,hex(inner))}"
        if union==0x7fff and inner==0x20: return "ByRef OLE_COLOR (stdole alias)"
        return f"PTR({VT.get(inner,hex(inner))}; union=0x{union:04X})"
    if vt==27: return f"SAFEARRAY({VT.get(inner,hex(inner))})"
    return f"{VT.get(vt,hex(vt))}; union=0x{union:04X}; inner={inner}"

def override_sig(ti,name):
    if ti=="_ctrlCartela15":
        return {"Inicializa":"6 x Optional ByRef Variant",
                "TrocaCores":"8 x Optional ByRef Variant",
                "NumerosCartela":"ByRef SAFEARRAY(BSTR), Integer, Optional ByRef BSTR",
                "Sorteado":"ByVal Long"}.get(name, "Property Let ByRef OLE_COLOR / Get Long" if name.startswith("Cor") else None)
    if ti=="_ctrlPainel":
        if name in ("CorSorteada","CorUltimaSorteada","CorNaoSorteada"): return "Property Let ByRef Variant"
        if name=="Bola": return "ByRef Integer, ByRef Boolean"
        if name=="ZeraPainel": return "sem parâmetros"
    return None

def parse_msft(t):
    if t[:4]!=b"MSFT": raise ValueError("MSFT inválido")
    n=u32(t,0x20); offsets=[u32(t,0x54+i*4) for i in range(n)]
    sd=0x54+n*4; seg=[]
    for i in range(15):
        o=sd+i*16; seg.append((u32(t,o),u32(t,o+4)))
    tseg=t[seg[0][0]:seg[0][0]+seg[0][1]]
    nseg=t[seg[7][0]:seg[7][0]+seg[7][1]]
    gseg=t[seg[5][0]:seg[5][0]+seg[5][1]]
    dseg=t[seg[9][0]:seg[9][0]+seg[9][1]]
    out=[]
    for ti,rel in enumerate(offsets):
        if rel+0x60>len(tseg): continue
        mem=i32(tseg,rel+4); nf=u16(tseg,rel+0x18)
        guidpos=i32(tseg,rel+0x2c); flags=u32(tseg,rel+0x30)
        noff=i32(tseg,rel+0x34); cbvft=u16(tseg,rel+0x4e)
        name=name_at(nseg,noff)
        iid=str(uuid.UUID(bytes_le=gseg[guidpos:guidpos+16])) if 0<=guidpos<=len(gseg)-16 else None
        members=[]
        if mem>=0 and mem+4<=len(t):
            block=u32(t,mem); p=mem+4; recs=[]
            for fi in range(nf):
                if p+24>len(t): break
                info=u32(t,p); length=info&0xffff
                if length<24 or p+length>len(t): break
                dt=u32(t,p+4); vto=u16(t,p+12)&0xfffe
                fk=u32(t,p+16); nargs=u16(t,p+20); params=[]
                ps=p+length-nargs*12
                for pi in range(nargs):
                    q=ps+pi*12; ptype=u32(t,q); pname=i32(t,q+4); pf=u32(t,q+8)
                    params.append({"name":name_at(nseg,pname),"type":type_name(ptype,dseg),
                                   "raw_type":f"0x{ptype:08X}","flags":pf,
                                   "retval":bool(pf&8),"optional":bool(pf&0x10)})
                recs.append({"return_type":type_name(dt,dseg),"vtable_offset":f"0x{vto:04X}",
                             "funckind":fk&7,"invkind":(fk>>3)&15,"params":params})
                p+=length
            mstart=mem+4+block; nstart=mstart+nf*4
            for fi,r in enumerate(recs):
                if mstart+fi*4+4>len(t): break
                memid=u32(t,mstart+fi*4); nameoff=i32(t,nstart+fi*4)
                r.update({"name":name_at(nseg,nameoff),"dispid":f"0x{memid:08X}",
                          "memberid":memid,"signature_override":override_sig(name or "",name_at(nseg,nameoff) or "")})
                members.append(r)
        out.append({"name":name,"iid":iid,"flags":f"0x{flags:08X}",
                    "function_count":nf,"cbSizeVft":cbvft,"members":members})
    return {"typeinfo_count":n,"typeinfos":out}

def scan_form(text):
    lines=text.splitlines(); proc=None; out=[]
    for i,line in enumerate(lines):
        mproc=re.match(r"^(?:Private|Public|Friend)\\s+(?:Sub|Function)\\s+(.+?)\\s+'([0-9A-F]+)",line)
        if mproc: proc=mproc.group(1)
        m=re.search(r"\\bpush\\s+([0-9A-F]{8})h",line,re.I)
        if not m: continue
        dispid=int(m.group(1),16)
        if dispid not in DISPIDS: continue
        ctx=lines[max(0,i-12):min(len(lines),i+18)]
        getter=None
        for x in ctx:
            mg=re.search(r"call\\s+\\[(?:eax|ecx|edx|esi|edi)\\+00000(39C|3D0)h\\]",x,re.I)
            if mg: getter=int(mg.group(1),16); break
        helper=next((h for h in ("__vbaLateIdCall","__vbaLateIdSt") if any(h in x for x in ctx)),None)
        label=None
        for x in reversed(lines[max(0,i-2):i+1]):
            ml=re.search(r"(loc_[0-9A-F]+):",x,re.I)
            if ml: label=ml.group(1); break
        interface,member=DISPIDS[dispid]
        if interface=="ambiguous" and getter==0x3d0:
            member={0x68030000:"CorNaoSorteada",0x68030001:"CorUltimaSorteada",0x68030002:"CorSorteada"}[dispid]
            interface="ctrlPainel"
        out.append({"line":i+1,"procedure":proc,"label":label,
                    "object":GETTERS.get(getter,"não resolvido"),"interface":interface,
                    "member":member,"dispid":f"0x{dispid:08X}","helper":helper})
    return out

def scan_events(path):
    if not path.exists(): return []
    lines=path.read_text(encoding="latin-1",errors="replace").splitlines(); out=[]
    for i,line in enumerate(lines):
        m=re.match(r"Private Sub UserControl_UnknownEvent_([0-9A-F]+)",line.strip(),re.I)
        if not m: continue
        suffix=m.group(1).upper(); body=[]
        for x in lines[i+1:]:
            if x.strip()=="End Sub": break
            body.append(x)
        joined="\\n".join(body)
        if suffix=="7": name,basis="Resize","ordinal 7 de UserControlEvents"
        elif suffix=="17": name,basis="Initialize","ordinal 0x17/23 de UserControlEvents"
        elif suffix=="1F" and re.search(r"\\+00000020h",joined,re.I): name,basis="WriteProperties","PropertyBag.WriteProperty +0x20"
        elif suffix=="20" and re.search(r"\\+0000001Ch",joined,re.I): name,basis="ReadProperties","PropertyBag.ReadProperty +0x1C"
        else: name,basis="UnknownEvent_"+suffix,"não classificado"
        out.append({"line":i+1,"handler":"UserControl_UnknownEvent_"+suffix,"mapped_name":name,"basis":basis})
    return out

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--root",default=None)
    ap.add_argument("--form",default="decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm")
    ap.add_argument("--out",default=None)
    args=ap.parse_args()
    root=Path(args.root).resolve() if args.root else Path(__file__).resolve().parents[2]
    controls=[("ctrlCartela15",root/"Sorteio/ctrlCartela15.ocx",root/"decompiler/02_CODIGO_RECUPERADO/ctrlCartela15.123"),
              ("ctrlPainel",root/"Sorteio/ctrlPainel.ocx",root/"decompiler/02_CODIGO_RECUPERADO/ctrlPainel.123")]
    reports=[]; events=[]
    for name,path,listing in controls:
        tlb,meta=typelib_resource(path.read_bytes())
        reports.append({"control":name,"binary":str(path.relative_to(root)),"resource":meta,"typelib":parse_msft(tlb)})
        events.extend([{"control":name,**e} for e in scan_events(listing)])
    fp=root/args.form; form=fp.read_text(encoding="latin-1",errors="replace")
    result={"analysis":"VB6 ActiveX TypeLib and frm callsite correlation","controls":reports,
            "form":str(fp.relative_to(root)),"form_callsites":scan_form(form),
            "private_usercontrol_events":events}
    rendered=json.dumps(result,indent=2,ensure_ascii=False)
    if args.out:
        op=Path(args.out); op=op if op.is_absolute() else root/op
        op.parent.mkdir(parents=True,exist_ok=True); op.write_text(rendered+"\\n",encoding="utf-8")
    print(rendered)

if __name__=="__main__": main()
