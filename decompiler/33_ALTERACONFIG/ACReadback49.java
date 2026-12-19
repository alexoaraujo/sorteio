// @category Sorteio
// AC-R49/R50 static event-sink record and registration-root scanner.
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;
import java.util.*;

public class ACReadback49 extends GhidraScript {
  private static final String[] TARGETS = {
    "00401D50","00401D56","00401D5C",
    "00403C6C","00403C79","00403C8E","00403C38",
    "00402D24","00402D3E","00402D65",
    "0040AB30","0040AE30","0040B130","004071F0",
    "0040C730","0040D200","0040D530",
    "00402D80","00402E00","004031F8","004035AC","0040379C",
    "0040E008","0040E038"
  };
  private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
  private String hx(Address a){return a==null?"":a.toString();}
  private void dump(DecompInterface d, Function f, Path out)throws Exception{
    String n=f.getEntryPoint().toString().replace(':','_');
    DecompileResults r=d.decompileFunction(f,90,monitor);
    if(r.decompileCompleted()&&r.getDecompiledFunction()!=null)
      Files.writeString(out.resolve("function-"+n+".c"),r.getDecompiledFunction().getC(),StandardCharsets.UTF_8);
  }
  public void run()throws Exception{
    String[] args=getScriptArgs(); if(args.length!=1)throw new IllegalArgumentException("usage: ACReadback49 OUTPUT_DIR");
    Path out=Paths.get(args[0]); Files.createDirectories(out);
    DecompInterface dec=new DecompInterface(); if(!dec.openProgram(currentProgram))throw new IOException("decompiler open failed");
    Map<Long,String> labels=new LinkedHashMap<>();
    for(String s:TARGETS)labels.put(Long.parseUnsignedLong(s,16),s);
    Set<String> dumped=new HashSet<>();
    try(BufferedWriter refs=Files.newBufferedWriter(out.resolve("target-references.tsv"),StandardCharsets.UTF_8);
        BufferedWriter hits=Files.newBufferedWriter(out.resolve("pointer-hits.tsv"),StandardCharsets.UTF_8);
        BufferedWriter code=Files.newBufferedWriter(out.resolve("descriptor-disassembly.tsv"),StandardCharsets.UTF_8)){
      refs.write("target\tfrom\ttype\towner\towner_name\tinstruction\n");
      for(Map.Entry<Long,String> e:labels.entrySet()){
        Address target=toAddr(e.getKey()); ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(target);
        while(ri.hasNext()){
          Reference r=ri.next(); Function f=currentProgram.getFunctionManager().getFunctionContaining(r.getFromAddress());
          Instruction ins=currentProgram.getListing().getInstructionAt(r.getFromAddress());
          refs.write(e.getValue()+"\t"+hx(r.getFromAddress())+"\t"+r.getReferenceType()+"\t"+
            (f==null?"":hx(f.getEntryPoint()))+"\t"+(f==null?"":clean(f.getName()))+"\t"+
            (ins==null?"":clean(ins.toString()))+"\n");
          if(f!=null&&dumped.add(f.getEntryPoint().toString()))dump(dec,f,out);
        }
      }
      hits.write("target_value\tpointer_cell\tblock\tcell_xrefs\n");
      Memory mem=currentProgram.getMemory();
      for(MemoryBlock b:mem.getBlocks()){
        if(!b.isInitialized()||!b.isLoaded())continue;
        Address a=b.getStart(), end=b.getEnd();
        while(a.compareTo(end.subtract(3))<=0){
          monitor.checkCancelled();
          try{
            long v=Integer.toUnsignedLong(mem.getInt(a));
            String label=labels.get(v);
            if(label!=null){
              StringBuilder x=new StringBuilder(); ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(a);
              while(ri.hasNext()){Reference r=ri.next();if(x.length()>0)x.append(';');x.append(hx(r.getFromAddress())).append(':').append(r.getReferenceType());}
              hits.write(label+"\t"+hx(a)+"\t"+clean(b.getName())+"\t"+x+"\n");
            }
          }catch(Exception ignored){}
          a=a.add(1);
        }
      }
      code.write("address\tbytes\tinstruction\tfunction\n");
      for(String s:new String[]{"00402D80","00402E00","004031F8","004035AC","0040379C","004035B8","004037A8","00403200","00403884"}){
        Address start=toAddr(Long.parseUnsignedLong(s,16));
        for(int i=0;i<24;i++){
          Instruction ins=currentProgram.getListing().getInstructionAt(start);
          if(ins==null){start=start.add(1);continue;}
          Function f=currentProgram.getFunctionManager().getFunctionContaining(start);
          code.write(s+"\t"+clean(ins.getAddress().toString())+"\t"+clean(ins.toString())+"\t"+
            (f==null?"":hx(f.getEntryPoint()))+"\n");
          start=ins.getMaxAddress().add(1);
        }
      }
    }finally{dec.dispose();}
    Files.writeString(out.resolve("AC-R49-readback-complete.txt"),
      "Completed static pointer-value scan and direct xref/disassembly export. Pointer hits are candidates; validate ownership and runtime registration before assigning event-source identity. No PE execution.\n",StandardCharsets.UTF_8);
  }
}

// Trigger focused AC-R49 readback after workflow registration.
