// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
public class Frame4D0750DecodeBranches extends GhidraScript {
 public void run() throws Exception {
  String[] a=getScriptArgs();if(a.length!=1)throw new Exception("output dir required");
  Address base=currentProgram.getImageBase();long[][] ranges={{0xD192F,0xD1938},{0xD1939,0xD19D5},{0xD19D6,0xD19E6},{0xD19E7,0xD19F5}};
  Path p=Paths.get(a[0]);Files.createDirectories(p);StringBuilder s=new StringBuilder("range_start\trange_end\tva\tbytes\tinstruction\n");Listing l=currentProgram.getListing();
  for(long[] r:ranges){Address lo=base.add(r[0]),hi=base.add(r[1]);DisassembleCommand dc=new DisassembleCommand(lo,new AddressSet(lo,hi),false);boolean ok=dc.applyTo(currentProgram,monitor);s.append(String.format("# range %08X-%08X ok=%s status=%s\n",r[0]+0x400000,r[1]+0x400000,ok,dc.getStatusMsg()));InstructionIterator it=l.getInstructions(new AddressSet(lo,hi),true);while(it.hasNext()){Instruction z=it.next();StringBuilder h=new StringBuilder();for(byte b:z.getBytes()){if(h.length()>0)h.append(' ');h.append(String.format("%02X",b&255));}s.append(z.getAddress()+"\t"+h+"\t"+z+"\n");}}
  Files.writeString(p.resolve("branch-disassembly.tsv"),s.toString(),StandardCharsets.UTF_8);
  StringBuilder q=new StringBuilder("target_va\tfrom_va\ttype\tfrom_instruction\n");ReferenceManager rm=currentProgram.getReferenceManager();
  for(long[] r:ranges){Address lo=base.add(r[0]),hi=base.add(r[1]);for(Address t=lo;t.compareTo(hi)<=0;t=t.add(1)){ReferenceIterator ri=rm.getReferencesTo(t);while(ri.hasNext()){Reference z=ri.next();Instruction src=l.getInstructionAt(z.getFromAddress());q.append(t+"\t"+z.getFromAddress()+"\t"+z.getReferenceType()+"\t"+(src==null?"":src)+"\n");}}}
  Files.writeString(p.resolve("branch-xrefs.tsv"),q.toString(),StandardCharsets.UTF_8);
 }
}