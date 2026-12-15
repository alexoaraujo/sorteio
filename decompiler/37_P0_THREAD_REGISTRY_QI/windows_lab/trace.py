"""Read-only debugger observation of original runtime, no production SQL.
Only software breakpoints on the pinned runtime blob; never writes record fields.
A lab observation does not certify an arbitrary deployed installation.
"""
import argparse, ctypes as C, pathlib, re, struct, subprocess, time, winreg
from lab_common import *
K=C.WinDLL("kernel32",use_last_error=True)
def api(name,ret,args):
    f=getattr(K,name);f.restype=ret;f.argtypes=args;return f
P=C.c_void_p;D=C.c_uint32;B=C.c_int;S=C.c_size_t
wait=api("WaitForDebugEvent",B,[P,D])
cont=api("ContinueDebugEvent",B,[D,D,D])
rpm=api("ReadProcessMemory",B,[P,P,P,S,C.POINTER(S)])
wpm=api("WriteProcessMemory",B,[P,P,P,S,C.POINTER(S)])
flush=api("FlushInstructionCache",B,[P,P,S])
open_thread=api("OpenThread",P,[D,B,D])
getctx=api("GetThreadContext",B,[P,P]);setctx=api("SetThreadContext",B,[P,P])
close=api("CloseHandle",B,[P])
pathfn=api("GetFinalPathNameByHandleW",D,[P,W.LPWSTR,D,D])
def must(ok,label):
    if not ok:raise OSError(C.get_last_error(),label)
def read(proc,addr,n):
    buf=C.create_string_buffer(n);got=S()
    must(rpm(proc,addr,buf,n,C.byref(got)) and got.value==n,"read "+h(addr));return buf.raw
def u32(proc,addr):return struct.unpack("<I",read(proc,addr,4))[0]
def write(proc,addr,data):
    buf=C.create_string_buffer(data);got=S()
    must(wpm(proc,addr,buf,len(data),C.byref(got)) and got.value==len(data),"write breakpoint "+h(addr))
    must(flush(proc,addr,len(data)),"flush")
def module_path(handle):
    if not handle:return None
    buf=C.create_unicode_buffer(32768);n=pathfn(handle,buf,len(buf),0)
    return pathlib.Path(buf.value) if 0<n<len(buf) else None
def context(tid):
    th=open_thread(0x58,False,tid);must(th,"OpenThread")
    ctx=(D*179)();ctx[0]=0x10007
    try:must(getctx(th,ctx),"GetThreadContext")
    except Exception:close(th);raise
    return th,ctx
def guidat(proc,addr):return str(uuid.UUID(bytes_le=read(proc,addr,16))).upper()
def bstr(proc,ptr):
    if not ptr:return ""
    size=u32(proc,ptr-4)
    if size>16384 or size%2:raise ValueError("invalid BSTR length")
    return read(proc,ptr,size).decode("utf-16-le",errors="replace") if size else ""
def connection_shape(value):
    return {"characters":len(value),"has_data_source":bool(re.search(r"(?:data source|server|address)\s*=",value,re.I)),"has_catalog":bool(re.search(r"(?:initial catalog|database)\s*=",value,re.I)),"has_user_key":bool(re.search(r"(?:user id|uid)\s*=",value,re.I)),"has_password_key":bool(re.search(r"(?:password|pwd)\s*=",value,re.I)),"integrated_security":bool(re.search(r"integrated security\s*=\s*(?:sspi|true|yes)",value,re.I)),"lab_database":bool(re.search(r"(?:initial catalog|database)\s*=\s*dbBingoLab(?:;|$)",value,re.I))}
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--lab",type=pathlib.Path,required=True);ap.add_argument("--out",type=pathlib.Path,required=True);ap.add_argument("--seconds",type=int,default=45);ap.add_argument("--stop-after-open",action="store_true");ap.add_argument("--stop-after-tab-open",action="store_true");a=ap.parse_args()
    z={"status":"PARTIAL","scope":"isolated_sorteio_process","actual_sorteio_instance_confirmed":False,"modules":[],"events":[],"matched_chain":None}
    save(a.out,z);p=None;key_created=False;breaks={};stepping={};loaded={};last={};pending={};regpath=r"Software\Classes\CLSID\{"+str(CLSID).upper()+r"}\InprocServer32"
    specs={0x6e3d1:("alias",bytes.fromhex("8b4804")),0x68fd5:("publish",bytes.fromhex("8908")),0xcacdd:("qi_before",bytes.fromhex("ff10")),0xcacdf:("qi_after",bytes.fromhex("8bf8")),0x68f10:("host_selector",bytes.fromhex("80783720")),0x68f65:("factory_call",bytes.fromhex("e852540000")),0x69002:("internal_publication",bytes.fromhex("8901")),0x4df52:("delegate_qi",bytes.fromhex("ff5208")),0x6e054:("descriptor_type6",bytes.fromhex("8b4b10")),0x09a9f:("internal_vtable_install",bytes.fromhex("c74678f0ac0166")),0x6e065:("descriptor_lookup_result",bytes.fromhex("8b4d28")),0x6e088:("descriptor_associate",bytes.fromhex("e8f1a9f9ff")),0x6e08d:("descriptor_associate_result",bytes.fromhex("e96cffffff"))}
    specs.update({0xce3d5:("vba_error",bytes.fromhex("8b4424043dffff0000")),0xd9cde:("hresult_check",bytes.fromhex("6a00ff742408")),0xd9cec:("hresult_check_obj",bytes.fromhex("ff357cee1066")),0xd9d31:("hresult_nonvirt",bytes.fromhex("33c0505050ff742410"))})
    exe_specs={0xacc40:("main_enter",bytes.fromhex("558bec83ec18")),0xaccf7:("main_init_call",bytes.fromhex("e8d490fdff")),0x85dd0:("main_init_enter",bytes.fromhex("558bec83ec18")),0xadb0e:("main_error_handler",bytes.fromhex("ff15dc124000")),0x7b720:("de_error_number",bytes.fromhex("ff521c")),0x86461:("get_connection_setting",bytes.fromhex("ff15ec124000")),0x86467:("get_connection_result",bytes.fromhex("8bd0b9acc04d00")),0xacd7b:("ado_set_connection",bytes.fromhex("ff5124")),0xacde3:("ado_open_before",bytes.fromhex("ff5050")),0xacde6:("ado_open_after",bytes.fromhex("dbe2898540ff")),0xacf65:("main_server_date",bytes.fromhex("e8764effff")),0x89ee4:("tab_recordset_open_before",bytes.fromhex("ff92a0000000")),0x89eea:("tab_recordset_open_after",bytes.fromhex("dbe2898584fe"))}
    try:
        check_lab(a.lab)
        # Do not overwrite an existing COM registration. Only a disposable runner's HKCU is touched.
        access=winreg.KEY_READ|winreg.KEY_WOW64_32KEY
        try:
            with winreg.OpenKey(winreg.HKEY_CURRENT_USER,regpath,0,access):pass
        except FileNotFoundError:
            with winreg.CreateKeyEx(winreg.HKEY_CURRENT_USER,regpath,0,winreg.KEY_WRITE|winreg.KEY_WOW64_32KEY) as key:
                winreg.SetValueEx(key,None,0,winreg.REG_SZ,str((a.lab/"MSDERUN.DLL").resolve()))
                winreg.SetValueEx(key,"ThreadingModel",0,winreg.REG_SZ,"Apartment")
            key_created=True
        else:raise RuntimeError("existing HKCU registration; not overwritten")
        p=subprocess.Popen([str((a.lab/"Sorteio.exe").resolve())],cwd=a.lab,creationflags=0x2)
        proc=int(p._handle);deadline=time.monotonic()+a.seconds;initial=False
        while time.monotonic()<deadline:
            evt=(D*24)()
            if not wait(evt,200):
                if C.get_last_error() not in (0,121,258):raise OSError(C.get_last_error(),"WaitForDebugEvent")
                continue
            code,pid,tid=evt[:3];status=0x10002;done=False
            try:
                if code in (3,6):
                    handle=evt[3];base=evt[6] if code==3 else evt[4]
                    try:
                        path=module_path(handle)
                        if path and path.name.lower() in BLOBS:
                            n=path.name.lower();digest=blob(path);ok=digest==BLOBS[n]
                            z["modules"].append({"name":n,"base":h(base),"blob":digest,"matches":ok})
                            if ok:loaded[n]=base
                            if n in ("msvbvm60.dll","sorteio.exe") and ok:
                                for rva,(label,expect) in (specs if n=="msvbvm60.dll" else exe_specs).items():
                                    addr=base+rva
                                    if read(proc,addr,len(expect))!=expect:raise RuntimeError("runtime anchor mismatch "+label)
                                    breaks[addr]=(label,expect[:1]);write(proc,addr,b"\xcc")
                    finally:
                        if handle:close(handle)
                elif code==7: # DLL unload
                    for n,base in list(loaded.items()):
                        if base==evt[3]:del loaded[n]
                elif code==5:
                    z["process_exit_code"]=h(evt[3]);done=True
                elif code==1:
                    exc,addr=evt[3],evt[6]
                    if exc==0x80000003 and addr in breaks:
                        label,original=breaks[addr];th,ctx=context(tid)
                        try:
                            eax,esi,edi=ctx[44],ctx[40],ctx[39]
                            row={"kind":label,"tid":tid,"site":h(addr),"index":len(z["events"])}
                            try:
                                if label in ("vba_error","hresult_check","hresult_check_obj","hresult_nonvirt"):
                                    sp=ctx[49];ret=u32(proc,sp);code=u32(proc,sp+4)
                                    row.update(return_address=h(ret),error_code=h(code),signed_error=struct.unpack("<i",struct.pack("<I",code))[0])
                                    if label=="hresult_check_obj":
                                        row.update(object=h(u32(proc,sp+8)),slot=h(u32(proc,sp+16)))
                                        try:row["iid"]=guidat(proc,u32(proc,sp+12))
                                        except OSError:pass
                                elif label in ("main_enter","main_init_call","main_init_enter","main_error_handler","de_error_number"):
                                    row.update(stack=h(ctx[49]))
                                elif label=="get_connection_setting":
                                    sp=ctx[49];app=bstr(proc,u32(proc,sp));section=bstr(proc,u32(proc,sp+4));key=bstr(proc,u32(proc,sp+8))
                                    row.update(application=app if app.lower() in ("loto","sorteio") else None,application_length=len(app),section_matches=section.lower()=="conexao",key_matches=key.lower()=="strconexao")
                                elif label=="get_connection_result":
                                    row.update(connection_shape(bstr(proc,eax)))
                                elif label=="ado_set_connection":
                                    row.update(connection_shape(bstr(proc,u32(proc,ctx[49]+4))))
                                elif label=="ado_open_before":
                                    row.update(object=h(u32(proc,ctx[49])))
                                elif label=="ado_open_after":
                                    row.update(hresult=h(eax))
                                    if a.stop_after_open:done=True
                                elif label=="tab_recordset_open_before":
                                    sp=ctx[49];vt=struct.unpack("<H",read(proc,sp+4,2))[0]
                                    row.update(source_vartype=vt)
                                    if vt==8:
                                        src=bstr(proc,u32(proc,sp+12))
                                        row.update(source_characters=len(src),expected_tab_query=bool(re.fullmatch(r"\s*SELECT\s+\*\s+FROM\s+(?:dbo\.)?_TabCod\s+WHERE\s+Chave\s*=\s*'Cd_Meta'\s*;?\s*",src,re.I)))
                                elif label=="tab_recordset_open_after":
                                    row.update(hresult=h(eax))
                                    if a.stop_after_tab_open:done=True
                                elif label=="main_server_date":
                                    row.update(reached=True)
                                elif label=="descriptor_type6":
                                    row.update(descriptor_clsid=guidat(proc,ctx[45]+0x30))
                                elif label=="descriptor_lookup_result":
                                    row.update(record=h(eax),entry=h(esi),nonnull=bool(eax),descriptor_clsid=guidat(proc,ctx[45]+0x30))
                                    if eax:row.update(alias=h(u32(proc,eax+4)),record_clsid=guidat(proc,eax+0x84),tag=read(proc,u32(proc,eax)+0x37,1)[0])
                                elif label=="descriptor_associate":
                                    row.update(entry=h(esi),record=h(u32(proc,esi+0x74)))
                                elif label=="descriptor_associate_result":
                                    row.update(entry=h(esi),result=h(eax),record=h(u32(proc,esi+0x74)))
                                elif label=="host_selector":
                                    rec=u32(proc,esi+0x74);tag=read(proc,eax+0x37,1)[0];req=ctx[41]
                                    row.update(tag=tag,record=h(rec),request_guid=guidat(proc,u32(proc,req+8)),request_flags=h(u32(proc,req+0x28)))
                                    if tag==32:row.update(record_clsid=guidat(proc,rec+0x84),alias=h(u32(proc,rec+4)))
                                elif label=="factory_call":
                                    row.update(host=h(esi),request_guid=guidat(proc,u32(proc,ctx[41]+8)))
                                elif label=="internal_publication":
                                    row.update(object=h(eax),vtable=h(u32(proc,eax)),request_guid=guidat(proc,u32(proc,ctx[41]+8)))
                                elif label=="internal_vtable_install":
                                    row.update(host=h(esi),object=h(esi+0x78))
                                elif label=="delegate_qi":
                                    row.update(owner_interface=h(eax),vtable=h(ctx[42]),target=h(u32(proc,ctx[42]+8)),iid=guidat(proc,ctx[43]))
                                elif label=="alias":
                                    rec=eax;alias=u32(proc,rec+4);tag=read(proc,u32(proc,rec)+0x37,1)[0]
                                    row.update(record=h(rec),alias=h(alias),tag=tag,record_clsid=guidat(proc,rec+0x84),selected_clsid=guidat(proc,(alias or rec)+0x84))
                                    last[tid]={"alias":row}
                                elif label=="publish":
                                    obj=ctx[43];row.update(object=h(obj),vtable=h(u32(proc,obj)) if obj else None)
                                    if tid in last:last[tid]["publish"]=row
                                elif label=="qi_before":
                                    row.update(object=h(edi),iid=guidat(proc,u32(proc,ctx[49]+4)),association=h(esi),vtable=h(u32(proc,edi)))
                                    pending[tid]=row
                                elif label=="qi_after":
                                    obj=u32(proc,esi+0x10);vt=u32(proc,obj) if obj else 0
                                    row.update(hresult=h(eax),association=h(esi),out=h(obj),vtable=h(vt))
                                    if vt and eax==0:
                                        row["vtable_slots"]=[h(u32(proc,vt+4*i)) for i in range(7)]
                                    chain=last.get(tid,{});pre=pending.get(tid,{})
                                    al=chain.get("alias",{});pub=chain.get("publish",{});de=loaded.get("msderun.dll")
                                    if (al.get("tag")==32 and al.get("selected_clsid")==str(CLSID).upper() and
                                        pub.get("object")==pre.get("object") and pre.get("association")==row["association"] and
                                        pre.get("iid")==str(IDISPATCH).upper() and eax==0 and obj and de and vt==de+0x12740 and
                                        al["index"]<pub["index"]<pre["index"]<row["index"]):
                                        z["matched_chain"]={"alias":al,"publication":pub,"query":pre,"return":row,"server_blob":BLOBS["msderun.dll"]}
                                        z["actual_sorteio_instance_confirmed"]=True;z["status"]="PASS_LAB_INSTANCE";done=True
                            except Exception as e:row["observation_error"]=repr(e)
                            z["events"].append(row);save(a.out,z)
                            write(proc,addr,original);ctx[46]=addr;ctx[48]|=0x100
                            must(setctx(th,ctx),"rewind breakpoint");stepping[tid]=addr
                        finally:close(th)
                    elif exc==0x80000004 and tid in stepping:
                        addr=stepping.pop(tid);th,ctx=context(tid)
                        try:
                            write(proc,addr,b"\xcc");ctx[48]&=~0x100;must(setctx(th,ctx),"clear trap")
                        finally:close(th)
                    elif exc==0x80000003 and not initial:initial=True
                    else:
                        status=0x80010001
                        if not evt[23]:z["last_second_chance_exception"]={"code":h(exc),"address":h(addr)}
                if len(z["events"])>=5000:z["event_limit"]=True;done=True
            finally:must(cont(pid,tid,status),"ContinueDebugEvent")
            if done:break
        z["timed_out"]=time.monotonic()>=deadline
        # Inspect only the disposable lab process windows, no interaction or dismissal.
        if p.poll() is None:
            U=C.WinDLL("user32")
            cbtype=C.WINFUNCTYPE(B,P,P)
            U.EnumWindows.argtypes=[cbtype,P];U.EnumWindows.restype=B
            U.GetWindowThreadProcessId.argtypes=[P,C.POINTER(D)];U.GetWindowThreadProcessId.restype=D
            U.GetWindowTextW.argtypes=[P,W.LPWSTR,C.c_int];U.GetWindowTextW.restype=C.c_int
            U.GetClassNameW.argtypes=[P,W.LPWSTR,C.c_int];U.GetClassNameW.restype=C.c_int
            U.IsWindowVisible.argtypes=[P];U.IsWindowVisible.restype=B
            windows=[]
            @cbtype
            def capture(hwnd,_):
                pid=D();U.GetWindowThreadProcessId(hwnd,C.byref(pid))
                if pid.value==p.pid and U.IsWindowVisible(hwnd):
                    title=C.create_unicode_buffer(512);cls=C.create_unicode_buffer(128)
                    U.GetWindowTextW(hwnd,title,len(title));U.GetClassNameW(hwnd,cls,len(cls))
                    item={"title":title.value,"class":cls.value}
                    if "ERRO INESPERADO" in title.value.upper():
                        children=[]
                        U.EnumChildWindows.argtypes=[P,cbtype,P];U.EnumChildWindows.restype=B
                        U.SendMessageTimeoutW.argtypes=[P,D,D,P,D,D,C.POINTER(D)];U.SendMessageTimeoutW.restype=D
                        @cbtype
                        def child(ch,_):
                            if len(children)>=80:return 0
                            text=C.create_unicode_buffer(1024);kind=C.create_unicode_buffer(128);result=D()
                            U.GetClassNameW(ch,kind,len(kind))
                            if kind.value not in ("Edit","ThunderRT6TextBox"):
                                U.SendMessageTimeoutW(ch,0x000D,len(text),C.cast(text,P),2,150,C.byref(result))
                            if kind.value in ("Edit","ThunderRT6TextBox"):
                                # Read only in this isolated error window. Emit bounded diagnostic categories
                                # and error-number labels, never arbitrary textbox text or connection strings.
                                U.SendMessageTimeoutW(ch,0x000D,len(text),C.cast(text,P),2,150,C.byref(result))
                                raw=text.value
                                nums=re.findall(r"(?:erro|error|number|n[uú]mero|c[oó]digo|hresult)\s*(?:n[.º°o]*\s*)?[:=\-]?\s*(-?\d{1,12}|0x[0-9a-f]{8})\b",raw,re.I)
                                tags=[key for key,pattern in {
                                    "class_not_registered":r"classe.{0,12}n[aã]o registrada|class not registered|80040154",
                                    "missing_component":r"component.{0,80}(?:registered|missing)|componente.{0,80}(?:registro|registrado|ausente)|\b339\b",
                                    "activex_creation":r"activex.{0,80}(?:create|criar)|\b429\b",
                                    "database_connection":r"conex[aã]o|connection|sql server|odbc|oledb",
                                    "file_not_found":r"arquivo.{0,30}n[aã]o encontrado|file not found",
                                    "type_mismatch":r"type mismatch|tipos incompat[ií]veis",
                                    "invalid_procedure":r"invalid procedure|chamada.{0,40}inv[aá]lida"
                                }.items() if re.search(pattern,raw,re.I)]
                                children.append({"class":kind.value,"error_numbers":sorted(set(nums))[:10],"diagnostic_categories":tags,"characters":len(raw)})
                            else:children.append({"class":kind.value,"text":text.value})
                            return 1
                        U.EnumChildWindows(hwnd,child,None);item["children"]=children
                    windows.append(item)
                return 1
            U.EnumWindows(capture,None);z["visible_windows"]=windows
    except Exception as e:z["error"]=repr(e)
    finally:
        if p is not None and p.poll() is None:
            p.kill()
            # Continue debug events until exit to avoid leaving a stopped process.
            until=time.monotonic()+3
            while time.monotonic()<until:
                evt=(D*24)()
                if wait(evt,100):
                    cont(evt[1],evt[2],0x10002)
                    if evt[0]==5:break
        if key_created:
            try:winreg.DeleteKeyEx(winreg.HKEY_CURRENT_USER,regpath,winreg.KEY_WOW64_32KEY,0)
            except OSError as e:z["registry_cleanup_error"]=repr(e)
        save(a.out,z)
if __name__=="__main__":main()
