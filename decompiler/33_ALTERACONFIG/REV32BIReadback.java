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

public class REV32BIReadback extends GhidraScript {
    private static final String[] TARGETS = {
        "660c4b63","660c4aee","660c4494","6600ae08","660c99a5",
        "660c4af5","660c4b47","660c4b86","66006e10",
        "660c410f","660c3fcd","660c3c49","660c3e03"
    };
    private static final String[] DATA = {
        "66029180","66029190","660291a0","660291b0","660291c0",
        "66030780","6601a0f0","660307c0","660307d0"
    };
    private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
    private String rva(Address a){if(a.getAddressSpace().equals(currentProgram.getImageBase().getAddressSpace()))return Long.toHexString(a.subtract(currentProgram.getImageBase()));return a.getAddressSpace().getName()+"_"+Long.toHexString(a.getOffset());}
    private String bytes(Address a,int n){
        StringBuilder b=new StringBuilder();
        for(int i=0;i<n;i++){if(i>0)b.append(' ');try{b.append(String.format("%02X",currentProgram.getMemory().getByte(a.add(i))&255));}catch(Exception e){b.append("??");}}
        return b.toString();
    }
    private String guid(Address a){
        try{
            byte[] b=new byte[16];for(int i=0;i<16;i++)b[i]=currentProgram.getMemory().getByte(a.add(i));
            long d1=((long)b[3]&255)<<24|((long)b[2]&255)<<16|((long)b[1]&255)<<8|((long)b[0]&255);
            int d2=((b[5]&255)<<8)|(b[4]&255),d3=((b[7]&255)<<8)|(b[6]&255);
            return String.format("{%08X-%04X-%04X-%02X%02X-%02X%02X%02X%02X%02X%02X}",d1,d2,d3,b[8]&255,b[9]&255,b[10]&255,b[11]&255,b[12]&255,b[13]&255,b[14]&255,b[15]&255);
        }catch(Exception e){return "UNREADABLE";}
    }
    private void dec(DecompInterface d,Function f,Path out)throws Exception{
        String e=rva(f.getEntryPoint());DecompileResults x=d.decompileFunction(f,90,monitor);
        if(x.decompileCompleted()&&x.getDecompiledFunction()!=null)Files.writeString(out.resolve("function-"+e+".c"),x.getDecompiledFunction().getC(),StandardCharsets.UTF_8);
        else Files.writeString(out.resolve("function-"+e+".error.txt"),clean(x.getErrorMessage()),StandardCharsets.UTF_8);
    }
    public void run()throws Exception{
        String[] args=getScriptArgs();if(args.length!=1)throw new IllegalArgumentException("output directory required");
        Path out=Paths.get(args[0]);Files.createDirectories(out);
        DecompInterface d=new DecompInterface();if(!d.openProgram(currentProgram))throw new IOException("decompiler open failed");
        Set<String> done=new HashSet<>();
        try(BufferedWriter s=Files.newBufferedWriter(out.resolve("summary.tsv"),StandardCharsets.UTF_8);
            BufferedWriter refs=Files.newBufferedWriter(out.resolve("references.tsv"),StandardCharsets.UTF_8);
            BufferedWriter data=Files.newBufferedWriter(out.resolve("iid-data.tsv"),StandardCharsets.UTF_8);
            BufferedWriter calls=Files.newBufferedWriter(out.resolve("connectionpoint-calls.tsv"),StandardCharsets.UTF_8)){
            s.write("target_rva\tfunction_entry_rva\tfunction_name\tstatus\n");
            refs.write("target_rva\tfrom_rva\ttype\towner_entry_rva\towner_name\n");
            data.write("target_rva\tguid\tbytes_64\n");
            calls.write("function_entry_rva\tcallsite_rva\tmnemonic\toperand\tclassification\n");
            for(String raw:TARGETS){
                monitor.checkCancelled();Address at=toAddr(Long.parseUnsignedLong(raw,16));
                Function f=currentProgram.getFunctionManager().getFunctionContaining(at);
                if(f==null)f=currentProgram.getFunctionManager().getFunctionAt(at);
                if(f==null){try{disassemble(at);createFunction(at,"REV32_BI_"+raw);f=currentProgram.getFunctionManager().getFunctionAt(at);}catch(Exception ignored){}}
                String e=f==null?"":rva(f.getEntryPoint()),n=f==null?"":clean(f.getName()),st="no-function";
                if(f!=null){if(done.add(e)){dec(d,f,out);st="decompiled";}else st="shared-function";
                    ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);
                    while(ri.hasNext()){Reference q=ri.next();Function owner=currentProgram.getFunctionManager().getFunctionContaining(q.getFromAddress());
                        refs.write(raw+"\t"+rva(q.getFromAddress())+"\t"+q.getReferenceType()+"\t"+(owner==null?"":rva(owner.getEntryPoint()))+"\t"+(owner==null?"":clean(owner.getName()))+"\n");
                        if(owner!=null&&q.getReferenceType().isCall()&&done.add("caller:"+rva(owner.getEntryPoint())))dec(d,owner,out);
                    }
                }
                s.write(raw+"\t"+e+"\t"+n+"\t"+st+"\n");
            }
            for(String raw:DATA){
                Address at=toAddr(Long.parseUnsignedLong(raw,16));data.write(raw+"\t"+guid(at)+"\t"+bytes(at,64)+"\n");
                ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);
                while(ri.hasNext()){Reference q=ri.next();Function owner=currentProgram.getFunctionManager().getFunctionContaining(q.getFromAddress());
                    refs.write(raw+"\t"+rva(q.getFromAddress())+"\t"+q.getReferenceType()+"\t"+(owner==null?"":rva(owner.getEntryPoint()))+"\t"+(owner==null?"":clean(owner.getName()))+"\n");}
            }
            for(String raw:new String[]{"660c4494","660c410f","660c4b47","660c4af5","660c99a5"}){
                Address at=toAddr(Long.parseUnsignedLong(raw,16));Function f=currentProgram.getFunctionManager().getFunctionContaining(at);
                if(f==null)f=currentProgram.getFunctionManager().getFunctionAt(at);if(f==null)continue;
                InstructionIterator it=currentProgram.getListing().getInstructions(f.getBody(),true);
                while(it.hasNext()){
                    Instruction ins=it.next();String m=ins.getMnemonicString().toUpperCase();String rep="";
                    for(int op=0;op<ins.getNumOperands();op++)rep+=(op==0?"":" | ")+clean(ins.getDefaultOperandRepresentation(op));
                    String low=rep.toLowerCase();String cl="";
                    if(low.contains("0x66029180"))cl="IID_B0";
                    else if(low.contains("0x66029190"))cl="IID_B2";
                    else if(m.startsWith("CALL")&&low.contains("+ 0x10"))cl="FindConnectionPoint_or_related";
                    else if(m.startsWith("CALL")&&low.contains("+ 0x14"))cl="Advise_or_related";
                    else if(m.startsWith("CALL")&&low.contains("+ 0x18"))cl="Unadvise_or_related";
                    else if(m.startsWith("CALL")&&low.contains("+ 0xc"))cl="GetConnectionInterface_or_related";
                    if(!cl.isEmpty())calls.write(rva(f.getEntryPoint())+"\t"+rva(ins.getAddress())+"\t"+m+"\t"+rep+"\t"+cl+"\n");
                }
            }
        }finally{d.dispose();}
        Files.writeString(out.resolve("readback-complete.txt"),"REV32-BI\n",StandardCharsets.UTF_8);
    }
}
