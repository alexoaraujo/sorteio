import unittest
from tools.vb6_pseudocode_native_cfg_crosscheck import build

class CrosscheckTests(unittest.TestCase):
    def test_confirms_matching_address_and_native_successor_edge(self):
        pseudo={"rows":[{"procedure_name":"ProcA","decomposition":{"blocks":[
            {"label":"00401000","successors":[1],"edge_kinds":["goto"]},
            {"label":"00401010","successors":[],"edge_kinds":[]}]}}]}
        native={"procedures":[{"procedure_file":"caller-a.asm","blocks":[
            {"block_id":0,"start":"00401000","successors":[1]},
            {"block_id":1,"start":"00401010","successors":[]}]}]}
        profile=[{"procedure_name":"ProcA","listing_file":"caller-a.asm","procedure_start_va":"00401000"}]
        result=build(pseudo,native,profile)
        self.assertEqual(result["summary"]["native_label_address_matches"],2)
        self.assertEqual(result["summary"]["native_edges_confirmed"],1)
    def test_keeps_unmapped_and_divergent_edges_explicit(self):
        pseudo={"rows":[{"procedure_name":"ProcA","decomposition":{"blocks":[
            {"label":"00401000","successors":[1],"edge_kinds":["goto"]},
            {"label":"00401020","successors":[],"edge_kinds":[]}]}}]}
        native={"procedures":[{"procedure_file":"caller-a.asm","blocks":[
            {"block_id":0,"start":"00401000","successors":[] }]}]}
        profile=[{"procedure_name":"ProcA","listing_file":"caller-a.asm","procedure_start_va":"00401000"}]
        result=build(pseudo,native,profile)
        self.assertEqual(result["summary"]["native_edges_unmapped"],1)
        self.assertEqual(result["summary"]["native_label_address_matches"],1)
    def test_maps_instruction_labels_inside_native_block_ranges(self):
        pseudo={"rows":[{"procedure_name":"ProcA","decomposition":{"blocks":[
            {"label":"00401005","successors":[1],"edge_kinds":["goto"]},
            {"label":"00401020","successors":[],"edge_kinds":[]}]}}]}
        native={"procedures":[{"procedure_file":"caller-a.asm","blocks":[
            {"block_id":0,"start":"00401000","end_exclusive":"00401020","successors":[1]},
            {"block_id":1,"start":"00401020","end_exclusive":"00401030","successors":[]}]}]}
        profile=[{"procedure_name":"ProcA","listing_file":"caller-a.asm","procedure_start_va":"00401000"}]
        result=build(pseudo,native,profile)
        self.assertEqual(result["summary"]["native_label_address_matches"],2)
        self.assertEqual(result["summary"]["native_edges_confirmed"],1)

if __name__=="__main__": unittest.main()
