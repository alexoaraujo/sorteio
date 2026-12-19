// @category Sorteio
// AC-R65: instruction-level static trace of VB6 DllFunctionCall wrappers and caches.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;
import java.util.*;

public class ACReadback65 extends GhidraScript {
  private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
  private String hx(Address a){return a==null?"":a.toString();}
  private String owner(Address a){
    Function f=currentProgram.getFunctionManager().getFunctionContaining(a);
    return f==null?"":hx(f.getEntryPoint())+":"+clean(f.getName());
  }
  private void dumpFunction(long entry, String role, BufferedWriter ins, BufferedWriter refs) throws Exception {
    Function f=currentProgram.getFunctionManager().getFunctionAt(toAddr(entry));
    if(f==null){ins.write(role+"\t"+toAddr(entry)+"\tFUNCTION_NOT_DEFINED\n");return;}
    InstructionIterator it=currentProgram.getListing().getInstructions(f.getBody(),true);
    while(it.hasNext()){
      monitor.checkCancelled();
      Instruction x=it.next();
      ins.write(role+"\t"+hx(f.getEntryPoint())+"\t"+clean(f.getName())+"\t"+hx(x.getAddress())+"\t"+clean(x.toString())+"\t"+x.getLength()+"\n");
      Reference[] rr=currentProgram.getReferenceManager().getReferencesFrom(x.getAddress());
      for(Reference r:rr){
        refs.write(role+"\t"+hx(f.getEntryPoint())+"\t"+hx(x.getAddress())+"\t"+hx(r.getToAddress())+"\t"+clean(r.getReferenceType().toString())+"\t"+clean(x.toString())+"\n");
      }
    }
  }
  private void dumpTargetXrefs(long target, String label, BufferedWriter w) throws Exception {
    Address a=toAddr(target);
    ReferenceIterator it=currentProgram.getReferenceManager().getReferencesTo(a);
    while(it.hasNext()){
      Reference r=it.next();
      w.write(label+"\t"+hx(a)+"\t"+hx(r.getFromAddress())+"\t"+owner(r.getFromAddress())+"\t"+clean(r.getReferenceType().toString())+"\n");
    }
  }
  public void run() throws Exception {
    String[] args=getScriptArgs();
    if(args.length!=1)throw new IllegalArgumentException("usage: ACReadback65 OUTPUT_DIR");
    Path out=Paths.get(args[0]);Files.createDirectories(out);
    try(BufferedWriter ins=Files.newBufferedWriter(out.resolve("resolver-functions-disassembly.tsv"),StandardCharsets.UTF_8);
        BufferedWriter refs=Files.newBufferedWriter(out.resolve("resolver-functions-refs.tsv"),StandardCharsets.UTF_8);
        BufferedWriter xrefs=Files.newBufferedWriter(out.resolve("resolver-cache-and-import-xrefs.tsv"),StandardCharsets.UTF_8)){
      ins.write("role\tfunction_entry\tfunction_name\tinstruction_address\tinstruction\tlength\n");
      refs.write("role\tfunction_entry\tinstruction_address\ttarget\tref_type\tinstruction\n");
      xrefs.write("target_label\ttarget\tfrom\towner\tref_type\n");
      // Wrapper entries and the two established callers. Full body disassembly is exported.
      dumpFunction(0x00404E38L,"MAPI_DESCRIPTOR_WRAPPER_1",ins,refs);
      dumpFunction(0x00405088L,"MAPI_DESCRIPTOR_WRAPPER_2",ins,refs);
      dumpFunction(0x0040D5C0L,"FORM_LOAD_CALLER",ins,refs);
      dumpFunction(0x0040C730L,"CMD_EMAIL_CALLER",ins,refs);
      dumpTargetXrefs(0x00401B40L,"DLLFUNCTIONCALL_THUNK",xrefs);
      dumpTargetXrefs(0x004010D8L,"DLLFUNCTIONCALL_IAT",xrefs);
      dumpTargetXrefs(0x0040E3D8L,"WRAPPER_1_CACHE",xrefs);
      dumpTargetXrefs(0x0040E438L,"WRAPPER_2_CACHE",xrefs);
      dumpTargetXrefs(0x00404E20L,"WRAPPER_1_DESCRIPTOR",xrefs);
      dumpTargetXrefs(0x00405070L,"WRAPPER_2_DESCRIPTOR",xrefs);
    }
    Files.writeString(out.resolve("AC-R65-readback-complete.txt"),
      "Instruction-level disassembly and outgoing references for the two resolver wrappers and established caller routines; exact references to import thunk/IAT, cache globals and descriptor roots. Static evidence only. No pointer provenance beyond explicit instructions, no API resolution, no COM activation, and no MAPI operation is inferred.\n",
      StandardCharsets.UTF_8);
  }
}
