// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
public class Frame4D0750Directed extends GhidraScript {
 public void run() throws Exception {
  if (currentProgram.getImageBase().getOffset()!=0x400000L) throw new Exception("bad image base");
  String[] a=getScriptArgs(); if(a.length!=1) throw new Exception("output dir required");
  Path p=Paths.get(a[0]); Files.createDirectories(p);
  Address base=currentProgram.getImageBase();
  long[][] ranges={{0xD17F0,0xD19F5},{0xD1A68,0xD1A83}};
  StringBuilder s=new StringBuilder("range_start\trange_end\tva\tbytes\tcode_unit\tunit_type\n");
  Listing l=currentProgram.getListing(); ReferenceManager rm=currentProgram.getReferenceManager();
  for(long[] r:ranges){Address lo=base.add(r[0]),hi=base.add(r[1]);for(Address x=lo;x.compareTo(hi)<=0;){
   monitor.checkCancelled();int n=(int)Math.min(16,hi.subtract(x)+1);byte[] b=new byte[n];currentProgram.getMemory().getBytes(x,b);
   StringBuilder hx=new StringBuilder();for(byte z:b){if(hx.length()>0)hx.append(' ');hx.append(String.format("%02X",z&255));}
   CodeUnit cu=l.getCodeUnitAt(x);s.append(String.format("%08X\t%08X\t%s\t%s\t%s\t%s\n",r[0],r[1],x,hx.toString(),cu==null?"":cu.toString().replace('\t',' '),cu==null?"UNDEFINED":cu.getClass().getSimpleName()));x=x.add(n);
  }}
  Files.writeString(p.resolve("directed-bytes.tsv"),s.toString(),StandardCharsets.UTF_8);
  StringBuilder q=new StringBuilder("target_va\tfrom_va\ttype\tfrom_instruction\n");
  for(long[] r:ranges)for(Address t=base.add(r[0]);t.compareTo(base.add(r[1]))<=0;t=t.add(1)){ReferenceIterator it=rm.getReferencesTo(t);while(it.hasNext()){Reference z=it.next();Instruction ins=l.getInstructionAt(z.getFromAddress());q.append(t+"\t"+z.getFromAddress()+"\t"+z.getReferenceType()+"\t"+(ins==null?"":ins.toString().replace('\t',' '))+"\n");}}
  Files.writeString(p.resolve("directed-xrefs.tsv"),q.toString(),StandardCharsets.UTF_8);
 }
}