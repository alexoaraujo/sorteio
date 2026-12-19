// @category Sorteio
// AC-R56: static readback of error-report string descriptors and frmVBGuard ObjectInfo.
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.mem.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.io.*;

public class ACReadback56 extends GhidraScript {
  private static final long[] TARGETS = {
    0x00403E24L,0x004040A8L,0x004044CCL,0x00404568L,0x004046B8L,
    0x004046C0L,0x004046E4L,0x00404704L,0x00404D50L,0x004026E0L,0x0040E054L
  };
  private String hx(Address a){return a==null?"":a.toString();}
  private String clean(String s){return s==null?"":s.replace('\t',' ').replace('\n',' ').replace('\r',' ');}
  private String fn(Address a){
    Function f=currentProgram.getFunctionManager().getFunctionContaining(a);
    return f==null?"":hx(f.getEntryPoint())+":"+clean(f.getName());
  }
  public void run() throws Exception {
    String[] args=getScriptArgs();
    if(args.length!=1) throw new IllegalArgumentException("usage: ACReadback56 OUTPUT_DIR");
    Path out=Paths.get(args[0]); Files.createDirectories(out);
    try(BufferedWriter data=Files.newBufferedWriter(out.resolve("error-report-data.tsv"),StandardCharsets.UTF_8);
        BufferedWriter refs=Files.newBufferedWriter(out.resolve("error-report-xrefs.tsv"),StandardCharsets.UTF_8)){
      data.write("address\tblock\texecutable\tdata_type\tdata_repr\traw_96_bytes\n");
      refs.write("target\tfrom\ttype\towner\tinstruction\n");
      for(long v:TARGETS){
        monitor.checkCancelled();
        Address a=toAddr(v); MemoryBlock b=currentProgram.getMemory().getBlock(a);
        byte[] raw=new byte[96]; int got=0;
        try{got=currentProgram.getMemory().getBytes(a,raw);}catch(Exception ignored){}
        StringBuilder hex=new StringBuilder();
        for(int i=0;i<got;i++)hex.append(String.format("%02X",raw[i]&0xff));
        Data d=currentProgram.getListing().getDataAt(a);
        String type=d==null?"":clean(d.getDataType().getName());
        String repr=d==null?"":clean(d.getDefaultValueRepresentation());
        data.write(hx(a)+"\t"+(b==null?"":clean(b.getName()))+"\t"+(b!=null&&b.isExecute())+"\t"+type+"\t"+repr+"\t"+hex+"\n");
        ReferenceIterator it=currentProgram.getReferenceManager().getReferencesTo(a);
        while(it.hasNext()){
          Reference r=it.next(); Address from=r.getFromAddress();
          Instruction ins=currentProgram.getListing().getInstructionAt(from);
          refs.write(hx(a)+"\t"+hx(from)+"\t"+r.getReferenceType()+"\t"+fn(from)+"\t"+
            (ins==null?"":clean(ins.toString()))+"\n");
        }
      }
    }
    Files.writeString(out.resolve("AC-R56-readback-complete.txt"),
      "Static data/xref readback for error-report string constants and the frmVBGuard ObjectInfo candidate. No dynamic execution or byte modification.\n",
      StandardCharsets.UTF_8);
  }
}
