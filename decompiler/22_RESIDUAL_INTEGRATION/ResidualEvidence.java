// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.pcode.PcodeOp;
import ghidra.program.model.address.Address;
import java.nio.file.*;
import java.io.*;
public class ResidualEvidence extends GhidraScript {
    private String clean(String s) { return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' '); }
    public void run() throws Exception {
        String[] a=getScriptArgs();
        Path out=Paths.get(a[0]); String key=a[1]; String style=a[2];
        if(!key.equals("fd05d")&&!key.equals("103c99")) throw new IOException("unexpected RVA");
        if(!style.equals("decompile")&&!style.equals("normalize")) throw new IOException("unexpected style");
        Address base=currentProgram.getImageBase();
        Function fn=currentProgram.getFunctionManager().getFunctionAt(base.add(Long.parseUnsignedLong(key,16)));
        if(fn==null) throw new IOException("function not indexed");
        int count=0;
        try(BufferedWriter f=Files.newBufferedWriter(out.resolve("instructions.tsv"))) {
            f.write("rva\tbytes\tinstruction\tpcode\n");
            InstructionIterator it=currentProgram.getListing().getInstructions(fn.getBody(),true);
            while(it.hasNext()) {
                monitor.checkCancelled(); Instruction i=it.next();
                StringBuilder bytes=new StringBuilder(), pcode=new StringBuilder();
                for(byte b:i.getBytes()) bytes.append(String.format("%02x",b&255));
                for(PcodeOp op:i.getPcode()) pcode.append(clean(op.toString())).append("; ");
                f.write(Long.toHexString(i.getAddress().subtract(base))+"\t"+bytes+"\t"+clean(i.toString())+"\t"+pcode+"\n"); count++;
            }
        }
        String status="unavailable",error="";
        DecompInterface dec=new DecompInterface();
        long start=System.nanoTime();
        try {
            if(!dec.setSimplificationStyle(style)||!dec.openProgram(currentProgram)) throw new IOException("decompiler initialization");
            DecompileResults r=dec.decompileFunction(fn,120,monitor);
            error=clean(r.getErrorMessage());
            if(r.decompileCompleted()&&r.getDecompiledFunction()!=null) {
                String code=r.getDecompiledFunction().getC();
                if(code!=null&&!code.isBlank()) {
                    Files.writeString(out.resolve(key+".c"),code);
                    status=style.equals("decompile")?"candidate":"normalized_candidate";
                }
            }
        } finally {dec.dispose();}
        Files.writeString(out.resolve("result.tsv"),"rva\tname\tstyle\tstatus\tinstructions\telapsed_ms\terror\n"+key+"\t"+clean(fn.getName())+"\t"+style+"\t"+status+"\t"+count+"\t"+((System.nanoTime()-start)/1_000_000)+"\t"+error+"\n");
    }
}
