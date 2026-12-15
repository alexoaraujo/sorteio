import ghidra.app.util.headless.HeadlessScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;

public class MSDERUNLoadInit extends HeadlessScript {
    private String clean(String s) {
        if (s == null) return "";
        return s.replace("\t", " ").replace("\r", " ").replace("\n", " ");
    }
    private String hex(byte[] b) {
        StringBuilder s = new StringBuilder();
        for (byte x : b) s.append(String.format("%02X", x & 0xff));
        return s.toString();
    }
    @Override
    public void run() throws Exception {
        if (getScriptArgs().length < 1) throw new IllegalArgumentException("output directory required");
        Path out = Paths.get(getScriptArgs()[0]);
        Path pseudo = out.resolve("pseudocode");
        Files.createDirectories(pseudo);
        StringBuilder summary = new StringBuilder("target_va\trva\tlabel\tfunction_name\tentry_va\tbody_bytes\tstatus\n");
        StringBuilder instructions = new StringBuilder("target_va\taddress\tbytes\tmnemonic\toperands\tflow\n");
        StringBuilder references = new StringBuilder("target_va\tfrom_va\tfrom_function\treference_type\tprimary\n");
        long[] rvas = {0x4EA7L, 0x4F62L, 0x4C4CL};
        String[] labels = {"IPersistStorage_Load", "IPersistStorage_Save_IPersistStreamInit_Save", "IPersistStreamInit_Load"};
        boolean requiredOk = true;
        DecompInterface decomp = new DecompInterface();
        if (!decomp.openProgram(currentProgram)) throw new IllegalStateException("DecompInterface openProgram failed");
        try {
            FunctionManager fm = currentProgram.getFunctionManager();
            Listing listing = currentProgram.getListing();
            ReferenceManager rm = currentProgram.getReferenceManager();
            Address imageBase = currentProgram.getImageBase();
            for (int i = 0; i < rvas.length; i++) {
                monitor.checkCancelled();
                Address entry = imageBase.add(rvas[i]);
                Function fn = fm.getFunctionAt(entry);
                if (fn == null) {
                    try { fn = createFunction(entry, "FUN_" + Long.toHexString(entry.getOffset()).toUpperCase()); }
                    catch (Exception ignored) { fn = fm.getFunctionAt(entry); }
                }
                String status = "FUNCTION_NOT_CREATED";
                long bodyBytes = 0;
                if (fn != null) {
                    bodyBytes = fn.getBody().getNumAddresses();
                    DecompileResults result = decomp.decompileFunction(fn, 60, monitor);
                    if (result != null && result.decompileCompleted() && result.getDecompiledFunction() != null) {
                        Files.writeString(pseudo.resolve(String.format("%08X.c", entry.getOffset())),
                            result.getDecompiledFunction().getC(), StandardCharsets.UTF_8);
                        status = "DECOMPILED";
                    } else status = "DECOMPILATION_INCOMPLETE";
                    InstructionIterator it = listing.getInstructions(fn.getBody(), true);
                    while (it.hasNext()) {
                        Instruction ins = it.next();
                        StringBuilder ops = new StringBuilder();
                        for (int op = 0; op < ins.getNumOperands(); op++) {
                            if (op > 0) ops.append(" ; ");
                            ops.append(clean(ins.getDefaultOperandRepresentation(op)));
                        }
                        instructions.append(String.format("%08X\t%08X\t%s\t%s\t%s\t%s\n",
                            entry.getOffset(), ins.getAddress().getOffset(), hex(ins.getBytes()),
                            clean(ins.getMnemonicString()), ops, clean(ins.getFlowType().toString())));
                    }
                }
                if ((i == 0 || i == 2) && !"DECOMPILED".equals(status)) requiredOk = false;
                summary.append(String.format("%08X\t%08X\t%s\t%s\t%08X\t%d\t%s\n",
                    entry.getOffset(), rvas[i], labels[i], fn == null ? "" : clean(fn.getName()),
                    fn == null ? 0 : fn.getEntryPoint().getOffset(), bodyBytes, status));
                ReferenceIterator refs = rm.getReferencesTo(entry);
                while (refs.hasNext()) {
                    Reference ref = refs.next();
                    Function source = fm.getFunctionContaining(ref.getFromAddress());
                    references.append(String.format("%08X\t%08X\t%s\t%s\t%s\n",
                        entry.getOffset(), ref.getFromAddress().getOffset(),
                        source == null ? "" : clean(source.getName()),
                        clean(ref.getReferenceType().toString()), Boolean.toString(ref.isPrimary())));
                }
            }
        } finally {
            decomp.dispose();
        }
        Files.writeString(out.resolve("functions.tsv"), summary, StandardCharsets.UTF_8);
        Files.writeString(out.resolve("instructions.tsv"), instructions, StandardCharsets.UTF_8);
        Files.writeString(out.resolve("references.tsv"), references, StandardCharsets.UTF_8);
        Files.writeString(out.resolve("complete.txt"), requiredOk ? "required_targets_decompiled\n" : "required_target_decompilation_incomplete\n", StandardCharsets.UTF_8);
        if (!requiredOk) throw new IllegalStateException("One or more required MSDERUN targets did not decompile");
    }
}
