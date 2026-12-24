import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.ReferenceIterator;
import ghidra.program.model.symbol.ReferenceManager;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

public class MSVBVM60TargetedAnalysis extends GhidraScript {
    private static final long[] FUNCTION_TARGETS = {
        0x66004933L, 0x66009AF7L, 0x66004AC5L, 0x66004B13L,
        0x66004B30L, 0x66004BA4L, 0x66009BD3L, 0x6600EA20L,
        0x660653ABL, 0x66059C7DL, 0x6605B67CL, 0x66068595L,
        0x66068653L, 0x66068685L, 0x6606873CL, 0x66068770L,
        0x660687A4L, 0x66067109L, 0x660A0394L, 0x66064762L,
        0x66063F3BL
    };

    private static final long[] GLOBAL_TARGETS = {
        0x6610EC40L, 0x6610EC50L, 0x6610EC54L, 0x6610EC58L,
        0x6610F160L, 0x6610E76CL, 0x6610E648L
    };

    private String csv(String value) {
        if (value == null) return "";
        return "\"" + value.replace("\"", "\"\"").replace("\\r", " ").replace("\n", " ") + "\"";
    }

    private String hex(long value) {
        return String.format(Locale.ROOT, "%08X", value);
    }

    private Function functionFor(FunctionManager manager, Address address) {
        Function f = manager.getFunctionAt(address);
        if (f == null) f = manager.getFunctionContaining(address);
        return f;
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args == null || args.length < 1) {
            throw new IllegalArgumentException("Expected output directory as the first script argument");
        }

        Path out = Paths.get(args[0]);
        Path functionDir = out.resolve("functions");
        Files.createDirectories(functionDir);

        FunctionManager fm = currentProgram.getFunctionManager();
        ReferenceManager rm = currentProgram.getReferenceManager();
        Map<Long, Function> functions = new LinkedHashMap<>();
        List<String> functionRows = new ArrayList<>();
        List<String> missingRows = new ArrayList<>();

        for (long target : FUNCTION_TARGETS) {
            Address address = toAddr(target);
            Function f = functionFor(fm, address);
            if (f == null) {
                try {
                    disassemble(address);
                    f = createFunction(address, null);
                } catch (Exception ex) {
                    println("Could not establish targeted function at " + hex(target) + ": " + ex);
                }
            }
            if (f == null) {
                missingRows.add(hex(target) + ",NO_FUNCTION_AFTER_TARGETED_DISASSEMBLY");
                continue;
            }
            functions.putIfAbsent(f.getEntryPoint().getOffset(), f);
        }

        DecompInterface decompiler = new DecompInterface();
        if (!decompiler.openProgram(currentProgram)) {
            throw new IllegalStateException("Ghidra DecompInterface could not open current program");
        }

        for (Map.Entry<Long, Function> entry : functions.entrySet()) {
            monitor.checkCancelled();
            Function f = entry.getValue();
            String entryHex = hex(f.getEntryPoint().getOffset());
            String safeName = f.getName().replaceAll("[^A-Za-z0-9_.-]", "_");
            String filename = entryHex + "_" + safeName + ".c";
            String status;
            String code;
            try {
                DecompileResults result = decompiler.decompileFunction(f, 120, monitor);
                if (result.decompileCompleted() && result.getDecompiledFunction() != null) {
                    status = "PASS";
                    code = result.getDecompiledFunction().getC();
                } else {
                    status = "INCOMPLETE";
                    code = "/* decompilation incomplete: " + result.getErrorMessage() + " */\n";
                }
            } catch (Exception ex) {
                status = "ERROR";
                code = "/* decompilation error: " + ex.toString() + " */\n";
            }
            Files.writeString(functionDir.resolve(filename), code, StandardCharsets.UTF_8);
            functionRows.add(csv(entryHex) + "," + csv(f.getName()) + "," + csv(status) + "," + csv(filename));
        }
        decompiler.dispose();

        List<String> globalRows = new ArrayList<>();
        for (long target : GLOBAL_TARGETS) {
            monitor.checkCancelled();
            Address address = toAddr(target);
            ReferenceIterator refs = rm.getReferencesTo(address);
            while (refs.hasNext()) {
                Reference ref = refs.next();
                Address from = ref.getFromAddress();
                Function owner = fm.getFunctionContaining(from);
                Instruction instruction = currentProgram.getListing().getInstructionAt(from);
                globalRows.add(csv(hex(target)) + "," + csv(from.toString()) + "," +
                    csv(owner == null ? "NO_FUNCTION" : owner.getName()) + "," +
                    csv(ref.getReferenceType().toString()) + "," +
                    csv(Integer.toString(ref.getOperandIndex())) + "," +
                    csv(instruction == null ? "" : instruction.toString()));
            }
        }

        List<String> listingRows = new ArrayList<>();
        for (Map.Entry<Long, Function> entry : functions.entrySet()) {
            monitor.checkCancelled();
            Function f = entry.getValue();
            InstructionIterator instructions = currentProgram.getListing().getInstructions(f.getBody(), true);
            while (instructions.hasNext()) {
                Instruction instruction = instructions.next();
                byte[] raw = instruction.getBytes();
                StringBuilder bytes = new StringBuilder();
                for (byte b : raw) bytes.append(String.format(Locale.ROOT, "%02X", b & 0xff));
                listingRows.add(csv(hex(f.getEntryPoint().getOffset())) + "," +
                    csv(hex(instruction.getAddress().getOffset())) + "," +
                    csv(bytes.toString()) + "," +
                    csv(instruction.getMnemonicString()) + "," +
                    csv(instruction.toString()));
            }
        }

        List<String> functionXrefRows = new ArrayList<>();
        for (long target : FUNCTION_TARGETS) {
            monitor.checkCancelled();
            Address address = toAddr(target);
            ReferenceIterator refs = rm.getReferencesTo(address);
            while (refs.hasNext()) {
                Reference ref = refs.next();
                Address from = ref.getFromAddress();
                Function owner = fm.getFunctionContaining(from);
                Instruction instruction = currentProgram.getListing().getInstructionAt(from);
                functionXrefRows.add(csv(hex(target)) + "," + csv(from.toString()) + "," +
                    csv(owner == null ? "NO_FUNCTION" : owner.getName()) + "," +
                    csv(ref.getReferenceType().toString()) + "," +
                    csv(Integer.toString(ref.getOperandIndex())) + "," +
                    csv(instruction == null ? "" : instruction.toString()));
            }
        }

        Files.writeString(out.resolve("instruction-listing.csv"),
            "function_entry_va,instruction_va,bytes_hex,mnemonic,instruction\n" +
            String.join("\n", listingRows) + (listingRows.isEmpty() ? "" : "\n"),
            StandardCharsets.UTF_8);
        Files.writeString(out.resolve("function-index.csv"),
            "entry_va,function_name,decompile_status,pseudocode_file\n" +
            String.join("\n", functionRows) + (functionRows.isEmpty() ? "" : "\n"),
            StandardCharsets.UTF_8);
        Files.writeString(out.resolve("unresolved-function-targets.csv"),
            "target_va,status\n" + String.join("\n", missingRows) + (missingRows.isEmpty() ? "" : "\n"),
            StandardCharsets.UTF_8);
        Files.writeString(out.resolve("global-xrefs.csv"),
            "target_va,from_va,owner_function,reference_type,operand_index,instruction\n" +
            String.join("\n", globalRows) + (globalRows.isEmpty() ? "" : "\n"),
            StandardCharsets.UTF_8);
        Files.writeString(out.resolve("function-xrefs.csv"),
            "target_va,from_va,owner_function,reference_type,operand_index,instruction\n" +
            String.join("\n", functionXrefRows) + (functionXrefRows.isEmpty() ? "" : "\n"),
            StandardCharsets.UTF_8);

        String summary = "# MSVBVM60 targeted Ghidra static analysis\n\n" +
            "- Program: " + currentProgram.getName() + "\n" +
            "- Image base: " + currentProgram.getImageBase() + "\n" +
            "- Language: " + currentProgram.getLanguageID().getIdAsString() + "\n" +
            "- Compiler spec: " + currentProgram.getCompilerSpec().getCompilerSpecID().getIdAsString() + "\n" +
            "- Analysis mode: targeted disassembly; broad auto-analysis disabled to fit hosted runner limits\n" +
            "- Target addresses requested: " + FUNCTION_TARGETS.length + "\n" +
            "- Machine instructions exported: " + listingRows.size() + "\n" +
            "- Unique containing functions decompiled: " + functions.size() + "\n" +
            "- Global references exported: " + globalRows.size() + "\n" +
            "- Function references exported: " + functionXrefRows.size() + "\n" +
            "- Unresolved function addresses: " + missingRows.size() + "\n\n" +
            "This is static analysis only. No PE/COM entry point was invoked.\n";
        Files.writeString(out.resolve("summary.md"), summary, StandardCharsets.UTF_8);

        println("MSVBVM60 targeted Ghidra analysis complete: functions=" + functions.size() +
            ", global_xrefs=" + globalRows.size() + ", function_xrefs=" + functionXrefRows.size() +
            ", unresolved=" + missingRows.size());
    }
}
