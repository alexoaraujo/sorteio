// @category Sorteio
import ghidra.app.script.GhidraScript;
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.program.model.address.*;
import ghidra.program.model.listing.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
public class Frame4D0750DecodeTail extends GhidraScript {
 public void run() throws Exception {
  String[] a=getScriptArgs();if(a.length!=1)throw new Exception("output dir required");
  Address base=currentProgram.getImageBase(),lo=base.add(0xD1872),hi=base.add(0xD19F5);
  DisassembleCommand dc=new DisassembleCommand(lo,new AddressSet(lo,hi),false);boolean ok=dc.applyTo(currentProgram,monitor);
  Path p=Paths.get(a[0]);Files.createDirectories(p);StringBuilder s=new StringBuilder("ok="+ok+" status="+dc.getStatusMsg()+"\nva\tbytes\tinstruction\n");
  Listing l=currentProgram.getListing();InstructionIterator it=l.getInstructions(new AddressSet(lo,hi),true);
  while(it.hasNext()){Instruction z=it.next();StringBuilder h=new StringBuilder();for(byte b:z.getBytes()){if(h.length()>0)h.append(' ');h.append(String.format("%02X",b&255));}s.append(z.getAddress()+"\t"+h+"\t"+z+"\n");}
  Files.writeString(p.resolve("candidate-tail.tsv"),s.toString(),StandardCharsets.UTF_8);
 }
}