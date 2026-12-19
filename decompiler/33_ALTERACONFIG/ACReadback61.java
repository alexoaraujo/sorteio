// @category Sorteio
// AC-R61: verify descriptor records and trace the local action-state copy.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

public class ACReadback61 extends GhidraScript {
  private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
  private String hx(Address a){return a==null?"":a.toString();}
  private String owner(Address a){Function f=currentProgram.getFunctionManager().getFunctionContaining(a);return f==null?"":f.getEntryPoint()+":"+clean(f.getName());}
  public void run() throws Exception {
    String[] args=getScriptArgs(); if(args.length!=1)throw new IllegalArgumentException("usage: ACReadback61 OUTPUT_DIR");
    Path out=Paths.get(args[0]);Files.createDirectories(out);
    try(BufferedWriter w=Files.newBufferedWriter(out.resolve("b5d0-full-function.tsv"),StandardCharsets.UTF_8);
        BufferedWriter x=Files.newBufferedWriter(out.resolve("action-state-xrefs.tsv"),StandardCharsets.UTF_8);
        BufferedWriter d=Files.newBufferedWriter(out.resolve("descriptor-string-xrefs.tsv"),StandardCharsets.UTF_8)){
      w.write("address\tfunction\tinstruction\n");
      Function f=currentProgram.getFunctionManager().getFunctionAt(toAddr(0x0040B5D0L));
      if(f==null)throw new IllegalStateException("FUN_0040B5D0 missing");
      InstructionIterator it=currentProgram.getListing().getInstructions(f.getBody(),true);
      while(it.hasNext()){Instruction ins=it.next();String s=clean(ins.toString());
        w.write(hx(ins.getAddress())+"\t"+owner(ins.getAddress())+"\t"+s+"\n");
      }
      x.write("target\tfrom\towner\tinstruction\n");
      Address state=toAddr(0x0040E024L);
      ReferenceIterator ri=currentProgram.getReferenceManager().getReferencesTo(state);
      while(ri.hasNext()){Reference r=ri.next();Instruction ins=currentProgram.getListing().getInstructionAt(r.getFromAddress());
        x.write(hx(state)+"\t"+hx(r.getFromAddress())+"\t"+owner(r.getFromAddress())+"\t"+(ins==null?"":clean(ins.toString()))+"\n");
      }
      d.write("string_address\ttext\txref_from\towner\tinstruction\n");
      long[] names={0x00404E58L,0x00404E68L,0x00404EACL,0x00404EF0L,0x00404F38L,0x00404F84L,
        0x004050A8L,0x004050F0L,0x00405138L,0x00405180L,0x004051D0L};
      for(long n:names){Address a=toAddr(n);ReferenceIterator refs=currentProgram.getReferenceManager().getReferencesTo(a);
        while(refs.hasNext()){Reference r=refs.next();Instruction ins=currentProgram.getListing().getInstructionAt(r.getFromAddress());
          d.write(hx(a)+"\t"+clean(currentProgram.getListing().getDataAt(a)==null?"":String.valueOf(currentProgram.getListing().getDataAt(a).getValue()))+"\t"+hx(r.getFromAddress())+"\t"+owner(r.getFromAddress())+"\t"+(ins==null?"":clean(ins.toString()))+"\n");
        }
      }
    }
    Files.writeString(out.resolve("AC-R61-readback-complete.txt"),
      "Static full function listing, action-state xrefs, and descriptor-name xrefs. No execution, COM activation, or PE modification.\n",StandardCharsets.UTF_8);
  }
}
