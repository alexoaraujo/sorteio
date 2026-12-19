// @category Sorteio
// Focused, read-only Ghidra readback for AlteraConfig globals and callback thunks.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;
import java.util.*;

public class ACReadback48 extends GhidraScript {
    private static final String[] TARGETS = {
        "0040B130", "00403C8E", "00401D50", "00401D56", "00401D5C",
        "0040E008", "0040E038"
    };
    private String clean(String s) {
        return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
    }
    private String hx(Address a) { return a == null ? "" : a.toString(); }
    private void decompile(DecompInterface dec, Function fn, Path out) throws Exception {
        String name = fn.getEntryPoint().toString().replace(':','_');
        DecompileResults r = dec.decompileFunction(fn, 120, monitor);
        if (r.decompileCompleted() && r.getDecompiledFunction() != null)
            Files.writeString(out.resolve("function-" + name + ".c"), r.getDecompiledFunction().getC(), StandardCharsets.UTF_8);
        else
            Files.writeString(out.resolve("function-" + name + ".error.txt"), clean(r.getErrorMessage()), StandardCharsets.UTF_8);
    }
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 1) throw new IllegalArgumentException("usage: ACReadback48 OUTPUT_DIR");
        Path out = Paths.get(args[0]); Files.createDirectories(out);
        DecompInterface dec = new DecompInterface();
        if (!dec.openProgram(currentProgram)) throw new IOException("decompiler open failed");
        Set<String> dumped = new HashSet<>();
        try (BufferedWriter targets = Files.newBufferedWriter(out.resolve("targets.tsv"), StandardCharsets.UTF_8);
             BufferedWriter refs = Files.newBufferedWriter(out.resolve("references.tsv"), StandardCharsets.UTF_8);
             BufferedWriter insns = Files.newBufferedWriter(out.resolve("referencing-instructions.tsv"), StandardCharsets.UTF_8)) {
            targets.write("target_va\trva\tbytes\tfunction_entry\tfunction_name\n");
            refs.write("target_va\tfrom_va\tref_type\tis_read\tis_write\tis_call\towner_entry\towner_name\n");
            insns.write("target_va\tinstruction_va\tmnemonic\toperands\tfunction_entry\n");
            for (String raw : TARGETS) {
                monitor.checkCancelled();
                Address at = toAddr(Long.parseUnsignedLong(raw, 16));
                Function containing = currentProgram.getFunctionManager().getFunctionContaining(at);
                if (containing == null) containing = currentProgram.getFunctionManager().getFunctionAt(at);
                String bytes = "";
                try {
                    byte[] b = new byte[16]; currentProgram.getMemory().getBytes(at, b);
                    StringBuilder sb = new StringBuilder();
                    for (byte v : b) { if (sb.length()>0) sb.append(' '); sb.append(String.format("%02X", v & 255)); }
                    bytes = sb.toString();
                } catch (Exception ignored) {}
                targets.write(raw+"\t"+Long.toHexString(at.subtract(currentProgram.getImageBase()))+"\t"+bytes+"\t"+
                    (containing==null?"":hx(containing.getEntryPoint()))+"\t"+(containing==null?"":clean(containing.getName()))+"\n");
                if (containing != null && dumped.add(containing.getEntryPoint().toString()))
                    decompile(dec, containing, out);
                ReferenceIterator it = currentProgram.getReferenceManager().getReferencesTo(at);
                while (it.hasNext()) {
                    Reference r = it.next();
                    Function owner = currentProgram.getFunctionManager().getFunctionContaining(r.getFromAddress());
                    refs.write(raw+"\t"+hx(r.getFromAddress())+"\t"+r.getReferenceType()+"\t"+
                        r.getReferenceType().isRead()+"\t"+r.getReferenceType().isWrite()+"\t"+
                        r.getReferenceType().isCall()+"\t"+(owner==null?"":hx(owner.getEntryPoint()))+"\t"+
                        (owner==null?"":clean(owner.getName()))+"\n");
                    Instruction ins = currentProgram.getListing().getInstructionAt(r.getFromAddress());
                    if (ins != null) {
                        String ops="";
                        for(int i=0;i<ins.getNumOperands();i++) ops+=(i==0?"":" | ")+clean(ins.getDefaultOperandRepresentation(i));
                        insns.write(raw+"\t"+hx(ins.getAddress())+"\t"+clean(ins.getMnemonicString())+"\t"+ops+"\t"+
                            (owner==null?"":hx(owner.getEntryPoint()))+"\n");
                    }
                    if (owner != null && dumped.add("ref:"+owner.getEntryPoint()))
                        decompile(dec, owner, out);
                }
            }
        } finally { dec.dispose(); }
        Files.writeString(out.resolve("AC-R48-readback-complete.txt"),
            "Static reference readback only; indirect/computed references may not appear as direct xrefs.\n",
            StandardCharsets.UTF_8);
    }
}
