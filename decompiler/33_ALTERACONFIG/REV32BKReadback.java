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

public class REV32BKReadback extends GhidraScript {
    private static final String[] TARGETS={
        "660046eb","660516eb","660b78fe","660b77fc","660b6da4",
        "660b773d","660b9bac","660b8b26","660b8784","660c491b",
        "660c3fcd","660b702c","660c410f","660c4494","6600ae08"
    };
    private static final String[] DATA={
        "661109a0","6610f5a4","6610f8e0","6610f8e8","6602e240",
        "66029140","66029150","66029160","66029170"
    };
    private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
    private String rva(Address a){if(a.getAddressSpace().equals(currentProgram.getImageBase().getAddressSpace()))return Long.toHexString(a.subtract(currentProgram.getImageBase()));return a.getAddressSpace().getName()+"_"+Long.toHexString(a.getOffset());}
    private String bytes(Address a,int n){StringBuilder b=new StringBuilder();for(int i=0;i<n;i++){if(i>0)b.append(' ');try{b.append(String.format("%02X",currentProgram.getMemory().getByte(a.add(i))&255));}catch(Exception e){b.append("??");}}return b.toString();}
    private String ascii(Address a,int n){StringBuilder b=new StringBuilder();for(int i=0;i<n;i++){try{int x=currentProgram.getMemory().getByte(a.add(i))&255;if(x==0)b.append('.');else if(x>=32&&x<127)b.append((char)x);else b.append('.');}catch(Exception e){b.append('?');}}return b.toString();}
    private void dec(DecompInterface d,Function f,Path out)throws Exception{String e=rva(f.getEntryPoint());DecompileResults x=d.decompileFunction(f,90,monitor);if(x.decompileCompleted()&&x.getDecompiledFunction()!=null)Files.writeString(out.resolve("function-"+e+".c"),x.getDecompiledFunction().getC(),StandardCharsets.UTF_8);else Files.writeString(out.resolve("function-"+e+".error.txt"),clean(x.getErrorMessage()),StandardCharsets.UTF_8);}
    public void run()throws Exception{
        String[] args=getScriptArgs();if(args.length!=1)throw new IllegalArgumentException("output directory required");
        Path out=Paths.get(args[0]);Files.createDirectories(out);DecompInterface d=new DecompInterface();if(!d.openProgram(currentProgram))throw new IOException("decompiler open failed");Set<String> done=new HashSet<>();
        try(BufferedWriter s=Files.newBufferedWriter(out.resolve("summary.tsv"),StandardCharsets.UTF_8);BufferedWriter refs=Files.newBufferedWriter(out.resolve("references.tsv"),StandardCharsets.UTF_8);BufferedWriter data=Files.newBufferedWriter(out.resolve("loader-data.tsv"),StandardCharsets.UTF_8);BufferedWriter calls=Files.newBufferedWriter(out.resolve("loader-calls.tsv"),StandardCharsets.UTF_8)){
            s.write("target_rva\tfunction_entry_rva\tfunction_name\tstatus\n");refs.write("target_rva\tfrom_rva\ttype\towner_entry_rva\towner_name\n");data.write("target_rva\tbytes_64\tascii_64\n");calls.write("function_entry_rva\tcallsite_rva\tmnemonic\toperand\tfunction_name\n");
            for(String raw:TARGETS){monitor.checkCancelled();Address at=toAddr(Long.parseUnsignedLong(raw,16));Function f=currentProgram.getFunctionManager().getFunctionContaining(at);if(f==null)f=currentProgram.getFunctionManager().getFunctionAt(at);if(f==null){try{disassemble(at);createFunction(at,"REV32_BK_"+raw);f=currentProgram.getFunctionManager().getFunctionAt(at);}catch(Exception ignored){}}String e=f==null?"":rva(f.getEntryPoint()),n=f==null?"":clean(f.getName()),st="no-function";if(f!=null){if(done.add(e)){dec(d,f,out);st="decompiled";}else st="shared-function";ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);while(ri.hasNext()){Reference q=ri.next();Function o=currentProgram.getFunctionManager().getFunctionContaining(q.getFromAddress());refs.write(raw+"\t"+rva(q.getFromAddress())+"\t"+q.getReferenceType()+"\t"+(o==null?"":rva(o.getEntryPoint()))+"\t"+(o==null?"":clean(o.getName()))+"\n");if(o!=null&&q.getReferenceType().isCall()&&done.add("caller:"+rva(o.getEntryPoint())))dec(d,o,out);}}s.write(raw+"\t"+e+"\t"+n+"\t"+st+"\n");}
            for(String raw:DATA){Address at=toAddr(Long.parseUnsignedLong(raw,16));data.write(raw+"\t"+bytes(at,64)+"\t"+ascii(at,64)+"\n");ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);while(ri.hasNext()){Reference q=ri.next();Function o=currentProgram.getFunctionManager().getFunctionContaining(q.getFromAddress());refs.write(raw+"\t"+rva(q.getFromAddress())+"\t"+q.getReferenceType()+"\t"+(o==null?"":rva(o.getEntryPoint()))+"\t"+(o==null?"":clean(o.getName()))+"\n");}}
            for(String raw:TARGETS){Address at=toAddr(Long.parseUnsignedLong(raw,16));Function f=currentProgram.getFunctionManager().getFunctionContaining(at);if(f==null)f=currentProgram.getFunctionManager().getFunctionAt(at);if(f==null)continue;InstructionIterator it=currentProgram.getListing().getInstructions(f.getBody(),true);while(it.hasNext()){Instruction ins=it.next();if(ins.getMnemonicString().toUpperCase().startsWith("CALL")){String rep="";for(int op=0;op<ins.getNumOperands();op++)rep+=(op==0?"":" | ")+clean(ins.getDefaultOperandRepresentation(op));calls.write(rva(f.getEntryPoint())+"\t"+rva(ins.getAddress())+"\t"+ins.getMnemonicString()+"\t"+rep+"\t"+clean(f.getName())+"\n");}}}
        }finally{d.dispose();}
        Files.writeString(out.resolve("readback-complete.txt"),"REV32-BK\n",StandardCharsets.UTF_8);
    }
}
