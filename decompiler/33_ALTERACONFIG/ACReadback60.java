// @category Sorteio
// AC-R60: full MAPI descriptor windows and action-state value-flow xrefs.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;
import java.util.*;

public class ACReadback60 extends GhidraScript {
  private String hx(Address a){return a==null?"":a.toString();}
  private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
  private String fn(Address a){
    Function f=currentProgram.getFunctionManager().getFunctionContaining(a);
    return f==null?"":hx(f.getEntryPoint())+":"+clean(f.getName());
  }
  private void dumpRange(BufferedWriter w,long start,int length) throws Exception {
    Address base=toAddr(start); byte[] b=new byte[length]; int got=currentProgram.getMemory().getBytes(base,b);
    w.write("range_start="+hx(base)+"\trequested="+length+"\tread="+got+"\n");
    for(int off=0;off<got;off+=16){
      int n=Math.min(16,got-off); StringBuilder hex=new StringBuilder(), ascii=new StringBuilder();
      for(int i=0;i<n;i++){int v=b[off+i]&255;hex.append(String.format("%02X",v));if(i%2==1)hex.append(' ');ascii.append(v>=32&&v<=126?(char)v:'.');}
      w.write(hx(base.add(off))+"\t"+hex+"\t"+ascii+"\n");
    }
  }
  private String ctx(Instruction ins) {
    if(ins==null)return "";
    ArrayList<Instruction> before=new ArrayList<>(); Address cur=ins.getAddress();
    for(int i=0;i<8;i++){Instruction p=currentProgram.getListing().getInstructionBefore(cur);if(p==null)break;before.add(p);cur=p.getAddress();}
    Collections.reverse(before);StringBuilder b=new StringBuilder();
    for(Instruction x:before)b.append(clean(x.toString())).append(" | ");
    b.append(">> ").append(clean(ins.toString())).append(" <<");cur=ins.getAddress();
    for(int i=0;i<12;i++){Instruction n=currentProgram.getListing().getInstructionAfter(cur);if(n==null)break;b.append(" | ").append(clean(n.toString()));cur=n.getAddress();}
    return b.toString();
  }
  public void run() throws Exception {
    String[] args=getScriptArgs(); if(args.length!=1)throw new IllegalArgumentException("usage: ACReadback60 OUTPUT_DIR");
    Path out=Paths.get(args[0]);Files.createDirectories(out);
    try(BufferedWriter ranges=Files.newBufferedWriter(out.resolve("descriptor-full-ranges.tsv"),StandardCharsets.UTF_8);
        BufferedWriter refs=Files.newBufferedWriter(out.resolve("action-state-flow-xrefs.tsv"),StandardCharsets.UTF_8);
        BufferedWriter dis=Files.newBufferedWriter(out.resolve("action-state-flow-disassembly.tsv"),StandardCharsets.UTF_8)){
      ranges.write("address\thex\tascii\n");
      dumpRange(ranges,0x00404E20L,0x180);
      dumpRange(ranges,0x00405070L,0x220);
      refs.write("target\tfrom\ttype\towner\tinstruction\n");
      dis.write("target\tfrom\towner\tcontext\n");
      long[] targets={0x0040E024L,0x0040B5D0L,0x0040D200L,0x0040B5D0L+0x490L};
      for(long t:targets){
        Address a=toAddr(t);ReferenceIterator it=currentProgram.getReferenceManager().getReferencesTo(a);
        while(it.hasNext()){
          Reference r=it.next();Address from=r.getFromAddress();Instruction ins=currentProgram.getListing().getInstructionAt(from);
          refs.write(hx(a)+"\t"+hx(from)+"\t"+r.getReferenceType()+"\t"+fn(from)+"\t"+(ins==null?"":clean(ins.toString()))+"\n");
          if(ins!=null)dis.write(hx(a)+"\t"+hx(from)+"\t"+fn(from)+"\t"+ctx(ins)+"\n");
        }
      }
      Function f=currentProgram.getFunctionManager().getFunctionAt(toAddr(0x0040B5D0L));
      if(f!=null){
        Listing listing=currentProgram.getListing();
        InstructionIterator it=listing.getInstructions(f.getBody(),true);
        while(it.hasNext()){Instruction ins=it.next();if(ins.getAddress().getOffset()>=0x0040B5D0L && ins.getAddress().getOffset()<=0x0040C072L)
          dis.write("B5D0_BODY\t"+hx(ins.getAddress())+"\t"+fn(ins.getAddress())+"\t"+clean(ins.toString())+"\n");}
      }
    }
    Files.writeString(out.resolve("AC-R60-readback-complete.txt"),
      "Static full descriptor byte windows and action-state xrefs/disassembly. No execution, COM activation, or PE modification.\n",StandardCharsets.UTF_8);
  }
}
