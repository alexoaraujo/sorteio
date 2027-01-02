import unittest
from tools.vb6_native_proc_defuse_audit import audit

ASM = """004CFDC1: 68 EC A6 41 00           push 0x41a6ec
004CFDC6: FF 15 EC 11 40 00        call dword ptr [0x4011ec]
004CFDCC: 50                       push eax
004CFDCD: 8D 4D DC                 lea ecx, [ebp - 0x24]
004CFDD1: FF 15 FC 10 40 00        call dword ptr [0x4010fc]
004CFDDE: 8B 55 DC                 mov edx, dword ptr [ebp - 0x24]
004CFDE1: 52                       push edx
004CFDE2: 8D 85 1C FF FF FF        lea eax, [ebp - 0xe4]
004CFDE8: 50                       push eax
004CFDE9: FF 15 08 11 40 00        call dword ptr [0x401108]
004CFE6C: 8B 85 1C FF FF FF        mov eax, dword ptr [ebp - 0xe4]
004CFE72: 8B 08                    mov ecx, dword ptr [eax]
004CFE74: 8B 95 1C FF FF FF        mov edx, dword ptr [ebp - 0xe4]
004CFE7A: 52                       push edx
004CFE7B: FF 51 2C                 call dword ptr [ecx + 0x2c]
004D00F9: 8B 95 1C FF FF FF        mov edx, dword ptr [ebp - 0xe4]
004D00FF: 8B 02                    mov eax, dword ptr [edx]
004D0101: 8B 8D 1C FF FF FF        mov ecx, dword ptr [ebp - 0xe4]
004D0107: 51                       push ecx
004D0108: FF 50 A0                 call dword ptr [eax + 0xa0]
004D06FE: 8D 4D 1C                 lea ecx, [ebp - 0xe4]
004D0704: FF 15 AC 13 40 00        call dword ptr [0x4013ac]
004D070A: 8D 4D DC                 lea ecx, [ebp - 0x24]
004D070D: FF 15 AC 13 40 00        call dword ptr [0x4013ac]
"""

class NativeProcDefUseTests(unittest.TestCase):
    def test_constructor_store_and_receiver_chain(self):
        r=audit(ASM,iat_text="iat_va,import_name\n004013AC,__vbaFreeObj\n")
        self.assertEqual(r["constructor_chain"]["status"],"CONSTRUCTOR_AND_STORE_CHAIN_CONFIRMED")
        self.assertEqual(r["object_cleanup"]["cleanup_import"],"__vbaFreeObj")
        self.assertEqual(r["object_cleanup"]["status"],"OBJECT_AND_TEMPORARY_CLEANUP_CONFIRMED")
        self.assertEqual(r["indirect_vtable_call_count"],2)
        self.assertEqual(r["receiver_frame_slot_distribution"],{"-0xe4":2})
        self.assertEqual(r["constructed_object_receiver_call_count"],2)

    def test_exact_ado_join_attaches_member_to_native_receiver(self):
        xref="call_va,interface,member,status\n004D0108,Recordset15,Open,exact\n"
        r=audit(ASM,xref)
        self.assertEqual(r["constructed_object_recordset_open_call_count"],1)
        call=next(c for c in r["all_indirect_calls"] if c["call_va"]=="004D0108")
        self.assertEqual(call["receiver_frame_slot"],"-0xe4")
        self.assertTrue(call["same_frame_object"])
        self.assertEqual(call["vtable_byte_offset"],"0xa0")

    def test_mismatched_receiver_and_this_slots_are_not_same_object(self):
        text=ASM.replace("mov ecx, dword ptr [eax]","mov ecx, dword ptr [ebp - 0xd4]",1)
        r=audit(text)
        call=next(c for c in r["all_indirect_calls"] if c["call_va"]=="004CFE7B")
        self.assertFalse(call["same_frame_object"])

if __name__=="__main__": unittest.main()
