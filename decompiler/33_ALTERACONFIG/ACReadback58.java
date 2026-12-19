// @category Sorteio
// AC-R58: static xref and instruction-context readback for action state and dynamic DLL wrappers.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;
import java.util.*;

public class ACReadback58 extends GhidraScript {
  private static final long[] TARGETS = {
    0x0040E024L, 0x0040E438L, 0x00405070L, 0x0040E3D8L,
    0x00404E20L, 0x00405088L, 0x00404E38L, 0x004046B8L,
    0x0040E3CCL, 0x0040E054L, 0x004026E0L
  };
  private String hx(Address a){return a==null?"":a.toString();}
  private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
  private String fn(Address a){
    Function f=currentProgram.getFunctionManager().getFunctionContaining(a);
    return f==null?"":hx(f.getEntryPoint())+":"+clean(f.getName());
  }
  private String context(Instruction ins) throws Exception {
    if(ins==null) return "";
    ArrayList<Instruction> before=new ArrayList<>();
    Address cur=ins.getAddress();
    for(int i=0;i<5;i++){ Instruction p=currentProgram.getListing().getInstructionBefore(cur); if(p==null)break; before.add(p); cur=p.getAddress(); }
    Collections.reverse(before);
    StringBuilder b=new StringBuilder();
    for(Instruction x:before)b.append(clean(x.toString())).append(" | ");
    b.append(">> ").append(clean(ins.toString())).append(" <<");
    cur=ins.getAddress();
    for(int i=0;i<7;i++){ Instruction n=currentProgram.getListing().getInstructionAfter(cur); if(n==null)break; b.append(" | ").append(clean(n.toString())); cur=n.getAddress(); }
    return b.toString();
  }
  public void run() throws Exception {
    String[] args=getScriptArgs();
    if(args.length!=1) throw new IllegalArgumentException("usage: ACReadback58 OUTPUT_DIR");
    Path out=Paths.get(args[0]); Files.createDirectories(out);
    try(BufferedWriter data=Files.newBufferedWriter(out.resolve("action-dll-data.tsv"),StandardCharsets.UTF_8);
        BufferedWriter refs=Files.newBufferedWriter(out.resolve("action-dll-xrefs.tsv"),StandardCharsets.UTF_8);
        BufferedWriter ctx=Files.newBufferedWriter(out.resolve("action-dll-context.tsv"),StandardCharsets.UTF_8)){
      data.write("address\tblock\texecutable\tdata_type\tdata_repr\traw_128_bytes\n");
      refs.write("target\tfrom\ttype\towner\tinstruction\n");
      ctx.write("target\tfrom\towner\tcontext\n");
      for(long v:TARGETS){
        monitor.checkCancelled();
        Address a=toAddr(v); MemoryBlock block=currentProgram.getMemory().getBlock(a);
        byte[] raw=new byte[128]; int got=0;
        try{got=currentProgram.getMemory().getBytes(a,raw);}catch(Exception ignored){}
        StringBuilder hex=new StringBuilder();
        for(int i=0;i<got;i++)hex.append(String.format("%02X",raw[i]&0xff));
        Data d=currentProgram.getListing().getDataAt(a);
        String type=d==null?"":clean(d.getDataType().getName());
        String repr=d==null?"":clean(d.getDefaultValueRepresentation());
        data.write(hx(a)+"\t"+(block==null?"":clean(block.getName()))+"\t"+(block!=null&&block.isExecute())+"\t"+type+"\t"+repr+"\t"+hex+"\n");
        ReferenceIterator it=currentProgram.getReferenceManager().getReferencesTo(a);
        while(it.hasNext()){
          Reference r=it.next(); Address from=r.getFromAddress();
          Instruction ins=currentProgram.getListing().getInstructionAt(from);
          refs.write(hx(a)+"\t"+hx(from)+"\t"+r.getReferenceType()+"\t"+fn(from)+"\t"+(ins==null?"":clean(ins.toString()))+"\n");
          if(ins!=null) ctx.write(hx(a)+"\t"+hx(from)+"\t"+fn(from)+"\t"+context(ins)+"\n");
        }
      }
    }
    Files.writeString(out.resolve("AC-R58-readback-complete.txt"),
      "Static xref, raw data and instruction-context readback for action-state global and dynamic DLL wrappers. No dynamic execution, COM activation or byte modification.\n",
      StandardCharsets.UTF_8);
  }
}