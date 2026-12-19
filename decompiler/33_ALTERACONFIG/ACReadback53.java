// @category Sorteio
// AC-R53: independent Ghidra readback for VB6 Form.Load sink candidates.
// Static only. Never executes the target PE.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

public class ACReadback53 extends GhidraScript {
  private static final long[][] LOADS = {
    {0x00403C45L, 0x00408430L},
    {0x00402D72L, 0x0040D5C0L}
  };
  private String hx(Address a) { return a == null ? "" : a.toString(); }
  private String clean(String s) {
    return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
  }
  private String blockName(Address a) {
    MemoryBlock b = currentProgram.getMemory().getBlock(a);
    return b == null ? "" : b.getName();
  }
  private String functionName(Address a) {
    Function f = currentProgram.getFunctionManager().getFunctionAt(a);
    if (f == null) f = currentProgram.getFunctionManager().getFunctionContaining(a);
    return f == null ? "" : hx(f.getEntryPoint()) + ":" + clean(f.getName());
  }
  private void refs(BufferedWriter w, Address target, String kind) throws IOException {
    ReferenceIterator it = currentProgram.getReferenceManager().getReferencesTo(target);
    while (it.hasNext()) {
      Reference r = it.next();
      Function f = currentProgram.getFunctionManager().getFunctionContaining(r.getFromAddress());
      Instruction ins = currentProgram.getListing().getInstructionAt(r.getFromAddress());
      w.write(kind+"\t"+hx(target)+"\t"+hx(r.getFromAddress())+"\t"+r.getReferenceType()+"\t"+
        (f==null?"":hx(f.getEntryPoint()))+"\t"+(f==null?"":clean(f.getName()))+"\t"+
        (ins==null?"":clean(ins.toString()))+"\n");
    }
  }
  public void run() throws Exception {
    String[] args = getScriptArgs();
    if (args.length != 1) throw new IllegalArgumentException("usage: ACReadback53 OUTPUT_DIR");
    Path out = Paths.get(args[0]);
    Files.createDirectories(out);
    try (BufferedWriter table = Files.newBufferedWriter(out.resolve("load-candidates.tsv"), StandardCharsets.UTF_8);
         BufferedWriter xrefs = Files.newBufferedWriter(out.resolve("load-xrefs.tsv"), StandardCharsets.UTF_8);
         BufferedWriter dis = Files.newBufferedWriter(out.resolve("load-disassembly.tsv"), StandardCharsets.UTF_8)) {
      table.write("event_cell\tcell_value_u32\tcell_block\ttarget\ttarget_block\ttarget_executable\ttarget_function\n");
      xrefs.write("kind\ttarget\tfrom\ttype\towner_entry\towner_name\tinstruction\n");
      dis.write("candidate_target\tinstruction_address\tbytes\tinstruction\tfunction\n");
      for (long[] pair : LOADS) {
        monitor.checkCancelled();
        Address cell = toAddr(pair[0]);
        Address target = toAddr(pair[1]);
        long cellValue = Integer.toUnsignedLong(currentProgram.getMemory().getInt(cell));
        MemoryBlock targetBlock = currentProgram.getMemory().getBlock(target);
        boolean executable = targetBlock != null && targetBlock.isExecute();
        if (executable && currentProgram.getListing().getInstructionAt(target) == null) {
          disassemble(target);
        }
        table.write(hx(cell)+"\t"+String.format("0x%08X",cellValue)+"\t"+blockName(cell)+"\t"+
          hx(target)+"\t"+blockName(target)+"\t"+executable+"\t"+functionName(target)+"\n");
        refs(xrefs, cell, "EVENT_CELL");
        refs(xrefs, target, "LOAD_TARGET");
        Instruction ins = currentProgram.getListing().getInstructionAt(target);
        int count = 0;
        while (ins != null && count < 24) {
          Function f = currentProgram.getFunctionManager().getFunctionContaining(ins.getAddress());
          dis.write(hx(target)+"\t"+hx(ins.getAddress())+"\t"+ins.getBytes().length+"\t"+
            clean(ins.toString())+"\t"+(f==null?"":clean(f.getName()))+"\n");
          count++;
          if (ins.getFlowType().isTerminal()) break;
          ins = currentProgram.getListing().getInstructionAfter(ins.getAddress());
          if (ins != null && !ins.getAddress().getAddressSpace().equals(target.getAddressSpace())) break;
        }
      }
    }
    Files.writeString(out.resolve("AC-R53-readback-complete.txt"),
      "Ghidra readback of two candidate Form.Load cells and native targets. Target disassembly is attempted only in executable memory. Confirm by xrefs and instruction bytes; static analysis only.\n",
      StandardCharsets.UTF_8);
  }
}
