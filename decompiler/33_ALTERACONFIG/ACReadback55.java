// @category Sorteio
// AC-R55: callers and object-state context for FUN_0040B5D0 / DAT_0040E054.
// Static-only; no target execution or memory modification.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

public class ACReadback55 extends GhidraScript {
  private static final long[] TARGETS = {0x0040B5D0L, 0x0040E054L, 0x0040E038L};
  private String hx(Address a) { return a == null ? "" : a.toString(); }
  private String clean(String s) { return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' '); }
  private Function owner(Address a) { return currentProgram.getFunctionManager().getFunctionContaining(a); }
  private String fn(Address a) {
    Function f = owner(a);
    return f == null ? "" : hx(f.getEntryPoint()) + ":" + clean(f.getName());
  }
  private String bytes(Instruction i) throws Exception {
    byte[] b = i.getBytes();
    StringBuilder s = new StringBuilder();
    for (byte v : b) s.append(String.format("%02X", v & 0xff));
    return s.toString();
  }
  private void emitContext(BufferedWriter out, Address target, Address from, Instruction at) throws Exception {
    if (at == null) return;
    Function f = owner(from);
    Address entry = f == null ? null : f.getEntryPoint();
    Instruction first = at;
    for (int n=0;n<36;n++) {
      Instruction prev = currentProgram.getListing().getInstructionBefore(first.getAddress());
      if (prev == null) break;
      Function pf = owner(prev.getAddress());
      if (entry != null && (pf == null || !entry.equals(pf.getEntryPoint()))) break;
      first = prev;
    }
    Instruction cur = first;
    int count=0;
    while (cur != null && count < 90) {
      Function cf = owner(cur.getAddress());
      if (entry != null && (cf == null || !entry.equals(cf.getEntryPoint()))) break;
      out.write(hx(target)+"\t"+hx(from)+"\t"+hx(cur.getAddress())+"\t"+bytes(cur)+"\t"+
        clean(cur.toString())+"\t"+fn(cur.getAddress())+"\n");
      if (cur.getAddress().compareTo(from)>0 && count>36 && cur.getFlowType().isTerminal()) break;
      cur = currentProgram.getListing().getInstructionAfter(cur.getAddress());
      count++;
    }
  }
  public void run() throws Exception {
    String[] args=getScriptArgs();
    if(args.length!=1) throw new IllegalArgumentException("usage: ACReadback55 OUTPUT_DIR");
    Path out=Paths.get(args[0]); Files.createDirectories(out);
    try(BufferedWriter refs=Files.newBufferedWriter(out.resolve("b5d0-object-xrefs.tsv"),StandardCharsets.UTF_8);
        BufferedWriter ctx=Files.newBufferedWriter(out.resolve("b5d0-object-context.tsv"),StandardCharsets.UTF_8)) {
      refs.write("target\tfrom\ttype\towner_entry\towner_name\tinstruction\n");
      ctx.write("target\tref_from\tinstruction_address\tbytes\tinstruction\tfunction\n");
      for(long v:TARGETS) {
        monitor.checkCancelled();
        Address target=toAddr(v);
        ReferenceIterator it=currentProgram.getReferenceManager().getReferencesTo(target);
        while(it.hasNext()) {
          Reference r=it.next(); Address from=r.getFromAddress();
          Instruction at=currentProgram.getListing().getInstructionAt(from);
          Function f=owner(from);
          refs.write(hx(target)+"\t"+hx(from)+"\t"+r.getReferenceType()+"\t"+
            (f==null?"":hx(f.getEntryPoint()))+"\t"+(f==null?"":clean(f.getName()))+"\t"+
            (at==null?"":clean(at.toString()))+"\n");
          emitContext(ctx,target,from,at);
        }
      }
    }
    Files.writeString(out.resolve("AC-R55-readback-complete.txt"),
      "Static caller and object-state context for FUN_0040B5D0, DAT_0040E054 and DAT_0040E038. Context is bounded to the containing Ghidra function. No dynamic execution or byte modification.\n",
      StandardCharsets.UTF_8);
  }
}
