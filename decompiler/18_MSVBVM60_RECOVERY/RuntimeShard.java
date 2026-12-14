// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.Address;
import java.nio.file.*;
import java.io.*;
public class RuntimeShard extends GhidraScript {
    public void run() throws Exception {
        String[] a=getScriptArgs();
        Path out=Paths.get(a[0]);
        int shard=Integer.parseInt(a[1]);
        Path pseudo=Files.createDirectories(out.resolve("pseudocode"));
        Address base=currentProgram.getImageBase();
        DecompInterface dec=new DecompInterface();
        if(!dec.openProgram(currentProgram)) throw new IOException("decompiler open failed");
        long deadline=System.nanoTime()+120_000_000_000L;
        int ordinal=0;
        try(BufferedWriter f=Files.newBufferedWriter(out.resolve("functions.tsv"));
            BufferedWriter e=Files.newBufferedWriter(out.resolve("flows.tsv"))) {
            f.write("rva\tstatus\n");
            e.write("function_rva\tsource_rva\tflow_type\ttarget_rva\n");
            FunctionIterator it=currentProgram.getFunctionManager().getFunctions(true);
            while(it.hasNext()) {
                monitor.checkCancelled();
                Function fn=it.next();
                if(ordinal++%16!=shard) continue;
                long rva=fn.getEntryPoint().subtract(base);
                String key=Long.toHexString(rva);
                InstructionIterator instructions=currentProgram.getListing().getInstructions(fn.getBody(),true);
                while(instructions.hasNext()) {
                    Instruction i=instructions.next();
                    if(!i.getFlowType().isCall()&&!i.getFlowType().isJump()) continue;
                    Address[] dest=i.getFlows();
                    if(dest.length==0) e.write(key+"\t"+Long.toHexString(i.getAddress().subtract(base))+"\t"+i.getFlowType()+"\t\n");
                    for(Address d:dest) e.write(key+"\t"+Long.toHexString(i.getAddress().subtract(base))+"\t"+i.getFlowType()+"\t"+(d.getAddressSpace().equals(base.getAddressSpace())?Long.toHexString(d.subtract(base)):"")+"\n");
                }
                String status="budget_exhausted";
                if(System.nanoTime()<deadline) {
                    DecompileResults res=dec.decompileFunction(fn,3,monitor);
                    boolean ok=res.decompileCompleted()&&res.getDecompiledFunction()!=null;
                    status=ok?"candidate":"unavailable";
                    if(ok) Files.writeString(pseudo.resolve(key+".c"),res.getDecompiledFunction().getC());
                }
                f.write(key+"\t"+status+"\n");
            }
        } finally { dec.dispose(); }
        Files.writeString(out.resolve("complete.txt"),Integer.toString(shard)+"\n");
    }
}
