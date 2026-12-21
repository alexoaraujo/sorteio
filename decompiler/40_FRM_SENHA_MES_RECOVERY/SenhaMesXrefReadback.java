// Ghidra headless readback for frmSenhaMes cross-reference inventory.
// Deliberately exports addresses, reference kinds and containing function names only.
// It does not export decompiled pseudocode or interpret credential-related behavior.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.ReferenceIterator;
import ghidra.program.model.symbol.ExternalLocation;
import java.io.File;
import java.io.PrintWriter;
import java.util.LinkedHashMap;
import java.util.Map;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

public class SenhaMesXrefReadback extends GhidraScript {
    private PrintWriter refsOut;
    private PrintWriter funcsOut;
    private PrintWriter contextOut;
    private PrintWriter externalCallsOut;
    private PrintWriter dataOut;
    private PrintWriter procStateOut;
    private PrintWriter globalStateOut;

    private static final String[][] TARGETS = {
        {"00489B40", "basSenhaMes.Proc_8_0"},
        {"0048D730", "basSenhaMes.Proc_8_2"},
        {"0048DDD0", "basSenhaMes.Proc_8_3"},
        {"004902C0", "frmSenhaMes.cmdOK_Click"},
        {"00490700", "frmSenhaMes.Form_Load"},
        {"00490AB0", "frmSenhaMes.Proc_9_2"},
        {"004DC180", "global_004DC180"},
        {"004DC280", "global_004DC280_franchise_value"},
        {"004DC038", "global_004DC038"},
        {"004DCB20", "global_004DCB20"},
        {"004ACC40", "caller_of_Proc_8_0_candidate"},
        {"0047D3E0", "frmConfigGeralRodada.cmdFechar_UnknownEvent_9"},
        {"00483880", "RotinasSQL.Proc_3_2_VersaoModulo"},
        {"00494A40", "frmProgramacao.cmdFechar_Click"},
        {"004B4F50", "frmSorteioRandomico.Form_Load"},
        {"004B6F90", "frmSorteioRandomico.Form_Unload"},
        {"004CD2C0", "frmSorteioRandomico.FinalizarVenda"},
        {"004CDC20", "frmSorteioRandomico.IniciarJogo"},
        {"004D89D0", "modVBGuard.Proc_16_0_4D89D0"},
        {"004D96F0", "modVBGuard.Proc_16_2_4D96F0"},
        {"004D9B60", "frmVBGuard.cmdEmail_Click"},
        {"004DA2B0", "frmVBGuard.Proc_17_6_4DA2B0"},
        {"004DA630", "frmVBGuard.cmdAcao_Click"},
        {"0040D88A", "cmdOK_incoming_jump_source"}
    };

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 1) throw new IllegalArgumentException("Output directory argument required");
        File outDir = new File(args[0]);
        if (!outDir.exists() && !outDir.mkdirs()) throw new Exception("Cannot create output directory");
        refsOut = new PrintWriter(new File(outDir, "references.tsv"), "UTF-8");
        funcsOut = new PrintWriter(new File(outDir, "functions.tsv"), "UTF-8");
        contextOut = new PrintWriter(new File(outDir, "instruction-context.tsv"), "UTF-8");
        externalCallsOut = new PrintWriter(new File(outDir, "computed-call-targets.tsv"), "UTF-8");
        dataOut = new PrintWriter(new File(outDir, "data-windows.tsv"), "UTF-8");
        procStateOut = new PrintWriter(new File(outDir, "proc-9-2-instructions.tsv"), "UTF-8");
        globalStateOut = new PrintWriter(new File(outDir, "global-004DC038-context.tsv"), "UTF-8");
        dataOut.println("label\tbase_va\tlength\tbytes_hex\tdwords_le");
        procStateOut.println("address\tbytes\tmnemonic\tinstruction\toperand0\toperand1\toperand2\toperand3");
        globalStateOut.println("reference_va\tfunction\tprevious_va\tprevious_instruction\treference_instruction\tnext_va\tnext_instruction\tcall_target\texternal_library\texternal_label");
        refsOut.println("target_va\ttarget_label\tdirection\tfrom_va\tto_va\treference_type\tcontaining_function\tinstruction");
        funcsOut.println("target_va\ttarget_label\tfunction_found\tfunction_name\tentry_va\tbody_min\tbody_max");
        contextOut.println("address\tfunction\tbytes\tmnemonic\tinstruction\tflow_type\tfallthrough\toperand0\toperand1\toperand2\toperand3");
        externalCallsOut.println("caller_va\tcaller_label\tcallsite_va\ttarget_address\texternal_library\texternal_label\toriginal_import_name\tinstruction");
        try {
            writeDataWindow("VBGlobal_COMDEF_cluster", "00419C60", 0x50);
            writeDataWindow("SenhaMes_metadata_0041CCE0", "0041CCE0", 0x40);
            writeDataWindow("franchise_global_004DC280", "004DC280", 0x20);
            writeDataWindow("Screen_IID_descriptor_candidate", "0041E08C", 0x20);
            for (String[] target : TARGETS) {
                monitor.checkCancelled();
                Address address = toAddr("0x" + target[0]);
                Function function = currentProgram.getFunctionManager().getFunctionAt(address);
                if (function == null) function = currentProgram.getFunctionManager().getFunctionContaining(address);
                if (function == null) {
                    funcsOut.println(target[0] + "\t" + target[1] + "\tfalse\t\t\t\t");
                } else {
                    funcsOut.println(target[0] + "\t" + target[1] + "\ttrue\t" +
                        clean(function.getName()) + "\t" + function.getEntryPoint() + "\t" +
                        function.getBody().getMinAddress() + "\t" + function.getBody().getMaxAddress());
                }
                writeInstructionContext(address);
                ReferenceIterator it = currentProgram.getReferenceManager().getReferencesTo(address);
                while (it.hasNext()) {
                    Reference ref = it.next();
                    Address from = ref.getFromAddress();
                    writeInstructionContext(from);
                    if ("004DC038".equals(target[0])) {
                        Instruction refIns = currentProgram.getListing().getInstructionAt(from);
                        Instruction prevIns = refIns == null ? null : currentProgram.getListing().getInstructionBefore(refIns.getAddress());
                        Instruction nextIns = refIns == null ? null : currentProgram.getListing().getInstructionAfter(refIns.getAddress());
                        String callTarget = "";
                        String callLibrary = "";
                        String callLabel = "";
                        if (nextIns != null) {
                            for (Reference nextRef : currentProgram.getReferenceManager().getReferencesFrom(nextIns.getAddress())) {
                                if (nextRef.getReferenceType().isCall()) {
                                    callTarget = nextRef.getToAddress().toString();
                                    ghidra.program.model.symbol.Symbol nextSymbol = currentProgram.getSymbolTable().getPrimarySymbol(nextRef.getToAddress());
                                    ExternalLocation nextExternal = nextSymbol == null ? null : currentProgram.getExternalManager().getExternalLocation(nextSymbol);
                                    if (nextExternal != null) {
                                        callLibrary = clean(nextExternal.getLibraryName());
                                        callLabel = clean(nextExternal.getLabel());
                                    }
                                }
                            }
                        }
                        Function stateOwner = currentProgram.getFunctionManager().getFunctionContaining(from);
                        globalStateOut.println(from + "\t" +
                            (stateOwner == null ? "" : clean(stateOwner.getName()) + "@" + stateOwner.getEntryPoint()) + "\t" +
                            (prevIns == null ? "" : prevIns.getAddress().toString()) + "\t" +
                            (prevIns == null ? "" : clean(prevIns.toString())) + "\t" +
                            (refIns == null ? "" : clean(refIns.toString())) + "\t" +
                            (nextIns == null ? "" : nextIns.getAddress().toString()) + "\t" +
                            (nextIns == null ? "" : clean(nextIns.toString())) + "\t" +
                            callTarget + "\t" + callLibrary + "\t" + callLabel);
                    }
                    Function owner = currentProgram.getFunctionManager().getFunctionContaining(from);
                    Instruction ins = currentProgram.getListing().getInstructionAt(from);
                    refsOut.println(target[0] + "\t" + target[1] + "\tIN\t" + from + "\t" +
                        ref.getToAddress() + "\t" + ref.getReferenceType() + "\t" +
                        (owner == null ? "" : clean(owner.getName()) + "@" + owner.getEntryPoint()) + "\t" +
                        (ins == null ? "" : clean(ins.getMnemonicString())));
                }
                if ("00490AB0".equals(target[0]) && function != null && function.getBody() != null) {
                    for (Instruction stateIns : currentProgram.getListing().getInstructions(function.getBody(), true)) {
                        StringBuilder stateBytes = new StringBuilder();
                        for (byte b : stateIns.getBytes()) stateBytes.append(String.format("%02X", b & 0xff));
                        String[] stateOperands = new String[4];
                        for (int i = 0; i < stateOperands.length; i++) {
                            stateOperands[i] = i < stateIns.getNumOperands() ? clean(stateIns.getDefaultOperandRepresentation(i)) : "";
                        }
                        procStateOut.println(stateIns.getAddress() + "\t" + stateBytes + "\t" +
                            clean(stateIns.getMnemonicString()) + "\t" + clean(stateIns.toString()) + "\t" +
                            String.join("\t", stateOperands));
                    }
                }
                if (function != null && function.getBody() != null) {
                    for (Instruction ins : currentProgram.getListing().getInstructions(function.getBody(), true)) {
                        for (Reference ref : currentProgram.getReferenceManager().getReferencesFrom(ins.getAddress())) {
                            if (ref.getReferenceType().isCall() || ref.getReferenceType().isJump()) {
                                writeInstructionContext(ins.getAddress());
                                if ("COMPUTED_CALL".equals(ref.getReferenceType().toString())) {
                                    ghidra.program.model.symbol.Symbol externalSymbol = currentProgram.getSymbolTable().getPrimarySymbol(ref.getToAddress());
                                    ExternalLocation external = externalSymbol == null ? null : currentProgram.getExternalManager().getExternalLocation(externalSymbol);
                                    externalCallsOut.println(target[0] + "\t" + clean(target[1]) + "\t" +
                                        ref.getFromAddress() + "\t" + ref.getToAddress() + "\t" +
                                        (external == null ? "" : clean(external.getLibraryName())) + "\t" +
                                        (external == null ? "" : clean(external.getLabel())) + "\t" +
                                        (external == null ? "" : clean(external.getOriginalImportedName())) + "\t" +
                                        clean(ins.getMnemonicString()));
                                }
                                refsOut.println(target[0] + "\t" + target[1] + "\tOUT\t" +
                                    ref.getFromAddress() + "\t" + ref.getToAddress() + "\t" +
                                    ref.getReferenceType() + "\t" + clean(function.getName()) + "@" +
                                    function.getEntryPoint() + "\t" + clean(ins.getMnemonicString()));
                            }
                        }
                    }
                }
            }
        } finally {
            refsOut.close();
            funcsOut.close();
            contextOut.close();
            externalCallsOut.close();
            dataOut.close();
            procStateOut.close();
            globalStateOut.close();
        }
        println("Sorteio frmSenhaMes reference readback complete; pseudocode intentionally omitted.");
    }


    private void writeDataWindow(String label, String baseHex, int length) throws Exception {
        Address base = toAddr("0x" + baseHex);
        byte[] bytes = new byte[length];
        currentProgram.getMemory().getBytes(base, bytes);
        StringBuilder hex = new StringBuilder();
        StringBuilder dwords = new StringBuilder();
        for (int i = 0; i < bytes.length; i++) hex.append(String.format("%02X", bytes[i] & 0xff));
        ByteBuffer bb = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN);
        for (int i = 0; i + 4 <= bytes.length; i += 4) {
            if (i > 0) dwords.append(";");
            dwords.append(String.format("%s=0x%08X", base.add(i), bb.getInt(i)));
        }
        dataOut.println(clean(label) + "\t" + base + "\t" + length + "\t" + hex + "\t" + dwords);
    }
    private void writeInstructionContext(Address address) throws Exception {
        Instruction ins = currentProgram.getListing().getInstructionAt(address);
        if (ins == null) return;
        Function owner = currentProgram.getFunctionManager().getFunctionContaining(address);
        StringBuilder bytes = new StringBuilder();
        for (byte b : ins.getBytes()) bytes.append(String.format("%02X", b & 0xff));
        String[] operands = new String[4];
        for (int i = 0; i < operands.length; i++) {
            operands[i] = i < ins.getNumOperands() ? clean(ins.getDefaultOperandRepresentation(i)) : "";
        }
        contextOut.println(address + "\t" + (owner == null ? "" : clean(owner.getName()) + "@" + owner.getEntryPoint()) +
            "\t" + bytes + "\t" + clean(ins.getMnemonicString()) + "\t" + clean(ins.toString()) +
            "\t" + ins.getFlowType() + "\t" + ins.getFallThrough() + "\t" + String.join("\t", operands));
    }

    private String clean(String value) {
        if (value == null) return "";
        return value.replace("\\", "/").replace("\t", " ").replace("\r", " ").replace("\n", " ");
    }
}
