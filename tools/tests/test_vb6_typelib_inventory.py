import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from tools.vb6_typelib_inventory import parse_msft, decode_type, extract_msft_resource, member_name_table_offset, parse_var_record, UnsupportedTypelibFormat

def build_msft_typeinfo_with_function_and_variable():
    # One TypeInfo, one 24-byte FUNCDESC and one 20-byte VARDESC.
    data=bytearray(0x800)
    data[:4]=b"MSFT"
    data[0x20:0x24]=(1).to_bytes(4,"little")
    data[0x54:0x58]=(0).to_bytes(4,"little")  # TypeInfo 0 at offset 0 in segment 0.

    segbase=0x58
    segments=[(0,0)]*15
    segments[0]=(0x200,0x60)
    segments[5]=(0x500,32)
    segments[7]=(0x400,64)
    segments[9]=(0x520,8)
    for index,(offset,size) in enumerate(segments):
        p=segbase+index*16
        data[p:p+4]=offset.to_bytes(4,"little")
        data[p+4:p+8]=size.to_bytes(4,"little")

    # TypeInfo header fields consumed by parse_msft.
    ti=0x200
    data[ti+4:ti+8]=(0x600).to_bytes(4,"little",signed=True)
    data[ti+0x18:ti+0x1a]=(1).to_bytes(2,"little")
    data[ti+0x1a:ti+0x1c]=(1).to_bytes(2,"little")
    data[ti+0x2c:ti+0x30]=(16).to_bytes(4,"little",signed=True)
    data[ti+0x30:ti+0x34]=(0).to_bytes(4,"little")
    data[ti+0x34:ti+0x38]=(0).to_bytes(4,"little",signed=True)

    # Name records: 12-byte header followed by an 8-bit-length name.
    def put_name(offset, name):
        raw=name.encode("cp1252")
        data[0x400+offset+8]=len(raw)
        data[0x400+offset+12:0x400+offset+12+len(raw)]=raw
    put_name(0,"ITest")
    put_name(20,"Value")

    data[0x500:0x510]=bytes.fromhex("c0fc cb49 3713 d211 9bbf 00a024695830".replace(" ",""))
    data[0x510:0x520]=bytes.fromhex("c1fc cb49 3713 d211 9bbf 00a024695830".replace(" ",""))
    data[0x520:0x528]=bytes(8)

    # Function block: length=24; function kind=DISPATCH; invkind=PROPERTYGET.
    mem=0x600
    data[mem:mem+4]=(44).to_bytes(4,"little")  # Total function + variable record bytes.
    fn=mem+4
    data[fn:fn+4]=(24).to_bytes(4,"little")  # FUNCDESC record length.
    data[fn+4:fn+8]=(0x80000008).to_bytes(4,"little")  # BSTR return
    data[fn+12:fn+14]=(0).to_bytes(2,"little")
    data[fn+16:fn+20]=((4<<3)|4).to_bytes(4,"little")
    data[fn+20:fn+22]=(0).to_bytes(2,"little")
    var=fn+24
    data[var:var+4]=(20).to_bytes(4,"little")
    data[var+4:var+8]=(0x800C000C).to_bytes(4,"little")
    data[var+8:var+12]=(0).to_bytes(4,"little")
    data[var+12:var+14]=(3).to_bytes(2,"little",signed=True)
    data[var+14:var+16]=(20).to_bytes(2,"little",signed=True)
    data[var+16:var+20]=(0).to_bytes(4,"little",signed=True)

    # MEMBERID array then name-offset array, each ordered function then variable.
    mstart=mem+4+44
    data[mstart:mstart+4]=(0x100).to_bytes(4,"little")
    data[mstart+4:mstart+8]=(0x2E).to_bytes(4,"little")
    nstart=mstart+8
    data[nstart:nstart+4]=(20).to_bytes(4,"little",signed=True)
    data[nstart+4:nstart+8]=(20).to_bytes(4,"little",signed=True)
    return bytes(data)


class TypeLibInventoryTests(unittest.TestCase):
    def test_rejects_non_msft(self):
        with self.assertRaisesRegex(ValueError, "MSFT"):
            parse_msft(b"NOPE" + bytes(256))

    def test_empty_msft_directory_is_valid(self):
        data=bytearray(0x54+15*16)
        data[:4]=b"MSFT"
        result=parse_msft(bytes(data))
        self.assertEqual(result["typeinfo_count"],0)
        self.assertEqual(result["typeinfos"],[])

    def test_helpdllflag_shifts_segment_directory(self):
        data=bytearray(0x58+15*16)
        data[:4]=b"MSFT"
        data[0x14:0x18]=(0x100).to_bytes(4,"little")
        # This DWORD is the HELP DLL offset, not segment 0 descriptor.
        data[0x54:0x58]=(0x7fffffff).to_bytes(4,"little")
        result=parse_msft(bytes(data))
        self.assertEqual(result["typeinfo_count"],0)
        self.assertEqual(result["typeinfos"],[])

    def test_zero_length_segment_allows_sentinel_offset(self):
        data=bytearray(0x58+15*16)
        data[:4]=b"MSFT"
        data[0x14:0x18]=(0x100).to_bytes(4,"little")
        segbase=0x58
        p=segbase+10*16
        data[p:p+4]=(0xFFFFFFFF).to_bytes(4,"little")
        data[p+4:p+8]=(0).to_bytes(4,"little")
        result=parse_msft(bytes(data))
        self.assertEqual(result["typeinfo_count"],0)

    def test_parse_typeinfo_with_function_and_variable_member_arrays(self):
        result=parse_msft(build_msft_typeinfo_with_function_and_variable())
        ti=result["typeinfos"][0]
        self.assertEqual(result["library_guid"],"49cbfcc0-1337-11d2-9bbf-00a024695830")
        self.assertEqual(ti["iid"],"49cbfcc1-1337-11d2-9bbf-00a024695830")
        self.assertEqual(ti["name"],"ITest")
        self.assertEqual(ti["function_count_declared"],1)
        self.assertEqual(ti["function_count_parsed"],1)
        self.assertEqual(ti["variable_count_declared"],1)
        self.assertEqual(ti["variable_count_parsed"],1)
        self.assertEqual(ti["members"][0]["name"],"Value")
        self.assertEqual(ti["members"][0]["dispid"],"0x00000100")
        self.assertEqual(ti["variables"][0]["name"],"Value")
        self.assertEqual(ti["variables"][0]["dispid"],"0x0000002E")
        self.assertEqual(ti["variables"][0]["varkind"],3)

    def test_empty_typeinfo_does_not_dereference_sentinel_member_block(self):
        data=bytearray(build_msft_typeinfo_with_function_and_variable())
        data[0x200+0x18:0x200+0x1a]=(0).to_bytes(2,"little")
        data[0x200+0x1a:0x200+0x1c]=(0).to_bytes(2,"little")
        data[0x600:0x604]=(0xFFFFFFFF).to_bytes(4,"little")
        result=parse_msft(bytes(data))
        ti=result["typeinfos"][0]
        self.assertEqual(ti["function_count_declared"],0)
        self.assertEqual(ti["function_count_parsed"],0)
        self.assertEqual(ti["variable_count_declared"],0)
        self.assertEqual(ti["variable_count_parsed"],0)
        self.assertEqual(ti["members"],[])
        self.assertEqual(ti["variables"],[])

    def test_library_guid_sentinel_is_classified_separately(self):
        data=bytearray(build_msft_typeinfo_with_function_and_variable())
        data[0x200+0x18:0x200+0x1a]=(0xFFFF).to_bytes(2,"little")
        data[0x200+0x1a:0x200+0x1c]=(0xFFFF).to_bytes(2,"little")
        data[0x200+0x2c:0x200+0x30]=(0).to_bytes(4,"little",signed=True)
        data[0x200+0x30:0x200+0x34]=(0xFFFFFFFF).to_bytes(4,"little")
        data[0x200+0x34:0x200+0x38]=(-1).to_bytes(4,"little",signed=True)
        result=parse_msft(bytes(data))
        ti=result["typeinfos"][0]
        self.assertEqual(ti["record_kind"],"library_guid_sentinel")
        self.assertEqual(ti["iid"],result["library_guid"])
        self.assertIsNone(ti["name"])
        self.assertEqual(ti["parse_error"],"library GUID sentinel entry")

    def test_anonymous_typeinfo_with_null_member_block_is_preserved(self):
        data=bytearray(build_msft_typeinfo_with_function_and_variable())
        ti=0x200
        data[ti+4:ti+8]=(0).to_bytes(4,"little",signed=True)
        data[ti+0x18:ti+0x1a]=(1).to_bytes(2,"little")
        data[ti+0x1a:ti+0x1c]=(40).to_bytes(2,"little")
        data[ti+0x2c:ti+0x30]=(-1).to_bytes(4,"little",signed=True)
        data[ti+0x34:ti+0x38]=(0x7FFFFFFF).to_bytes(4,"little",signed=True)
        result=parse_msft(bytes(data))
        entry=result["typeinfos"][0]
        self.assertEqual(entry["record_kind"],"anonymous_typeinfo_null_member_block")
        self.assertIsNone(entry["name"])
        self.assertIsNone(entry["iid"])
        self.assertEqual(entry["function_count_declared"],1)
        self.assertEqual(entry["variable_count_declared"],40)
        self.assertEqual(entry["function_count_parsed"],0)
        self.assertEqual(entry["variable_count_parsed"],0)
        self.assertIn("null member-block offset",entry["parse_error"])

    def test_implausible_member_counts_are_flagged_without_parsing(self):
        data=bytearray(build_msft_typeinfo_with_function_and_variable())
        data[0x200+0x18:0x200+0x1a]=(0xFFFF).to_bytes(2,"little")
        data[0x200+0x1a:0x200+0x1c]=(0xFFFF).to_bytes(2,"little")
        result=parse_msft(bytes(data))
        ti=result["typeinfos"][0]
        self.assertEqual(ti["parse_error"],"implausible function/variable count")
        self.assertEqual(ti["function_count_declared"],0xFFFF)
        self.assertEqual(ti["variable_count_declared"],0xFFFF)
        self.assertEqual(ti["members"],[])
        self.assertEqual(ti["variables"],[])

    def test_member_name_table_accounts_for_functions_and_variables(self):
        self.assertEqual(member_name_table_offset(100, 200, 35, 85), 784)

    def test_parse_dispatch_variable_record(self):
        record=(20).to_bytes(4,"little")+(0x800C000C).to_bytes(4,"little")+(60).to_bytes(4,"little")+(3).to_bytes(2,"little",signed=True)+(20).to_bytes(2,"little",signed=True)+(0).to_bytes(4,"little")
        parsed=parse_var_record(record,0,b"")
        self.assertEqual(parsed["raw_datatype"],"0x800C000C")
        self.assertEqual(parsed["varkind"],3)
        self.assertEqual(parsed["record_size"],20)

    def test_parse_variable_record_rejects_truncation(self):
        with self.assertRaises(ValueError):
            parse_var_record(bytes(19),0,b"")

    def test_decode_intrinsic_vartype(self):
        self.assertEqual(decode_type(0x80000003,b""),"I4")
        self.assertEqual(decode_type(0x80000008,b""),"BSTR")

    def test_rejects_non_pe(self):
        with self.assertRaisesRegex(ValueError, "PE"):
            extract_msft_resource(b"not a PE")

    def test_pe_without_resource_directory_is_classified_as_no_msft_typelib(self):
        data=bytearray(0x200)
        data[:2]=b"MZ"
        data[0x3c:0x40]=(0x80).to_bytes(4,"little")
        data[0x80:0x84]=bytes.fromhex("50 45 00 00")
        data[0x86:0x88]=(1).to_bytes(2,"little")
        data[0x94:0x96]=(0xE0).to_bytes(2,"little")
        data[0x98:0x9A]=(0x10B).to_bytes(2,"little")
        with self.assertRaisesRegex(ValueError, "recurso MSFT TypeLib não encontrado"):
            extract_msft_resource(bytes(data))

    def test_pe_with_sltg_resource_is_not_misreported_as_no_typelib(self):
        data=bytearray(0x400)
        data[:2]=b"MZ"
        data[0x3c:0x40]=(0x80).to_bytes(4,"little")
        data[0x80:0x84]=bytes.fromhex("50 45 00 00")
        data[0x86:0x88]=(1).to_bytes(2,"little")
        data[0x94:0x96]=(0xE0).to_bytes(2,"little")
        opt=0x98
        data[opt:opt+2]=(0x10B).to_bytes(2,"little")
        data[opt+96+16:opt+96+20]=(0x1000).to_bytes(4,"little")
        data[opt+96+20:opt+96+24]=(0x100).to_bytes(4,"little")
        section=opt+0xE0
        data[section+8:section+12]=(0x200).to_bytes(4,"little")
        data[section+12:section+16]=(0x1000).to_bytes(4,"little")
        data[section+16:section+20]=(0x200).to_bytes(4,"little")
        data[section+20:section+24]=(0x200).to_bytes(4,"little")
        root=0x200
        data[root+14:root+16]=(1).to_bytes(2,"little")
        data[root+16:root+20]=(6).to_bytes(4,"little")
        data[root+20:root+24]=(0x80000018).to_bytes(4,"little")
        data[root+0x18+14:root+0x18+16]=(1).to_bytes(2,"little")
        data[root+0x28:root+0x2c]=(1).to_bytes(4,"little")
        data[root+0x2c:root+0x30]=(0x80000030).to_bytes(4,"little")
        data[root+0x30+14:root+0x30+16]=(1).to_bytes(2,"little")
        data[root+0x40:root+0x44]=(0).to_bytes(4,"little")
        data[root+0x44:root+0x48]=(0x48).to_bytes(4,"little")
        data[root+0x48:root+0x4c]=(0x1080).to_bytes(4,"little")
        data[root+0x4c:root+0x50]=(4).to_bytes(4,"little")
        data[0x280:0x284]=b"SLTG"
        with self.assertRaises(UnsupportedTypelibFormat) as caught:
            extract_msft_resource(bytes(data))
        self.assertEqual(caught.exception.format_name,"SLTG")
        self.assertEqual(caught.exception.payload,b"SLTG")
        self.assertEqual(caught.exception.metadata["file_offset"],0x280)
        self.assertEqual(caught.exception.metadata["sltg_resource_count"],1)
        self.assertEqual(caught.exception.metadata["msft_resource_count"],0)
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory)
            pe_path=root/"sltg.ocx"
            pe_path.write_bytes(data)
            output=root/"out"
            script=Path(__file__).resolve().parents[1]/"vb6_typelib_inventory.py"
            subprocess.run([
                sys.executable,str(script),"--binary",f"sltg={pe_path}",
                "--skip-no-typelib","--out",str(output),
            ],check=True,capture_output=True,text=True)
            report=json.loads((output/"typelib-inventory.json").read_text(encoding="utf-8"))
            self.assertEqual(report["sltg_resources"][0]["format"],"SLTG")
            extracted=Path(report["sltg_resources"][0]["extracted_path"])
            self.assertEqual(extracted.read_bytes(),b"SLTG")

    def test_batch_cli_skips_pe_without_typelib_and_parses_raw_msft_tlb(self):
        with tempfile.TemporaryDirectory() as directory:
            root=Path(directory)
            pe=bytearray(0x200)
            pe[:2]=b"MZ"
            pe[0x3c:0x40]=(0x80).to_bytes(4,"little")
            pe[0x80:0x84]=bytes.fromhex("50 45 00 00")
            pe[0x86:0x88]=(1).to_bytes(2,"little")
            pe[0x94:0x96]=(0xE0).to_bytes(2,"little")
            pe[0x98:0x9A]=(0x10B).to_bytes(2,"little")
            pe_path=root/"no-typelib.dll"
            pe_path.write_bytes(pe)
            tlb=bytearray(0x54+15*16)
            tlb[:4]=b"MSFT"
            tlb_path=root/"standalone.tlb"
            tlb_path.write_bytes(tlb)
            output=root/"out"
            script=Path(__file__).resolve().parents[1]/"vb6_typelib_inventory.py"
            subprocess.run([
                sys.executable,str(script),
                "--binary",f"no-typelib={pe_path}",
                "--typelib",f"standalone={tlb_path}",
                "--skip-no-typelib","--out",str(output),
            ],check=True,capture_output=True,text=True)
            report=json.loads((output/"typelib-inventory.json").read_text(encoding="utf-8"))
            self.assertEqual(report["candidate_binary_count"],2)
            self.assertEqual([x["binary_name"] for x in report["binaries"]],["standalone"])
            self.assertEqual([x["binary_name"] for x in report["skipped_binaries"]],["no-typelib"])

if __name__=="__main__":
    unittest.main()
