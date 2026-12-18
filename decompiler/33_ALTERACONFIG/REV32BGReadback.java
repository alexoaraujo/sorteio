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

public class REV32BGReadback extends GhidraScript {
    private static final String[] TARGETS = {
        "660b702c","660ba943","660ba0e5","660b9e62","660b71f7",
        "660eb0a6","660eb126","660ed0d9",
        "660c3fcd","660c3c49","660c3e03",
        "660b645d","660b61ae","660b773d","660b6da4",
        "660b7205","660b78fe","660c456e","660b92e7"
    };
    private static final String[] DATA = {
        "66029120","6602e6a8","66029130","660307d0",
        "660307c0","66029140","66029180","6602e240"
    };
    private String clean(String s) {
        return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
    }
    private String rva(Address a) {
        return Long.toHexString(a.subtract(currentProgram.getImageBase()));
    }
    private String bytes(Address a, int n) {
        StringBuilder b = new StringBuilder();
        for (int i=0;i<n;i++) {
            if (i>0) b.append(' ');
            try { b.append(String.format("%02X",currentProgram.getMemory().getByte(a.add(i)) & 0xff)); }
            catch (Exception e) { b.append("??"); }
        }
        return b.toString();
    }
    private String guid(Address a) {
        try {
            byte[] b = new byte[16];
            for (int i=0;i<16;i++) b[i]=currentProgram.getMemory().getByte(a.add(i));
            long d1=((long)b[3]&255)<<24|((long)b[2]&255)<<16|((long)b[1]&255)<<8|((long)b[0]&255);
            int d2=((b[5]&255)<<8)|(b[4]&255);
            int d3=((b[7]&255)<<8)|(b[6]&255);
            return String.format("{%08X-%04X-%04X-%02X%02X-%02X%02X%02X%02X%02X%02X}",
                d1,d2,d3,b[8]&255,b[9]&255,b[10]&255,b[11]&255,b[12]&255,b[13]&255,b[14]&255,b[15]&255);
        } catch (Exception e) { return "UNREADABLE"; }
    }
    private void decompile(DecompInterface dec, Function fn, Path out) throws Exception {
        String entry=rva(fn.getEntryPoint());
        DecompileResults result=dec.decompileFunction(fn,90,monitor);
        if (result.decompileCompleted() && result.getDecompiledFunction()!=null) {
            Files.writeString(out.resolve("function-"+entry+".c"),result.getDecompiledFunction().getC(),StandardCharsets.UTF_8);
        } else {
            Files.writeString(out.resolve("function-"+entry+".error.txt"),clean(result.getErrorMessage()),StandardCharsets.UTF_8);
        }
    }
    private String classify(String mnemonic,int op) {
        String m=mnemonic.toUpperCase();
        if (m.equals("MOV") || m.equals("MOVZX") || m.equals("MOVSX")) return op==0 ? "WRITE" : "READ";
        if (m.equals("CMP") || m.equals("TEST") || m.startsWith("PUSH")) return "READ";
        if (Arrays.asList("AND","OR","XOR","ADD","SUB","ADC","SBB","INC","DEC","NEG","NOT","BTS","BTR","BTC","XCHG").contains(m)) return "READ_WRITE";
        return "REVIEW";
    }
    public void run() throws Exception {
        String[] args=getScriptArgs();
        if(args.length!=1) throw new IllegalArgumentException("output directory required");
        Path out=Paths.get(args[0]); Files.createDirectories(out);
        DecompInterface dec=new DecompInterface();
        if(!dec.openProgram(currentProgram)) throw new IOException("decompiler open failed");
        Set<String> done=new HashSet<>();
        try(BufferedWriter summary=Files.newBufferedWriter(out.resolve("summary.tsv"),StandardCharsets.UTF_8);
            BufferedWriter refs=Files.newBufferedWriter(out.resolve("references.tsv"),StandardCharsets.UTF_8);
            BufferedWriter data=Files.newBufferedWriter(out.resolve("guid-data.tsv"),StandardCharsets.UTF_8);
            BufferedWriter fields=Files.newBufferedWriter(out.resolve("field-access.tsv"),StandardCharsets.UTF_8)) {
            summary.write("target_rva\tfunction_entry_rva\tfunction_name\tstatus\n");
            refs.write("target_rva\tfrom_rva\ttype\towner_entry_rva\towner_name\n");
            data.write("target_rva\tguid_at_start\tbytes_64\n");
            fields.write("field_offset\tinstruction_rva\taccess\toperand\tmnemonic\tfunction_entry_rva\tfunction_name\n");
            for(String raw:TARGETS) {
                monitor.checkCancelled();
                Address at=toAddr(Long.parseUnsignedLong(raw,16));
                Function fn=currentProgram.getFunctionManager().getFunctionContaining(at);
                if(fn==null) fn=currentProgram.getFunctionManager().getFunctionAt(at);
                String entry=fn==null?"":rva(fn.getEntryPoint());
                String name=fn==null?"":clean(fn.getName());
                String status="no-function";
                if(fn!=null) {
                    if(done.add(entry)) { decompile(dec,fn,out); status="decompiled"; }
                    else status="shared-function";
                    ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);
                    while(ri.hasNext()) {
                        Reference ref=ri.next();
                        Function owner=currentProgram.getFunctionManager().getFunctionContaining(ref.getFromAddress());
                        String oe=owner==null?"":rva(owner.getEntryPoint());
                        String on=owner==null?"":clean(owner.getName());
                        refs.write(raw+"\t"+rva(ref.getFromAddress())+"\t"+ref.getReferenceType()+"\t"+oe+"\t"+on+"\n");
                        if(owner!=null && ref.getReferenceType().isCall() && done.add("caller:"+oe)) decompile(dec,owner,out);
                    }
                }
                summary.write(raw+"\t"+entry+"\t"+name+"\t"+status+"\n");
            }
            for(String raw:DATA) {
                Address at=toAddr(Long.parseUnsignedLong(raw,16));
                data.write(raw+"\t"+guid(at)+"\t"+bytes(at,64)+"\n");
                ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(at);
                while(ri.hasNext()) {
                    Reference ref=ri.next();
                    Function owner=currentProgram.getFunctionManager().getFunctionContaining(ref.getFromAddress());
                    refs.write(raw+"\t"+rva(ref.getFromAddress())+"\t"+ref.getReferenceType()+"\t"+
                        (owner==null?"":rva(owner.getEntryPoint()))+"\t"+(owner==null?"":clean(owner.getName()))+"\n");
                }
            }
            Listing listing=currentProgram.getListing();
            InstructionIterator it=listing.getInstructions(true);
            while(it.hasNext()) {
                monitor.checkCancelled();
                Instruction ins=it.next();
                Function owner=currentProgram.getFunctionManager().getFunctionContaining(ins.getAddress());
                for(int op=0;op<ins.getNumOperands();op++) {
                    String rep=ins.getDefaultOperandRepresentation(op).toLowerCase();
                    if(!rep.contains("[") || !(rep.contains("0xd4") || rep.contains("0xdc"))) continue;
                    String field=rep.contains("0xd4")?"0xD4":"0xDC";
                    fields.write(field+"\t"+rva(ins.getAddress())+"\t"+classify(ins.getMnemonicString(),op)+"\t"+
                        clean(rep)+"\t"+ins.getMnemonicString()+"\t"+
                        (owner==null?"":rva(owner.getEntryPoint()))+"\t"+
                        (owner==null?"":clean(owner.getName()))+"\n");
                }
            }
        } finally { dec.dispose(); }
        Files.writeString(out.resolve("readback-complete.txt"),"REV32-BG\n",StandardCharsets.UTF_8);
    }
}
