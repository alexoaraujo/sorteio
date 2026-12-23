// @category Sorteio
import ghidra.app.util.headless.HeadlessScript;
import ghidra.program.model.listing.*;
import ghidra.program.model.address.*;
import ghidra.program.model.symbol.*;
import java.nio.file.*;
import java.io.*;

public class RuntimeIndex extends HeadlessScript {
    private String rva(Address a) {
        return Long.toHexString(a.subtract(currentProgram.getImageBase()));
    }
    private String hex(byte[] bytes) {
        StringBuilder b=new StringBuilder();
        for(byte x:bytes) b.append(String.format("%02x",x & 0xff));
        return b.toString();
    }
    private String clean(String s) {
        return s==null ? "" : s.replace('\t',' ').replace('\n',' ').replace('\r',' ');
    }
    public void run() throws Exception {
        Path out=Paths.get(getScriptArgs()[0]);
        boolean timedOut;
        try {
            java.lang.reflect.Method m;
            try { m=HeadlessScript.class.getMethod("analysisTimeoutOccurred"); }
            catch(NoSuchMethodException e) { m=HeadlessScript.class.getMethod("getHeadlessAnalysisTimeoutStatus"); }
            timedOut=(Boolean)m.invoke(this);
        } catch(ReflectiveOperationException e) { throw new IOException("cannot verify timeout status",e); }

        try(BufferedWriter f=Files.newBufferedWriter(out.resolve("functions.tsv"))) {
            f.write("rva\tname\n");
            FunctionIterator it=currentProgram.getFunctionManager().getFunctions(true);
            while(it.hasNext()) {
                Function fn=it.next();
                f.write(rva(fn.getEntryPoint())+"\t"+clean(fn.getName())+"\n");
            }
        }
        Address target=toAddr(0x6605B680L);
        FunctionManager fm=currentProgram.getFunctionManager();
        Function exact=fm.getFunctionAt(target);
        Function owner=fm.getFunctionContaining(target);
        try(BufferedWriter f=Files.newBufferedWriter(out.resolve("target-owner.tsv"))) {
            f.write("exact_entry\tcontaining_entry\tcontaining_name\tmin_rva\tmax_rva\tbody_address_count\tcalling_convention\tparameter_count\treturn_type\n");
            if(owner==null) {
                f.write((exact==null?"":"0x"+rva(exact.getEntryPoint()))+"\t\t\t\t\t0\t\t0\t\n");
            } else {
                AddressSetView body=owner.getBody();
                f.write((exact==null?"":"0x"+rva(exact.getEntryPoint()))+"\t0x"+rva(owner.getEntryPoint())+"\t"+clean(owner.getName())+"\t0x"+rva(body.getMinAddress())+"\t0x"+rva(body.getMaxAddress())+"\t"+body.getNumAddresses()+"\t"+clean(owner.getCallingConventionName())+"\t"+owner.getParameterCount()+"\t"+clean(owner.getReturnType().getDisplayName())+"\n");
            }
        }
        try(BufferedWriter f=Files.newBufferedWriter(out.resolve("target-references.tsv"))) {
            f.write("from_rva\treference_type\toperand_index\tprimary\n");
            ReferenceIterator refs=currentProgram.getReferenceManager().getReferencesTo(target);
            while(refs.hasNext()) {
                Reference ref=refs.next();
                f.write("0x"+rva(ref.getFromAddress())+"\t"+clean(ref.getReferenceType().toString())+"\t"+ref.getOperandIndex()+"\t"+ref.isPrimary()+"\n");
            }
        }
        try(BufferedWriter f=Files.newBufferedWriter(out.resolve("target-owner-instructions.tsv"))) {
            f.write("rva\tbytes\tmnemonic\toperands\tflow_type\tflow_targets\n");
            if(owner!=null) {
                java.util.List<Instruction> rows=new java.util.ArrayList<>();
                InstructionIterator it=currentProgram.getListing().getInstructions(owner.getBody(),true);
                while(it.hasNext()) {
                    Instruction ins=it.next();
                    if(ins.getAddress().compareTo(target)>0) break;
                    rows.add(ins);
                }
                int begin=Math.max(0,rows.size()-160);
                for(int n=begin;n<rows.size();n++) {
                    Instruction ins=rows.get(n);
                    StringBuilder flows=new StringBuilder();
                    for(Address dst:ins.getFlows()) {
                        if(flows.length()>0) flows.append(',');
                        flows.append("0x").append(rva(dst));
                    }
                    f.write("0x"+rva(ins.getAddress())+"\t"+hex(ins.getBytes())+"\t"+clean(ins.getMnemonicString())+"\t"+clean(ins.getDefaultOperandRepresentation(0))+"\t"+clean(ins.getFlowType().toString())+"\t"+flows+"\n");
                }
            }
        }
        Files.writeString(out.resolve("analysis-status.txt"),timedOut?"timeout\n":"complete\n");
    }
}
