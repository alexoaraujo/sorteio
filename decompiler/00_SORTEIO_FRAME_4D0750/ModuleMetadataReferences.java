// @category Sorteio
// Static reference inventory for VB6 module descriptors and metadata targets.
// Run only inside Ghidra after importing the exact PE; never launches the target.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.CodeUnit;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.ReferenceIterator;
import ghidra.program.model.symbol.ReferenceManager;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;

public class ModuleMetadataReferences extends GhidraScript {
    private static final long[] TARGETS = {
        0x0040CCD8L, 0x0040CC68L, 0x0040CDB8L,
        0x0040D350L, 0x0040CF40L, 0x0040D5F0L, 0x00411288L,
        0x00417D20L, 0x00417DEC, 0x00417E34L, 0x00417E64L,
        0x00417EC4L, 0x00417EF4L, 0x00417F24L, 0x00417F54L,
        0x00417F9CL, 0x00417FFCL, 0x00418044L, 0x0041805CL,
        0x0041811CL, 0x00418134L, 0x0041813CL, 0x00418148L,
        0x00418194L, 0x004188C0L, 0x0041891CL, 0x00479ED8L,
        0x004799ECL, 0x00479A6CL, 0x00479A2CL, 0x004799ACL,
        0x004DC2A4L, 0x004DC2B4L, 0x004DC108L, 0x004DC110L,
        0x004DC164L, 0x004DC16CL, 0x004DC194L, 0x004DC19CL,
        0x004DC1A8L, 0x004DC1B0L
    };

    private String clean(String value) {
        if (value == null) return "";
        return value.replace('\t', ' ').replace('\r', ' ').replace('\n', ' ');
    }

    public void run() throws Exception {
        if (currentProgram.getImageBase().getOffset() != 0x400000L)
            throw new IllegalStateException("Expected PE ImageBase 0x00400000");
        String[] args = getScriptArgs();
        if (args.length != 1) throw new IllegalArgumentException("output directory required");
        Path out = Paths.get(args[0]);
        Files.createDirectories(out);

        ReferenceManager manager = currentProgram.getReferenceManager();
        List<String> rows = new ArrayList<>();
        rows.add("target_va\tfrom_va\treference_type\tsource_type\toperand_index\tprimary\tfrom_unit_type\tfrom_instruction");
        for (long value : TARGETS) {
            monitor.checkCancelled();
            Address target = currentProgram.getAddressFactory().getDefaultAddressSpace().getAddress(value);
            if (!currentProgram.getMemory().contains(target)) {
                rows.add(String.format("%08X\t\tUNMAPPED\t\t\t\t\t", value));
                continue;
            }
            ReferenceIterator iterator = manager.getReferencesTo(target);
            while (iterator.hasNext()) {
                monitor.checkCancelled();
                Reference ref = iterator.next();
                Address from = ref.getFromAddress();
                CodeUnit unit = currentProgram.getListing().getCodeUnitAt(from);
                Instruction instruction = currentProgram.getListing().getInstructionAt(from);
                String unitType = unit == null ? "" : unit.getClass().getSimpleName();
                String instructionText = instruction == null ? "" : clean(instruction.toString());
                rows.add(target + "\t" + from + "\t" + ref.getReferenceType() + "\t" +
                    ref.getSource() + "\t" + ref.getOperandIndex() + "\t" +
                    ref.isPrimary() + "\t" + unitType + "\t" + instructionText);
            }
        }
        Files.write(out.resolve("module-metadata-references.tsv"), rows, StandardCharsets.UTF_8);
        Files.writeString(out.resolve("module-metadata-references-status.txt"),
            "ModuleMetadataReferences\nimage_base=" + currentProgram.getImageBase() +
            "\ntarget_count=" + TARGETS.length +
            "\nrows_including_header=" + rows.size() +
            "\nNote: only references known to the imported Ghidra program are exported.\n",
            StandardCharsets.UTF_8);
    }
}
