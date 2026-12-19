// @category Sorteio
// AC-R64: map raw descriptor DWORDs and their observed consumers/callers.
// Static-only: no API resolution, COM activation, or target execution.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

public class ACReadback64 extends GhidraScript {
  private String clean(String s) {
    return s == null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
  }
  private String hx(Address a) { return a == null ? "" : a.toString(); }
  private String owner(Address a) {
    Function f = currentProgram.getFunctionManager().getFunctionContaining(a);
    return f == null ? "" : f.getEntryPoint() + ":" + clean(f.getName());
  }
  private String insn(Address a) {
    Instruction i = currentProgram.getListing().getInstructionAt(a);
    return i == null ? "" : clean(i.toString());
  }
  private void refs(BufferedWriter w, Address target) throws Exception {
    ReferenceIterator it = currentProgram.getReferenceManager().getReferencesTo(target);
    while (it.hasNext()) {
      Reference r = it.next();
      w.write(hx(target)+"\t"+hx(r.getFromAddress())+"\t"+owner(r.getFromAddress())+"\t"+clean(r.getReferenceType().toString())+"\t"+insn(r.getFromAddress())+"\n");
    }
  }
  public void run() throws Exception {
    String[] args = getScriptArgs();
    if (args.length != 1) throw new IllegalArgumentException("usage: ACReadback64 OUTPUT_DIR");
    Path out = Paths.get(args[0]); Files.createDirectories(out);
    try (BufferedWriter dw = Files.newBufferedWriter(out.resolve("descriptor-dword-consumers.tsv"), StandardCharsets.UTF_8);
         BufferedWriter rw = Files.newBufferedWriter(out.resolve("resolver-entry-xrefs.tsv"), StandardCharsets.UTF_8);
         BufferedWriter cw = Files.newBufferedWriter(out.resolve("resolver-callers.tsv"), StandardCharsets.UTF_8)) {
      dw.write("descriptor_base\tfield_address\tdword_le\tprintable_ascii\txref_from\towner\tref_type\tinstruction\n");
      long[][] ranges = {{0x00404E20L,0x180L},{0x00405070L,0x220L}};
      for (long[] range : ranges) {
        Address base = toAddr(range[0]);
        for (long off=0; off+4<=range[1]; off+=4) {
          Address field = base.add(off);
          int value = currentProgram.getMemory().getInt(field);
          StringBuilder ascii = new StringBuilder();
          for (int j=0;j<4;j++) {
            int b=(value >>> (j*8)) & 0xff;
            ascii.append((b>=32 && b<=126)?(char)b:'.');
          }
          ReferenceIterator refs = currentProgram.getReferenceManager().getReferencesTo(field);
          boolean found=false;
          while(refs.hasNext()) {
            found=true; Reference r=refs.next();
            dw.write(hx(base)+"\t"+hx(field)+"\t0x"+String.format("%08X",value)+"\t"+ascii+"\t"+hx(r.getFromAddress())+"\t"+owner(r.getFromAddress())+"\t"+clean(r.getReferenceType().toString())+"\t"+insn(r.getFromAddress())+"\n");
          }
          if(!found) dw.write(hx(base)+"\t"+hx(field)+"\t0x"+String.format("%08X",value)+"\t"+ascii+"\t\t\t\t\n");
        }
      }
      rw.write("target\tfrom\towner\tref_type\tinstruction\n");
      long[] targets={0x00404E20L,0x00405070L,0x00401B40L,0x004010D8L,0x0040E438L,0x0040E3D8L};
      for(long t:targets) refs(rw,toAddr(t));
      cw.write("wrapper_entry\tcallsite\tcaller\tref_type\tinstruction\n");
      long[] wrappers={0x00404E38L,0x00405088L};
      for(long t:wrappers) {
        Address a=toAddr(t);
        ReferenceIterator it=currentProgram.getReferenceManager().getReferencesTo(a);
        while(it.hasNext()) {
          Reference r=it.next();
          cw.write(hx(a)+"\t"+hx(r.getFromAddress())+"\t"+owner(r.getFromAddress())+"\t"+clean(r.getReferenceType().toString())+"\t"+insn(r.getFromAddress())+"\n");
        }
      }
    }
    Files.writeString(out.resolve("AC-R64-readback-complete.txt"),
      "Raw DWORD map for descriptor windows 00404E20/0x180 and 00405070/0x220; exact xrefs to descriptor roots, DllFunctionCall thunk/IAT, resolver caches, and wrapper entries. A missing xref is not proof of non-use. No descriptor layout, prototype, runtime resolution, or MAPI operation is inferred.\n",
      StandardCharsets.UTF_8);
  }
}
