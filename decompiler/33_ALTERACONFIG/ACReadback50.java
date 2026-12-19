// @category Sorteio
// AC-R50: raw descriptor layout and ownership/xref readback.
// Static only: exports bytes and references; does not execute the target PE.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

public class ACReadback50 extends GhidraScript {
  private static final long[] TARGETS = {0x00402D80L, 0x00402E00L};
  private static final int DUMP_LENGTH = 0x60;

  private String hx(Address a) { return a == null ? "" : a.toString(); }
  private String clean(String s) {
    return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
  }
  private String blockName(Address a) {
    MemoryBlock b = currentProgram.getMemory().getBlock(a);
    return b == null ? "" : b.getName();
  }
  private String refsTo(Address a) throws IOException {
    StringBuilder out = new StringBuilder();
    ReferenceIterator it = currentProgram.getReferenceManager().getReferencesTo(a);
    while (it.hasNext()) {
      Reference r = it.next();
      if (out.length() > 0) out.append(';');
      Function f = currentProgram.getFunctionManager().getFunctionContaining(r.getFromAddress());
      out.append(hx(r.getFromAddress())).append(':').append(r.getReferenceType());
      if (f != null) out.append(':').append(clean(f.getName()));
    }
    return out.toString();
  }
  public void run() throws Exception {
    String[] args = getScriptArgs();
    if (args.length != 1) throw new IllegalArgumentException("usage: ACReadback50 OUTPUT_DIR");
    Path out = Paths.get(args[0]);
    Files.createDirectories(out);
    Memory mem = currentProgram.getMemory();
    try (BufferedWriter raw = Files.newBufferedWriter(out.resolve("descriptor-raw.tsv"), StandardCharsets.UTF_8);
         BufferedWriter cells = Files.newBufferedWriter(out.resolve("descriptor-dwords.tsv"), StandardCharsets.UTF_8);
         BufferedWriter xrefs = Files.newBufferedWriter(out.resolve("descriptor-xrefs.tsv"), StandardCharsets.UTF_8)) {
      raw.write("target\tblock\taddress\tbytes_hex\n");
      cells.write("target\toffset\tcell\tvalue_u32\tvalue_hex\tcell_block\tcell_xrefs\tvalue_xrefs\n");
      xrefs.write("target\tfrom\ttype\towner\towner_name\tinstruction\n");
      for (long value : TARGETS) {
        monitor.checkCancelled();
        Address base = toAddr(value);
        xrefs.write("## " + hx(base) + "\t\t\t\t\t\n");
        ReferenceIterator ri = currentProgram.getReferenceManager().getReferencesTo(base);
        while (ri.hasNext()) {
          Reference r = ri.next();
          Function f = currentProgram.getFunctionManager().getFunctionContaining(r.getFromAddress());
          Instruction ins = currentProgram.getListing().getInstructionAt(r.getFromAddress());
          xrefs.write(hx(base)+"\t"+hx(r.getFromAddress())+"\t"+r.getReferenceType()+"\t"+
            (f==null?"":hx(f.getEntryPoint()))+"\t"+(f==null?"":clean(f.getName()))+"\t"+
            (ins==null?"":clean(ins.toString()))+"\n");
        }
        byte[] bytes = new byte[DUMP_LENGTH];
        int got = mem.getBytes(base, bytes);
        StringBuilder hex = new StringBuilder();
        for (int i=0;i<got;i++) hex.append(String.format("%02X", bytes[i] & 0xff));
        raw.write(hx(base)+"\t"+blockName(base)+"\t"+hx(base)+"\t"+hex+"\n");
        for (int off=0; off+4<=got; off+=4) {
          Address cell=base.add(off);
          long v=Integer.toUnsignedLong(mem.getInt(cell));
          Address valueAddress=toAddr(v);
          cells.write(hx(base)+"\t"+String.format("0x%02X",off)+"\t"+hx(cell)+"\t"+v+"\t"+
            String.format("0x%08X",v)+"\t"+blockName(cell)+"\t"+refsTo(cell)+"\t"+
            refsTo(valueAddress)+"\n");
        }
      }
    }
    Files.writeString(out.resolve("AC-R50-readback-complete.txt"),
      "Raw descriptor bytes and DWORD-aligned fields exported with cell/value xrefs. Values are candidates only; semantic ownership requires registration-path validation. Static analysis only; no PE execution.\n",
      StandardCharsets.UTF_8);
  }
}
