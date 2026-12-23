import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.mem.MemoryBlock;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileOutputStream;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;

public class ExportMSVBVM60SingleTarget extends GhidraScript {
    private String q(String s) {
        if (s == null) return "\"\"";
        return "\"" + s.replace("\"", "\"\"").replace("\r", " ").replace("\n", " ") + "\"";
    }
    private BufferedWriter writer(File f) throws Exception {
        return new BufferedWriter(new OutputStreamWriter(new FileOutputStream(f), StandardCharsets.UTF_8));
    }
    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length != 2) {
            throw new IllegalArgumentException("Expected exactly: <VA_HEX> <output-directory>");
        }
        String requested = args[0].replaceFirst("^(0x|0X)", "").toUpperCase();
        long raw = Long.parseLong(requested, 16);
        Address address = toAddr(raw);
        File out = new File(args[1]);
        if (!out.exists() && !out.mkdirs()) throw new Exception("Cannot create output directory: " + out);

        MemoryBlock block = currentProgram.getMemory().getBlock(address);
        Function fn = currentProgram.getFunctionManager().getFunctionContaining(address);
        if (fn == null) fn = currentProgram.getFunctionManager().getFunctionAt(address);

        File reportFile = new File(out, "target-" + requested + "-status.txt");
        try (BufferedWriter report = writer(reportFile)) {
            report.write("requested_va=" + requested + "\n");
            report.write("program=" + currentProgram.getName() + "\n");
            report.write("image_base=" + currentProgram.getImageBase() + "\n");
            report.write("memory_block=" + (block == null ? "NONE" : block.getName()) + "\n");
            report.write("memory_executable=" + (block != null && block.isExecute()) + "\n");
            report.write("function_found=" + (fn != null) + "\n");
            if (fn == null) {
                report.write("status=NO_EXISTING_FUNCTION_BOUNDARY\n");
                report.write("note=No function was created; inspect bytes and boundary evidence separately.\n");
                println("No existing function boundary at " + requested + "; no decompilation attempted.");
                return;
            }
            report.write("function_entry=" + fn.getEntryPoint() + "\n");
            report.write("function_name=" + fn.getName() + "\n");
            report.write("function_body_bytes=" + fn.getBody().getNumAddresses() + "\n");
            report.write("function_thunk=" + fn.isThunk() + "\n");
            report.write("function_external=" + fn.isExternal() + "\n");
            if (block == null || !block.isExecute() || fn.isExternal()) {
                report.write("status=REJECTED_NON_EXECUTABLE_OR_EXTERNAL\n");
                println("Target rejected: not in executable memory or function is external.");
                return;
            }
            DecompInterface decomp = new DecompInterface();
            try {
                decomp.toggleCCode(true);
                decomp.toggleSyntaxTree(false);
                if (!decomp.openProgram(currentProgram)) {
                    report.write("status=DECOMPILER_OPEN_FAILED\n");
                    report.write("error=" + decomp.getLastMessage() + "\n");
                    return;
                }
                DecompileResults result = decomp.decompileFunction(fn, 15, monitor);
                boolean ok = result != null && result.decompileCompleted()
                    && result.getDecompiledFunction() != null;
                report.write("decompile_completed=" + ok + "\n");
                report.write("decompiler_error=" + (result == null ? "NO_RESULT" : result.getErrorMessage()) + "\n");
                if (ok) {
                    File cFile = new File(out, "target-" + requested + ".c");
                    try (BufferedWriter c = writer(cFile)) {
                        c.write("/* requested_va=" + requested + "\n");
                        c.write(" * function_entry=" + fn.getEntryPoint() + "\n");
                        c.write(" * function_name=" + fn.getName() + "\n");
                        c.write(" * source_sha256=3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e\n");
                        c.write(" * static decompilation only; not runtime semantics */\n\n");
                        c.write(result.getDecompiledFunction().getC());
                    }
                    report.write("status=DECOMPILE_OK\n");
                    report.write("output=" + cFile.getName() + "\n");
                } else {
                    report.write("status=DECOMPILE_FAILED\n");
                }
            } finally {
                decomp.dispose();
            }
        }
        println("Single-target export finished for " + requested);
    }
}
