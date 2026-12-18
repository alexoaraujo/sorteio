// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.io.*;

public class REV32BJReadback extends GhidraScript {
    private static final String[] TARGETS = {
        "660b78fe","660b77fc","660b6da4","660b702c","660c410f",
        "660c3fcd","660c3aba","660c4494","6600ae08","660c3c49",
        "660c3e03","660b645d","660b61ae","660b7205"
    };
    private static final String[] DATA = {
        "66029120","66029130","66029140","66029150","66029160",
        "66029170","66029180","66029190","660291a0","660291b0",
        "660291c0","6602e240","6602e6a8","6601a0f0"
    };
    private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
    private String rva(Address a){if(a.getAddressSpace().equals(currentProgram.getImageBase().getAddressSpace()))return Long.toHexString(a.subtract(currentProgram.getImageBase()));return a.getAddressSpace().getName()+"_"+Long.toHexString(a.getOffset());}
    private String bytes(Address a,int n){StringBuilder b=new StringBuilder();for(int i=0;i<n;i++){if(i>0)b.append(' ');try{b.append(String.format("%02X",currentProgram.getMemory().getByte(a.add(i))&255));}catch(Exception e){b.append("??");}}return b.toString();}
    private String guid(Address a){try{byte[] b=new byte[16];for(int i=0;i<16;i++)b[i]=currentProgram.getMemory().getByte(a.add(i));long d1=((long)b[3]&255)<<24|((long)b[2]&255)<<16|((long)b[1]&255)<<8|((long)b[0]&255);int d2=((b[5]&255)<<8)|(b[4]&255),d3=((b[7]&255)<<8)|(b[6]&255);return String.format("{%08X-%04X-%04X-%02X%02X-%02X%02X%02X%02X%02X%02X}",d1,d2,d3,b[8]&255,b[9]&255,b[10]&255,b[11]&255,b[12]&255,b[13]&255,b[14]&255,b[15]&255);}catch(Exception e){return "UNREADABLE";}}
    private void dec(DecompInterface d,Function f,Path out)throws Exception{String e=rva(f.getEntryPoint());DecompileResults x=d.decompileFunction(f,90,monitor);if(x.decompileCompleted()&&x.getDecompiledFunction()!=null)Files.writeString(out.resolve("function-"+e+".c"),x.getDecompiledFunction().getC(),StandardCharsets.UTF_8);else Files.writeString(out.resolve("function-"+e+".error.txt"),clean(x.getErrorMessage()),StandardCharsets.UTF_8);}
    public void run()throws Exception{
        String[] args=getScriptArgs();if(args.length!=1)throw new IllegalArgumentException("output directory required");
        Path out=Paths.get(args[0]);Files.createDirectories(out);DecompInterface d=new DecompInterface();if(!d.openProgram(currentProgram))throw new IOException("decompiler open failed");Set<String> done=new HashSet<>();
        try(BufferedWriter s=Files.newBufferedWriter(out.resolve("summary.tsv"),StandardCharsets.UTF_8);BufferedWriter refs=Files.newBufferedWriter(out.resolve("references.tsv"),StandardCharsets.UTF_8);BufferedWriter data=Files.newBufferedWriter(out.resolve("guid-block.tsv"),StandardCharsets.UTF_8);BufferedWriter calls=Files.newBufferedWriter(out.resolve("vtable-calls.tsv"),StandardCharsets.UTF_8);BufferedWriter win=Files.newBufferedWriter(out.resolve("call-windows.tsv"),StandardCharsets.UTF_8)){
            s.write("target_rva\tfunction_entry_rva\tfunction_name\tstatus\n");refs.write("target_rva\tfrom_rva\ttype\towner_entry_rva\towner_name\n");data.write("target_rva\tguid\tbytes_64\n");calls.write("function_entry_rva\tcallsite_rva\toffset\toperand\tfunction_name\n");win.write("function_entry_rva\tcallsite_rva\tcontext_instructions\n");
            for(String raw:TARGETS){monitor.checkCancelled();Address at=toAddr(Long.parseUnsignedLong(raw,16));Function f=currentProgram.getFunctionManager().getFunctionContaining(at);if(f==null)f=currentProgram.getFunctionManager().getFunctionAt(at);String e=f==null?"":rva(f.getEntryPoint()),n=f==null?"":clean(f.getName()),st="no-function";if(f!=null){if(done.add(e)){dec(d,f,out);st="decompiled";}else st="shared-function";ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);while(ri.hasNext()){Reference q=ri.next();Function o=currentProgram.getFunctionManager().getFunctionContaining(q.getFromAddress());refs.write(raw+"\t"+rva(q.getFromAddress())+"\t"+q.getReferenceType()+"\t"+(o==null?"":rva(o.getEntryPoint()))+"\t"+(o==null?"":clean(o.getName()))+"\n");if(o!=null&&q.getReferenceType().isCall()&&done.add("caller:"+rva(o.getEntryPoint())))dec(d,o,out);}}s.write(raw+"\t"+e+"\t"+n+"\t"+st+"\n");}
            for(String raw:DATA){Address at=toAddr(Long.parseUnsignedLong(raw,16));data.write(raw+"\t"+guid(at)+"\t"+bytes(at,64)+"\n");ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);while(ri.hasNext()){Reference q=ri.next();Function o=currentProgram.getFunctionManager().getFunctionContaining(q.getFromAddress());refs.write(raw+"\t"+rva(q.getFromAddress())+"\t"+q.getReferenceType()+"\t"+(o==null?"":rva(o.getEntryPoint()))+"\t"+(o==null?"":clean(o.getName()))+"\n");}}
            for(String raw:TARGETS){Address at=toAddr(Long.parseUnsignedLong(raw,16));Function f=currentProgram.getFunctionManager().getFunctionContaining(at);if(f==null)f=currentProgram.getFunctionManager().getFunctionAt(at);if(f==null)continue;InstructionIterator it=currentProgram.getListing().getInstructions(f.getBody(),true);while(it.hasNext()){Instruction ins=it.next();if(!ins.getMnemonicString().toUpperCase().startsWith("CALL"))continue;String rep="";for(int op=0;op<ins.getNumOperands();op++)rep+=(op==0?"":" | ")+clean(ins.getDefaultOperandRepresentation(op));String low=rep.toLowerCase();String off="";for(String h:new String[]{"0x84","0x78","0x58","0x3c","0x30"})if(low.contains("+ "+h)||low.contains("+"+h))off=h;if(!off.isEmpty()){calls.write(rva(f.getEntryPoint())+"\t"+rva(ins.getAddress())+"\t"+off+"\t"+rep+"\t"+clean(f.getName())+"\n");StringBuilder ctx=new StringBuilder();Instruction prev=ins;for(int k=0;k<12;k++){prev=currentProgram.getListing().getInstructionBefore(prev.getAddress());if(prev==null)break;ctx.insert(0,rva(prev.getAddress())+" "+clean(prev.toString())+" | ");}win.write(rva(f.getEntryPoint())+"\t"+rva(ins.getAddress())+"\t"+ctx.toString()+"\n");}}}
        }finally{d.dispose();}
        Files.writeString(out.resolve("readback-complete.txt"),"REV32-BJ\n",StandardCharsets.UTF_8);
    }
}
