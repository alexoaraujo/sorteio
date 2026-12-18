// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import ghidra.program.model.symbol.*;
import ghidra.program.model.mem.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.io.*;

public class REV32AUReadback extends GhidraScript {
    private static final String[] TARGETS = {
        "660d3b7c", "660d3f63", "660d4b5c",
        "660ecb25", "660ecda0", "660ece92",
        "660ecb97", "660ece12", "660ecefa",
        "660f1c2c", "660f1c91",
        "660d6227", "660d623e", "660d6268", "660ecf8a",
        "660dd2eb", "6600b240", "660d61f5", "660f1be3",
        "660f1b50", "660d13e9", "660d400b", "6600a0f3",
        "660ec4d8", "660d6433", "6600a11f",
        "6600bf70", "6600bf3b", "6600bf04",
        "660f194c", "660f1aaf", "660f1cb3", "6600b161", "6600a156",
        "6600b17c", "6600a962", "660ce6d1", "660e3b6b", "660f3cf2",
        "660d6415", "660d6442", "660d645b", "660097db", "6600b0fc",
        "6600986f", "660098b8", "6600904f", "660090c5",
        "66009581", "660053ec", "6600b1cd",
        "6600959e", "66009777", "660097b2", "6600ab41",
        "660095b2", "66009914", "6600abf1", "6600ac67",
        "6600993d", "6600948b", "6600ae08", "6600b27f",
        "6600ac19", "6600ace9", "6600b156", "660d62e5", "6600a07d",
        "660099b4", "6600950d", "6600953e", "6600af13", "6600ad61",
        "660093ab", "6600aea7", "6600aec6", "6600a900", "660c9b4", "660c4494",
        "660c410f", "660c4168", "660c4ae1", "660c3c49", "660c3e03", "660c4af5",
        "660c4b47", "660c4b86", "66006e10",
        "6606ff18", "660c3fcd", "660c4b63", "660c3aba", "660b702c", "660ba943", "660ba0e5", "660b9e62", "660b71f7", "660eb0a6", "660611ca", "660610b3", "660610eb"
    };
    private static final String[] DATA_TARGETS = { "6601ab28", "6601ab38", "66028e20", "660290f0", "66029180", "6601a0f0", "66028d64", "6602e700", "66029130", "6602e6a8", "660307c0", "66029190", "66030780", "660307d0", "6602e240", "66010740", "6610e7a0" };
    private static final Set<String> ENTRY_TARGETS = new HashSet<>(Arrays.asList(
        "660d3f63", "660d4b5c", "660ecb25", "660ecda0", "660ece92",
        "660ecb97", "660ece12", "660ecefa", "660f1c2c", "660f1c91",
        "660d6227", "660d623e", "660d6268", "660ecf8a",
        "660dd2eb", "6600b240", "660d61f5", "660f1be3",
        "660f1b50", "660d13e9", "660d400b", "6600a0f3",
        "660ec4d8", "660d6433", "6600a11f",
        "6600bf70", "6600bf3b", "6600bf04",
        "660f194c", "660f1aaf", "660f1cb3", "6600b161", "6600a156",
        "6600b17c", "6600a962", "660ce6d1", "660e3b6b", "660f3cf2",
        "660d6415", "660d6442", "660d645b", "660097db", "6600b0fc",
        "6600986f", "660098b8", "6600904f", "660090c5",
        "66009581", "660053ec", "6600b1cd",
        "6600959e", "66009777", "660097b2", "6600ab41",
        "660095b2", "66009914", "6600abf1", "6600ac67",
        "6600993d", "6600948b", "6600ae08", "6600b27f",
        "6600ac19", "6600ace9", "6600b156", "660d62e5", "6600a07d",
        "660099b4", "6600950d", "6600953e", "6600af13", "6600ad61",
        "660093ab", "6600aea7", "6600aec6", "6600a900", "660c9b4", "660c4494",
        "660c410f", "660c4168", "660c4ae1", "660c3c49", "660c3e03", "660c4af5",
        "660c4b47", "660c4b86", "66006e10",
        "6606ff18", "660c3fcd", "660c4b63", "660c3aba", "660b702c", "660ba943", "660ba0e5", "660b9e62", "660b71f7", "660eb0a6", "660611ca", "660610b3", "660610eb"
    ));
    private String clean(String s) {
        if (s == null) return "";
        return s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
    }
    private String key(Address a) {
        return Long.toHexString(a.subtract(currentProgram.getImageBase()));
    }
    private void writeWindow(Path out, String label, Address center, long radius) throws Exception {
        Address lo = center.subtract(radius);
        Address hi = center.add(radius);
        Listing listing = currentProgram.getListing();
        try (BufferedWriter w = Files.newBufferedWriter(out.resolve(label + ".asm"), StandardCharsets.UTF_8)) {
            InstructionIterator it = listing.getInstructions(new AddressSet(lo, hi), true);
            while (it.hasNext()) {
                Instruction ins = it.next();
                w.write(key(ins.getAddress()) + "\t" + ins.getAddress() + "\t" +
                    clean(ins.toString()) + "\t" + Arrays.toString(ins.getBytes()));
                Address[] flows = ins.getFlows();
                if (flows.length > 0) {
                    w.write("\tflows=");
                    for (int i=0;i<flows.length;i++) {
                        if (i>0) w.write(",");
                        w.write(flows[i].toString());
                    }
                }
                w.newLine();
            }
        }
    }
    private String rawBytes(Address at, int before, int after) {
        StringBuilder b = new StringBuilder();
        Address start = at.subtract(before);
        for (int i=0;i<before+after;i++) {
            if (i>0) b.append(' ');
            try { b.append(String.format("%02X", currentProgram.getMemory().getByte(start.add(i)) & 0xff)); }
            catch (Exception e) { b.append("??"); }
        }
        return b.toString();
    }
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 1) throw new IllegalArgumentException("output directory required");
        Path out = Paths.get(args[0]);
        Files.createDirectories(out);
        DecompInterface dec = new DecompInterface();
        if (!dec.openProgram(currentProgram)) throw new IOException("decompiler open failed");
        Set<String> done = new HashSet<>();
        try (BufferedWriter data = Files.newBufferedWriter(out.resolve("data-constants.tsv"), StandardCharsets.UTF_8);
             BufferedWriter dataRefs = Files.newBufferedWriter(out.resolve("data-references.tsv"), StandardCharsets.UTF_8)) {
            data.write("address\tbytes16\n");
            dataRefs.write("target\tref_source\tref_type\tfunction_entry\tfunction_name\n");
            for (String raw : DATA_TARGETS) {
                Address at = toAddr(Long.parseUnsignedLong(raw,16));
                data.write(at + "\t" + rawBytes(at,0,raw.equals("6602e700") ? 64 : 16) + "\n");
                ReferenceIterator ri = currentProgram.getReferenceManager().getReferencesTo(at);
                while (ri.hasNext()) {
                    Reference ref = ri.next();
                    Function owner = currentProgram.getFunctionManager().getFunctionContaining(ref.getFromAddress());
                    dataRefs.write(raw + "\t" + key(ref.getFromAddress()) + "\t" + ref.getReferenceType() + "\t" +
                        (owner == null ? "" : key(owner.getEntryPoint())) + "\t" + (owner == null ? "" : clean(owner.getName())) + "\n");
                }
            }
        }
        try (BufferedWriter summary = Files.newBufferedWriter(out.resolve("summary.tsv"), StandardCharsets.UTF_8);
             BufferedWriter refs = Files.newBufferedWriter(out.resolve("references.tsv"), StandardCharsets.UTF_8);
             BufferedWriter mem = Files.newBufferedWriter(out.resolve("memory-map.txt"), StandardCharsets.UTF_8)) {
            summary.write("target_rva\tfunction_entry_rva\tfunction_name\tinstruction_at_target\tdecompile_status\terror\n");
            refs.write("target_rva\tref_source_rva\tref_type\tcontaining_function_rva\tcontaining_function_name\n");
            mem.write("program=" + currentProgram.getName() + "\nimage_base=" + currentProgram.getImageBase() + "\n");
            for (MemoryBlock block : currentProgram.getMemory().getBlocks())
                mem.write(block.getName()+"\t"+block.getStart()+"\t"+block.getEnd()+"\t"+block.getSize()+"\t"+block.isInitialized()+"\n");
            for (String raw : TARGETS) {
                monitor.checkCancelled();
                Address target = toAddr(Long.parseUnsignedLong(raw,16));
                DisassembleCommand dis = new DisassembleCommand(target, null, false);
                dis.applyTo(currentProgram, monitor);
                if (ENTRY_TARGETS.contains(raw) && currentProgram.getFunctionManager().getFunctionAt(target) == null) {
                    CreateFunctionCmd create = new CreateFunctionCmd(target);
                    create.applyTo(currentProgram, monitor);
                }
                Instruction at = currentProgram.getListing().getInstructionAt(target);
                Function fn = currentProgram.getFunctionManager().getFunctionContaining(target);
                if (fn == null) fn = currentProgram.getFunctionManager().getFunctionAt(target);
                String entry = fn == null ? "" : key(fn.getEntryPoint());
                String name = fn == null ? "" : fn.getName();
                String status = "no-function";
                String error = "";
                if (fn != null) {
                    if (done.add(entry)) {
                        DecompileResults result = dec.decompileFunction(fn, 60, monitor);
                        if (result.decompileCompleted() && result.getDecompiledFunction() != null) {
                            Files.writeString(out.resolve("function-" + entry + ".c"),
                                result.getDecompiledFunction().getC(), StandardCharsets.UTF_8);
                            status = "decompiled";
                        } else {
                            status = "unavailable";
                            error = clean(result.getErrorMessage());
                        }
                    } else {
                        status = Files.exists(out.resolve("function-" + entry + ".c")) ? "shared-decompilation" : "shared-unavailable";
                    }
                } else if (at != null) {
                    status = "instruction-only";
                } else {
                    status = "unmapped";
                }
                summary.write(raw + "\t" + entry + "\t" + clean(name) + "\t" +
                    (at == null ? "" : clean(at.toString())) + "\t" + status + "\t" + error + "\n");
                writeWindow(out, "window-" + raw, target, 0x100);
                Files.writeString(out.resolve("bytes-" + raw + ".txt"),
                    "target="+target+"\nbytes[-0x40,+0x80)="+rawBytes(target,0x40,0x80)+"\n", StandardCharsets.UTF_8);
                ReferenceIterator incoming = currentProgram.getReferenceManager().getReferencesTo(target);
                while (incoming.hasNext()) {
                    Reference ref = incoming.next();
                    Address src = ref.getFromAddress();
                    Function caller = currentProgram.getFunctionManager().getFunctionContaining(src);
                    refs.write(raw + "\t" + key(src) + "\t" + ref.getReferenceType() + "\t" +
                        (caller == null ? "" : key(caller.getEntryPoint())) + "\t" +
                        (caller == null ? "" : clean(caller.getName())) + "\n");
                    writeWindow(out, "callsite-" + raw + "-" + key(src), src, 0x20);
                }
            }
        } finally {
            dec.dispose();
        }
        Files.writeString(out.resolve("readback-complete.txt"), "REV32-AU\n", StandardCharsets.UTF_8);
    }
}
