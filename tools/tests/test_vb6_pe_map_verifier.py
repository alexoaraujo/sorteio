import tempfile,unittest
from pathlib import Path
from tools.vb6_pe_map_verifier import load_maps,verify

class PEMapTests(unittest.TestCase):
    def test_rel32_and_me_slot_bytes(self):
        with tempfile.TemporaryDirectory() as d:
            p=Path(d)/"PE_MAP_A_1.txt"
            p.write_text("00401000 E8FB0F0000 12 call 00402000\n00401010 FF9008070000 13 call [eax+708h]\n",encoding="utf-8")
            index=load_maps(Path(d))
            edges=[
              {"kind":"rel32","call_va":"00401000","target_va":"00402000","instruction_hex":"E8FB0F0000"},
              {"kind":"me_slot","call_va":"00401010","target_va":"00403000","slot":"00000708","instruction_hex":"FF9008070000"}]
            r=verify(edges,index)
            self.assertEqual(r["statistics"]["passed"],2)
    def test_missing_map_entry_is_pending(self):
        r=verify([{"kind":"rel32","call_va":"00401000","target_va":"00402000","instruction_hex":"E8FB0F0000"}],{})
        self.assertEqual(r["statistics"]["pending"],1)

if __name__=="__main__":unittest.main()
