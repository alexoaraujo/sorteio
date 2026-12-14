// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.Address;
import java.nio.file.*;
import java.io.*;
public class RetryFunction extends GhidraScript {
    private String clean(String s) {return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
    public void run() throws Exception {
        String[] a=getScriptArgs();
        Path out=Paths.get(a[0]);
        String key=a[1];
        if(!key.equals("fd05d")&&!key.equals("103c99")) throw new IOException("unexpected RVA");
        Address at=currentProgram.getImageBase().add(Long.parseUnsignedLong(key,16));
        Function fn=currentProgram.getFunctionManager().getFunctionAt(at);
        if(fn==null) throw new IOException("function not indexed");
        DecompInterface dec=new DecompInterface();
        if(!dec.openProgram(currentProgram)) throw new IOException("open failed");
        String status="unavailable",error="";
        long start=System.nanoTime();
        try {
            DecompileResults r=dec.decompileFunction(fn,60,monitor);
            if(r.decompileCompleted()&&r.getDecompiledFunction()!=null) {
                String code=r.getDecompiledFunction().getC();
                if(code!=null&&!code.isBlank()) {Files.writeString(out.resolve(key+".c"),code);status="candidate";}
            }
            error=clean(r.getErrorMessage());
        } finally {dec.dispose();}
        long ms=(System.nanoTime()-start)/1_000_000;
        Files.writeString(out.resolve("result.tsv"),"rva\tname\tstatus\telapsed_ms\terror\n"+key+"\t"+clean(fn.getName())+"\t"+status+"\t"+ms+"\t"+error+"\n");
    }
}
