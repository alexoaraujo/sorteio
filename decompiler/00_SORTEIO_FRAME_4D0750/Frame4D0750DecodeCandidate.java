// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
public class Frame4D0750DecodeCandidate extends GhidraScript {
 public void run() throws Exception {
  String[] a=getScriptArgs();if(a.length!=1)throw new Exception("output dir required");
  Address base=currentProgram.getImageBase(),lo=base.add(0xD17F0),hi=base.add(0xD19F5);
  DisassembleCommand dc=new DisassembleCommand(lo,new AddressSet(lo,hi),false);boolean ok=dc.applyTo(currentProgram,monitor);
  Path p=Paths.get(a[0]);Files.createDirectories(p);StringBuilder s=new StringBuilder("disassemble_ok="+ok+"\nstatus="+dc.getStatusMsg()+"\nva\tbytes\tinstruction\n");
  Listing l=currentProgram.getListing();AddressSet set=new AddressSet(lo,hi);InstructionIterator it=l.getInstructions(set,true);
  while(it.hasNext()){Instruction ins=it.next();StringBuilder h=new StringBuilder();for(byte b:ins.getBytes()){if(h.length()>0)h.append(' ');h.append(String.format("%02X",b&255));}s.append(ins.getAddress()+"\t"+h+"\t"+ins+"\n");}
  Files.writeString(p.resolve("candidate-disassembly.tsv"),s.toString(),StandardCharsets.UTF_8);
  StringBuilder q=new StringBuilder("target_va\tfrom_va\ttype\tfrom_instruction\n");ReferenceManager rm=currentProgram.getReferenceManager();
  it=l.getInstructions(set,true);while(it.hasNext()){Instruction ins=it.next();ReferenceIterator ri=rm.getReferencesTo(ins.getAddress());while(ri.hasNext()){Reference z=ri.next();Instruction src=l.getInstructionAt(z.getFromAddress());q.append(ins.getAddress()+"\t"+z.getFromAddress()+"\t"+z.getReferenceType()+"\t"+(src==null?"":src.toString())+"\n");}}
  Files.writeString(p.resolve("candidate-xrefs.tsv"),q.toString(),StandardCharsets.UTF_8);
 }
}