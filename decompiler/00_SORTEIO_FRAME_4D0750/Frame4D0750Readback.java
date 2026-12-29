// @category Sorteio
// Static-only extraction for the native VB6 frame at VA 0x004D0750.
// Import the exact main:Sorteio/Sorteio.exe PE into Ghidra first.
// Run this script in that imported program; do not launch the executable.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.io.*;

public class Frame4D0750Readback extends GhidraScript {
    private static final long ENTRY_RVA = 0xD0750L;
    private static final long NEXT_ENTRY_RVA = 0xD1A90L;

    private String clean(String s) {
        if (s == null) return "";
        return s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
    }
    private String rva(Address a) {
        return Long.toHexString(a.subtract(currentProgram.getImageBase()));
    }
    private String bytes(Instruction ins) {
        byte[] b = ins.getBytes();
        StringBuilder out = new StringBuilder();
        for (int i=0;i<b.length;i++) {
            if (i>0) out.append(' ');
            out.append(String.format("%02X", b[i] & 0xff));
        }
        return out.toString();
    }
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 1) throw new IllegalArgumentException("output directory required");
        if (currentProgram.getImageBase().getOffset() != 0x400000L)
            throw new IllegalStateException("Unexpected image base: " + currentProgram.getImageBase());
        Path out = Paths.get(args[0]);
        Files.createDirectories(out);
        Address entry = currentProgram.getImageBase().add(ENTRY_RVA);
        Address next = currentProgram.getImageBase().add(NEXT_ENTRY_RVA);
        if (!currentProgram.getMemory().contains(entry) || !currentProgram.getMemory().contains(next))
            throw new IOException("Target range is not mapped in the imported PE");

        FunctionManager fm = currentProgram.getFunctionManager();
        Function fn = fm.getFunctionAt(entry);
        if (fn == null) {
            DisassembleCommand dis = new DisassembleCommand(entry, new AddressSet(entry, next.subtract(1)), true);
            if (!dis.applyTo(currentProgram, monitor))
                throw new IOException("Ghidra disassembly failed: " + dis.getStatusMsg());
            CreateFunctionCmd create = new CreateFunctionCmd(entry);
            if (!create.applyTo(currentProgram, monitor))
                throw new IOException("Function creation failed: " + create.getStatusMsg());
            fn = fm.getFunctionAt(entry);
        }
        if (fn == null) throw new IOException("No function created at target entry");

        try (BufferedWriter w = Files.newBufferedWriter(out.resolve("frame-4D0750.asm"), StandardCharsets.UTF_8)) {
            w.write("program\t" + currentProgram.getName() + "\n");
            w.write("image_base\t" + currentProgram.getImageBase() + "\n");
            w.write("function_entry\t" + fn.getEntryPoint() + "\n");
            w.write("function_name\t" + clean(fn.getName()) + "\n");
            w.write("function_body\t" + fn.getBody() + "\n");
            w.write("rva\tva\tbytes\tinstruction\tflows\n");
            InstructionIterator it = currentProgram.getListing().getInstructions(fn.getBody(), true);
            while (it.hasNext()) {
                monitor.checkCancelled();
                Instruction ins = it.next();
                if (ins.getAddress().compareTo(next) >= 0) break;
                StringBuilder flows = new StringBuilder();
                for (Address a : ins.getFlows()) {
                    if (flows.length()>0) flows.append(',');
                    flows.append(a);
                }
                w.write(rva(ins.getAddress()) + "\t" + ins.getAddress() + "\t" +
                    bytes(ins) + "\t" + clean(ins.toString()) + "\t" + flows + "\n");
            }
        }
        try (BufferedWriter w = Files.newBufferedWriter(out.resolve("frame-4D0750-references.tsv"), StandardCharsets.UTF_8)) {
            w.write("target_va\tfrom_va\ttype\tfrom_instruction\n");
            for (long off=-0x120; off<0x1A90; off+=4) {
                Address at = entry.add(off);
                if (!currentProgram.getMemory().contains(at)) continue;
                ReferenceIterator refs = currentProgram.getReferenceManager().getReferencesTo(at);
                while (refs.hasNext()) {
                    Reference ref = refs.next();
                    Instruction ins = currentProgram.getListing().getInstructionAt(ref.getFromAddress());
                    w.write(at + "\t" + ref.getFromAddress() + "\t" + ref.getReferenceType() +
                        "\t" + (ins == null ? "" : clean(ins.toString())) + "\n");
                }
            }
        }
        DecompInterface dec = new DecompInterface();
        if (!dec.openProgram(currentProgram)) throw new IOException("Decompiler could not open imported program");
        try {
            DecompileResults result = dec.decompileFunction(fn, 120, monitor);
            if (result.decompileCompleted() && result.getDecompiledFunction()!=null)
                Files.writeString(out.resolve("frame-4D0750.c"), result.getDecompiledFunction().getC(), StandardCharsets.UTF_8);
            else
                Files.writeString(out.resolve("frame-4D0750-decompile-error.txt"), clean(result.getErrorMessage()), StandardCharsets.UTF_8);
        } finally { dec.dispose(); }
        Files.writeString(out.resolve("readback-complete.txt"),
            "Frame4D0750Readback\nimage_base=" + currentProgram.getImageBase() +
            "\nentry=" + entry + "\nnext_entry=" + next + "\n",
            StandardCharsets.UTF_8);
    }
}