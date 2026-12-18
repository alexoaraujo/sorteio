// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import ghidra.program.model.symbol.*;
import ghidra.program.model.mem.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.io.*;

public class REV32BHReadback extends GhidraScript {
    private static final String[] TARGETS = {
        "660c410f","660c4ae1","660c3fcd","660c3c49","660c3e03",
        "660b77fc","660b78fe","660b79f5","660b6da4","660b702c",
        "660b645d","660b61ae","660b7205","660c4ab7","660c491b","660c4af5","660c4b47","660c4b86","66006e10",
        "660c4671","660c4713","660c46a6","660c49c3","660c49e5",
        "660c4a07","660c4a29","660c4a4b","660c4a6d","660b92e7"
    };
    private static final String[] DATA = {
        "6601a0f0","66029140","66029150","66029160","66029180",
        "66030780","660307c0","660307d0","66028d64","6602e700",
        "6602e720","6602e740","6602e760","6602e780"
    };
    private String clean(String s) { return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' '); }
    private String rva(Address a) { return Long.toHexString(a.subtract(currentProgram.getImageBase())); }
    private String bytes(Address a,int n) {
        StringBuilder b=new StringBuilder();
        for(int i=0;i<n;i++){ if(i>0)b.append(' '); try{b.append(String.format("%02X",currentProgram.getMemory().getByte(a.add(i))&255));}catch(Exception e){b.append("??");}}
        return b.toString();
    }
    private String guid(Address a) {
        try {
            byte[] b=new byte[16]; for(int i=0;i<16;i++)b[i]=currentProgram.getMemory().getByte(a.add(i));
            long d1=((long)b[3]&255)<<24|((long)b[2]&255)<<16|((long)b[1]&255)<<8|((long)b[0]&255);
            int d2=((b[5]&255)<<8)|(b[4]&255), d3=((b[7]&255)<<8)|(b[6]&255);
            return String.format("{%08X-%04X-%04X-%02X%02X-%02X%02X%02X%02X%02X%02X}",d1,d2,d3,b[8]&255,b[9]&255,b[10]&255,b[11]&255,b[12]&255,b[13]&255,b[14]&255,b[15]&255);
        } catch(Exception e){return "UNREADABLE";}
    }
    private void decompile(DecompInterface dec,Function fn,Path out)throws Exception{
        String e=rva(fn.getEntryPoint()); DecompileResults d=dec.decompileFunction(fn,90,monitor);
        if(d.decompileCompleted()&&d.getDecompiledFunction()!=null) Files.writeString(out.resolve("function-"+e+".c"),d.getDecompiledFunction().getC(),StandardCharsets.UTF_8);
        else Files.writeString(out.resolve("function-"+e+".error.txt"),clean(d.getErrorMessage()),StandardCharsets.UTF_8);
    }
    public void run() throws Exception {
        String[] args=getScriptArgs(); if(args.length!=1)throw new IllegalArgumentException("output directory required");
        Path out=Paths.get(args[0]); Files.createDirectories(out);
        DecompInterface dec=new DecompInterface(); if(!dec.openProgram(currentProgram))throw new IOException("decompiler open failed");
        Set<String> done=new HashSet<>();
        try(BufferedWriter summary=Files.newBufferedWriter(out.resolve("summary.tsv"),StandardCharsets.UTF_8);
            BufferedWriter refs=Files.newBufferedWriter(out.resolve("references.tsv"),StandardCharsets.UTF_8);
            BufferedWriter data=Files.newBufferedWriter(out.resolve("interface-data.tsv"),StandardCharsets.UTF_8);
            BufferedWriter vtable=Files.newBufferedWriter(out.resolve("sink-vtable.tsv"),StandardCharsets.UTF_8);
            BufferedWriter calls=Files.newBufferedWriter(out.resolve("com-call-sites.tsv"),StandardCharsets.UTF_8)) {
            summary.write("target_rva\tfunction_entry_rva\tfunction_name\tstatus\n");
            refs.write("target_rva\tfrom_rva\ttype\towner_entry_rva\towner_name\n");
            data.write("target_rva\tguid_at_start\tbytes_64\n");
            vtable.write("table_address\tstorage_pointer\tslot\tfunction_address\tfunction_name\n");
            calls.write("function_entry_rva\tcallsite_rva\tmnemonic\toperand\tfunction_name\n");
            for(String raw:TARGETS){
                monitor.checkCancelled(); Address at=toAddr(Long.parseUnsignedLong(raw,16));
                Function fn=currentProgram.getFunctionManager().getFunctionContaining(at);
                if(fn==null)fn=currentProgram.getFunctionManager().getFunctionAt(at);
                String entry=fn==null?"":rva(fn.getEntryPoint()),name=fn==null?"":clean(fn.getName()),status="no-function";
                if(fn!=null){
                    if(done.add(entry)){decompile(dec,fn,out);status="decompiled";}else status="shared-function";
                    ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);
                    while(ri.hasNext()){
                        Reference ref=ri.next(); Function owner=currentProgram.getFunctionManager().getFunctionContaining(ref.getFromAddress());
                        String oe=owner==null?"":rva(owner.getEntryPoint()),on=owner==null?"":clean(owner.getName());
                        refs.write(raw+"\t"+rva(ref.getFromAddress())+"\t"+ref.getReferenceType()+"\t"+oe+"\t"+on+"\n");
                        if(owner!=null&&ref.getReferenceType().isCall()&&done.add("caller:"+oe))decompile(dec,owner,out);
                    }
                }
                summary.write(raw+"\t"+entry+"\t"+name+"\t"+status+"\n");
            }
            for(String raw:DATA){
                Address at=toAddr(Long.parseUnsignedLong(raw,16));
                data.write(raw+"\t"+guid(at)+"\t"+bytes(at,64)+"\n");
                ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);
                while(ri.hasNext()){
                    Reference ref=ri.next(); Function owner=currentProgram.getFunctionManager().getFunctionContaining(ref.getFromAddress());
                    refs.write(raw+"\t"+rva(ref.getFromAddress())+"\t"+ref.getReferenceType()+"\t"+
                        (owner==null?"":rva(owner.getEntryPoint()))+"\t"+(owner==null?"":clean(owner.getName()))+"\n");
                }
            }
            Address table=toAddr(0x6602e700L);
            Address storage=table;
            for(int i=0;i<4;i++){
                long ptr=((long)currentProgram.getMemory().getInt(storage.add(i*4L)))&0xffffffffL;
                Address fa=toAddr(ptr);
                Function vf=currentProgram.getFunctionManager().getFunctionContaining(fa);
                if(vf==null) vf=currentProgram.getFunctionManager().getFunctionAt(fa);
                if(vf==null){
                    try { disassemble(fa); createFunction(fa,"REV32_BH_SINK_"+Long.toHexString(ptr)); vf=currentProgram.getFunctionManager().getFunctionAt(fa); }
                    catch(Exception ignored) {}
                }
                vtable.write(table+"\\t"+storage+"\\t"+i+"\\t"+fa+"\\t"+(vf==null?"":clean(vf.getName()))+"\\n");
                if(vf!=null&&done.add("vtable:"+rva(fa)))decompile(dec,vf,out);
            }
            for(String raw:new String[]{"660c410f","660c3fcd","660c3c49","660c3e03"}){
                Address at=toAddr(Long.parseUnsignedLong(raw,16)); Function fn=currentProgram.getFunctionManager().getFunctionContaining(at);
                if(fn==null)continue;
                InstructionIterator it=currentProgram.getListing().getInstructions(fn.getBody(),true);
                while(it.hasNext()){
                    Instruction ins=it.next(); String m=ins.getMnemonicString().toUpperCase();
                    if(m.startsWith("CALL")||m.equals("PUSH")||m.equals("MOV")){
                        String rep="";
                        for(int op=0;op<ins.getNumOperands();op++)rep+= (op==0?"":" | ")+clean(ins.getDefaultOperandRepresentation(op));
                        if(rep.toLowerCase().contains("0x")||m.startsWith("CALL"))
                            calls.write(rva(fn.getEntryPoint())+"\t"+rva(ins.getAddress())+"\t"+m+"\t"+rep+"\t"+clean(fn.getName())+"\n");
                    }
                }
            }
        } finally {dec.dispose();}
        Files.writeString(out.resolve("readback-complete.txt"),"REV32-BH\n",StandardCharsets.UTF_8);
    }
}
