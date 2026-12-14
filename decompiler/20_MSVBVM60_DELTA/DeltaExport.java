// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.pcode.PcodeOp;
import ghidra.program.model.address.Address;
import java.nio.file.*;
import java.io.*;
public class DeltaExport extends GhidraScript {
    private String clean(String s) {return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
    public void run() throws Exception {
        String[] a=getScriptArgs();
        Path out=Paths.get(a[0]);
        boolean low=a[2].startsWith("low-");
        DecompInterface dec=new DecompInterface();
        if(low && !dec.setSimplificationStyle("firstpass")) throw new IOException("firstpass unsupported");
        if(!dec.openProgram(currentProgram)) throw new IOException("open failed");
        Address base=currentProgram.getImageBase();
        try(BufferedWriter result=Files.newBufferedWriter(out.resolve("results.tsv"))) {
            result.write("rva\tname\tstatus\telapsed_ms\terror\n");
            for(String key:Files.readAllLines(Paths.get(a[1]))) {
                if(key.isBlank()) continue;
                monitor.checkCancelled();
                if(!key.matches("[0-9a-f]+")) throw new IOException("bad RVA");
                Function fn=currentProgram.getFunctionManager().getFunctionAt(base.add(Long.parseUnsignedLong(key,16)));
                if(fn==null) throw new IOException("missing function "+key);
                try(BufferedWriter f=Files.newBufferedWriter(out.resolve(key+".instructions.tsv"))) {
                    f.write("rva\tbytes\tinstruction\tpcode\n");
                    InstructionIterator it=currentProgram.getListing().getInstructions(fn.getBody(),true);
                    while(it.hasNext()) {
                        Instruction i=it.next();
                        StringBuilder bytes=new StringBuilder(),pcode=new StringBuilder();
                        for(byte b:i.getBytes()) bytes.append(String.format("%02x",b&255));
                        for(PcodeOp op:i.getPcode()) pcode.append(clean(op.toString())).append("; ");
                        f.write(Long.toHexString(i.getAddress().subtract(base))+"\t"+bytes+"\t"+clean(i.toString())+"\t"+pcode+"\n");
                    }
                }
                long start=System.nanoTime();
                DecompileResults r=dec.decompileFunction(fn,low?25:5,monitor);
                String status="unavailable";
                if(r.decompileCompleted()&&r.getDecompiledFunction()!=null) {
                    String c=r.getDecompiledFunction().getC();
                    if(c!=null&&!c.isBlank()) {
                        Files.writeString(out.resolve(key+".c"),c);
                        status=low?"low_level_candidate":"candidate";
                    }
                }
                result.write(key+"\t"+clean(fn.getName())+"\t"+status+"\t"+((System.nanoTime()-start)/1_000_000)+"\t"+clean(r.getErrorMessage())+"\n");
                result.flush();
            }
        } finally {dec.dispose();}
    }
}
