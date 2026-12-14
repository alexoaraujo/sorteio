// @category Sorteio
import ghidra.app.util.headless.HeadlessScript;
import ghidra.program.model.listing.*;
import java.nio.file.*;
import java.io.*;
public class RuntimeIndex extends HeadlessScript {
    public void run() throws Exception {
        Path out=Paths.get(getScriptArgs()[0]);
        boolean timedOut;
        try {
            java.lang.reflect.Method m;
            try { m=HeadlessScript.class.getMethod("analysisTimeoutOccurred"); }
            catch(NoSuchMethodException e) { m=HeadlessScript.class.getMethod("getHeadlessAnalysisTimeoutStatus"); }
            timedOut=(Boolean)m.invoke(this);
        } catch(ReflectiveOperationException e) { throw new IOException("cannot verify timeout status",e); }
        try(BufferedWriter f=Files.newBufferedWriter(out.resolve("functions.tsv"))) {
            f.write("rva\tname\n");
            FunctionIterator it=currentProgram.getFunctionManager().getFunctions(true);
            while(it.hasNext()) {
                Function fn=it.next();
                long rva=fn.getEntryPoint().subtract(currentProgram.getImageBase());
                f.write(Long.toHexString(rva)+"\t"+fn.getName().replace('\t',' ').replace('\n',' ')+"\n");
            }
        }
        Files.writeString(out.resolve("analysis-status.txt"),timedOut?"timeout\n":"complete\n");
    }
}
