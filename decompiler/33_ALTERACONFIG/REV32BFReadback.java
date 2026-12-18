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

public class REV32BFReadback extends GhidraScript {
    private static final String[] TARGETS = {
        "660ba0e5", "660b9e62", "660b71f7", "660eb0a6",
        "660c3fcd", "660c3c49", "660c3e03", "660ba943",
        "660c4b86", "660c4b47"
    };
    private static final String[] DATA = {
        "6602e240", "6602e700", "6602e6a8", "66029180",
        "66028e20", "660290f0"
    };
    private String clean(String s) {
        return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
    }
    private String rva(Address a) {
        return Long.toHexString(a.subtract(currentProgram.getImageBase()));
    }
    private String bytes(Address a, int n) throws Exception {
        StringBuilder b = new StringBuilder();
        for (int i=0;i<n;i++) {
            if (i>0) b.append(' ');
            try { b.append(String.format("%02X", currentProgram.getMemory().getByte(a.add(i)) & 0xff)); }
            catch (Exception e) { b.append("??"); }
        }
        return b.toString();
    }
    private String ascii(Address a, int n) {
        StringBuilder b = new StringBuilder();
        for (int i=0;i<n;i++) {
            try {
                int v = currentProgram.getMemory().getByte(a.add(i)) & 0xff;
                if (v == 0) break;
                b.append(v >= 32 && v < 127 ? (char)v : '.');
            } catch (Exception e) { break; }
        }
        return b.toString();
    }
    private void decompile(DecompInterface dec, Function fn, Path out) throws Exception {
        String entry = rva(fn.getEntryPoint());
        DecompileResults result = dec.decompileFunction(fn, 90, monitor);
        if (result.decompileCompleted() && result.getDecompiledFunction() != null) {
            Files.writeString(out.resolve("function-" + entry + ".c"),
                result.getDecompiledFunction().getC(), StandardCharsets.UTF_8);
        } else {
            Files.writeString(out.resolve("function-" + entry + ".error.txt"),
                clean(result.getErrorMessage()), StandardCharsets.UTF_8);
        }
    }
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 1) throw new IllegalArgumentException("output directory required");
        Path out = Paths.get(args[0]);
        Files.createDirectories(out);
        DecompInterface dec = new DecompInterface();
        if (!dec.openProgram(currentProgram)) throw new IOException("decompiler open failed");
        Set<String> done = new HashSet<>();
        try (BufferedWriter summary = Files.newBufferedWriter(out.resolve("summary.tsv"), StandardCharsets.UTF_8);
             BufferedWriter refs = Files.newBufferedWriter(out.resolve("references.tsv"), StandardCharsets.UTF_8);
             BufferedWriter callers = Files.newBufferedWriter(out.resolve("callers.tsv"), StandardCharsets.UTF_8);
             BufferedWriter data = Files.newBufferedWriter(out.resolve("data-readback.tsv"), StandardCharsets.UTF_8)) {
            summary.write("target_rva\tfunction_entry_rva\tfunction_name\tstatus\terror\n");
            refs.write("target_rva\tfrom_rva\ttype\towner_entry_rva\towner_name\n");
            callers.write("target_rva\tcaller_entry_rva\tcaller_name\tcallsite_rva\n");
            data.write("target_rva\tbytes_128\tascii_128\n");
            for (String raw : TARGETS) {
                monitor.checkCancelled();
                Address target = toAddr(Long.parseUnsignedLong(raw,16));
                Function fn = currentProgram.getFunctionManager().getFunctionContaining(target);
                if (fn == null) fn = currentProgram.getFunctionManager().getFunctionAt(target);
                String entry = fn == null ? "" : rva(fn.getEntryPoint());
                String name = fn == null ? "" : fn.getName();
                String status = "no-function", error = "";
                if (fn != null) {
                    if (done.add(entry)) {
                        DecompileResults result = dec.decompileFunction(fn, 90, monitor);
                        if (result.decompileCompleted() && result.getDecompiledFunction() != null) {
                            Files.writeString(out.resolve("function-" + entry + ".c"),
                                result.getDecompiledFunction().getC(), StandardCharsets.UTF_8);
                            status = "decompiled";
                        } else { status = "unavailable"; error = clean(result.getErrorMessage()); }
                    } else status = "shared-function";
                    ReferenceIterator incoming = currentProgram.getReferenceManager().getReferencesTo(target);
                    while (incoming.hasNext()) {
                        Reference ref = incoming.next();
                        Function owner = currentProgram.getFunctionManager().getFunctionContaining(ref.getFromAddress());
                        String ownerEntry = owner == null ? "" : rva(owner.getEntryPoint());
                        String ownerName = owner == null ? "" : clean(owner.getName());
                        refs.write(raw+"\t"+rva(ref.getFromAddress())+"\t"+ref.getReferenceType()+"\t"+ownerEntry+"\t"+ownerName+"\n");
                        if (ref.getReferenceType().isCall()) callers.write(raw+"\t"+ownerEntry+"\t"+ownerName+"\t"+rva(ref.getFromAddress())+"\n");
                        if (owner != null && done.add("caller:"+ownerEntry)) decompile(dec,owner,out);
                    }
                }
                summary.write(raw+"\t"+entry+"\t"+clean(name)+"\t"+status+"\t"+error+"\n");
            }
            for (String raw : DATA) {
                Address at = toAddr(Long.parseUnsignedLong(raw,16));
                data.write(raw+"\t"+bytes(at,128)+"\t"+clean(ascii(at,128))+"\n");
                ReferenceIterator incoming = currentProgram.getReferenceManager().getReferencesTo(at);
                while (incoming.hasNext()) {
                    Reference ref = incoming.next();
                    Function owner = currentProgram.getFunctionManager().getFunctionContaining(ref.getFromAddress());
                    refs.write(raw+"\t"+rva(ref.getFromAddress())+"\t"+ref.getReferenceType()+"\t"+
                        (owner == null ? "" : rva(owner.getEntryPoint()))+"\t"+
                        (owner == null ? "" : clean(owner.getName()))+"\n");
                }
            }
        } finally { dec.dispose(); }
        Files.writeString(out.resolve("readback-complete.txt"),"REV32-BF\n",StandardCharsets.UTF_8);
    }
}
