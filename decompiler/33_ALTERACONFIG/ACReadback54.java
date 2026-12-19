// @category Sorteio
// AC-R54: focused static readback for rtcArray/Variant dataflow.
// Does not execute the target or modify program bytes.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

public class ACReadback54 extends GhidraScript {
  private static final long[] TARGETS = {
    0x0040E038L, 0x004010F0L, 0x0040B130L, 0x0040B5D0L, 0x0040E054L
  };
  private String hx(Address a) { return a == null ? "" : a.toString(); }
  private String clean(String s) {
    return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
  }
  private String fn(Address a) {
    Function f = currentProgram.getFunctionManager().getFunctionContaining(a);
    return f == null ? "" : hx(f.getEntryPoint()) + ":" + clean(f.getName());
  }
  private String bytes(Instruction i) throws Exception {
    if (i == null) return "";
    StringBuilder b = new StringBuilder();
    for (byte v : i.getBytes()) b.append(String.format("%02X", v & 0xff));
    return b.toString();
  }
  public void run() throws Exception {
    String[] args = getScriptArgs();
    if (args.length != 1) throw new IllegalArgumentException("usage: ACReadback54 OUTPUT_DIR");
    Path out = Paths.get(args[0]);
    Files.createDirectories(out);
    try (BufferedWriter refs = Files.newBufferedWriter(out.resolve("variant-xrefs.tsv"), StandardCharsets.UTF_8);
         BufferedWriter dis = Files.newBufferedWriter(out.resolve("variant-context-disassembly.tsv"), StandardCharsets.UTF_8);
         BufferedWriter raw = Files.newBufferedWriter(out.resolve("variant-raw-data.tsv"), StandardCharsets.UTF_8)) {
      refs.write("target\tfrom\ttype\towner_entry\towner_name\tinstruction\n");
      dis.write("target\tref_from\tinstruction_address\tbytes\tinstruction\tfunction\n");
      raw.write("address\tbytes_16\tblock\texecutable\n");
      for (long value : TARGETS) {
        monitor.checkCancelled();
        Address target = toAddr(value);
        MemoryBlock block = currentProgram.getMemory().getBlock(target);
        byte[] data = new byte[16];
        int got = 0;
        try { got = currentProgram.getMemory().getBytes(target, data); } catch (Exception ignored) {}
        StringBuilder hex = new StringBuilder();
        for (int i=0;i<got;i++) hex.append(String.format("%02X", data[i] & 0xff));
        raw.write(hx(target)+"\t"+hex+"\t"+(block==null?"":clean(block.getName()))+"\t"+
          (block!=null && block.isExecute())+"\n");
        ReferenceIterator it = currentProgram.getReferenceManager().getReferencesTo(target);
        while (it.hasNext()) {
          Reference r = it.next();
          Address from = r.getFromAddress();
          Instruction at = currentProgram.getListing().getInstructionAt(from);
          refs.write(hx(target)+"\t"+hx(from)+"\t"+r.getReferenceType()+"\t"+fn(from)+"\t"+
            (at==null?"":clean(at.toString()))+"\n");
          Instruction first = at;
          for (int n=0;n<8 && first!=null;n++) first=currentProgram.getListing().getInstructionBefore(first.getAddress());
          Instruction cur = first;
          int count=0;
          while(cur!=null && count<28) {
            dis.write(hx(target)+"\t"+hx(from)+"\t"+hx(cur.getAddress())+"\t"+bytes(cur)+"\t"+
              clean(cur.toString())+"\t"+fn(cur.getAddress())+"\n");
            if (cur.getAddress().compareTo(from)>0 && count>8 && cur.getFlowType().isTerminal()) break;
            cur=currentProgram.getListing().getInstructionAfter(cur.getAddress());
            count++;
          }
        }
      }
    }
    Files.writeString(out.resolve("AC-R54-readback-complete.txt"),
      "Static Ghidra readback of Variant global, rtcArray import thunk, function entries and xref instruction contexts. No dynamic execution or byte modification.\n",
      StandardCharsets.UTF_8);
  }
}
