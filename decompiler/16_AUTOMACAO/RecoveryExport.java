// Export analysis candidates, not certified source.
// @category Sorteio
import ghidra.app.util.headless.HeadlessScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;
import java.util.*;

public class RecoveryExport extends HeadlessScript {
    private String clean(String s) { return s.replace('\t',' ').replace('\n',' ').replace('\r',' '); }
    @Override public void run() throws Exception {
        String[] args = getScriptArgs();
        Path out = Paths.get(args[0]);
        Set<Long> seeds = new HashSet<>();
        for (String s: Files.readAllLines(Paths.get(args[1]), StandardCharsets.US_ASCII))
            if (!s.isBlank()) seeds.add(Long.parseUnsignedLong(s.trim(),16));
        Address base = currentProgram.getImageBase();
        Path pseudo = Files.createDirectories(out.resolve("pseudocode"));
        // Match the timeout-status contract already used by RuntimeIndex.
        java.lang.reflect.Method statusMethod;
        try { statusMethod = HeadlessScript.class.getMethod("analysisTimeoutOccurred"); }
        catch (NoSuchMethodException e) { statusMethod = HeadlessScript.class.getMethod("getHeadlessAnalysisTimeoutStatus"); }
        boolean timedOut = (Boolean) statusMethod.invoke(this);
        Files.writeString(out.resolve("analysis-status.txt"), timedOut ? "timeout\n" : "complete\n");
        boolean own = currentProgram.getName().toLowerCase(Locale.ROOT).startsWith("ctrl");
        // Runtime has no inventoried seeds: do not start native decompiler unnecessarily.
        DecompInterface dec = (!seeds.isEmpty() || own) ? new DecompInterface() : null;
        if (dec != null && !dec.openProgram(currentProgram)) {
            dec.dispose();
            throw new IOException("decompiler open failed");
        }
        try (BufferedWriter f = Files.newBufferedWriter(out.resolve("ghidra_functions.tsv"));
             BufferedWriter e = Files.newBufferedWriter(out.resolve("ghidra_flows.tsv"));
             BufferedWriter d = Files.newBufferedWriter(out.resolve("ghidra_decompilation.tsv"))) {
            f.write("entry_rva\tname\tbody_addresses\n");
            e.write("function_rva\tsource_rva\tflow_type\ttarget_rva\n");
            d.write("entry_rva\tstatus\n");
            FunctionIterator it = currentProgram.getFunctionManager().getFunctions(true);
            int ownCount = 0;
            while (it.hasNext()) {
                monitor.checkCancelled();
                Function fn = it.next();
                long rva = fn.getEntryPoint().subtract(base);
                f.write(Long.toHexString(rva)+"\t"+clean(fn.getName())+"\t"+fn.getBody().getNumAddresses()+"\n");
                InstructionIterator instructions = currentProgram.getListing().getInstructions(fn.getBody(),true);
                while (instructions.hasNext()) {
                    Instruction i = instructions.next();
                    if (!i.getFlowType().isCall() && !i.getFlowType().isJump()) continue;
                    Address[] flows = i.getFlows();
                    if (flows.length == 0) e.write(Long.toHexString(rva)+"\t"+Long.toHexString(i.getAddress().subtract(base))+"\t"+i.getFlowType()+"\t\n");
                    for (Address dest: flows) {
                        String target = dest.getAddressSpace().equals(base.getAddressSpace()) ? Long.toHexString(dest.subtract(base)) : "";
                        e.write(Long.toHexString(rva)+"\t"+Long.toHexString(i.getAddress().subtract(base))+"\t"+i.getFlowType()+"\t"+target+"\n");
                    }
                }
                if (seeds.contains(rva) || (own && ownCount++ < 100)) {
                    DecompileResults result = dec.decompileFunction(fn, 20, monitor);
                    boolean ok = result.decompileCompleted() && result.getDecompiledFunction() != null;
                    d.write(Long.toHexString(rva)+"\t"+(ok?"candidate":"unavailable")+"\n");
                    if (ok) Files.writeString(pseudo.resolve(Long.toHexString(rva)+".c"), result.getDecompiledFunction().getC());
                    seeds.remove(rva);
                }
            }
            for (long missing: seeds) d.write(Long.toHexString(missing)+"\tnot_recognized_as_function\n");
        } finally { if (dec != null) dec.dispose(); }
        monitor.checkCancelled();
        Files.writeString(out.resolve("ghidra_complete.txt"),"Export completed; does not prove analysis completeness.\n");
    }
}
