import tempfile,unittest
from pathlib import Path
from tools.vb6_reconstruction_project_integrity import inventory,parse_vbp

class ReconstructionProjectIntegrityTests(unittest.TestCase):
 def test_vbp_local_and_external_references_are_separated(self):
  with tempfile.TemporaryDirectory() as d:
   root=Path(d);(root/"frmA.frm").write_text("VERSION 5.00\n")
   vbp=root/"Project1.vbp";vbp.write_text("Form=frmA.frm\nForm=..\\..\\external\\frmB.frm\nObject={ABC}#1.0#0; sample.ocx\n")
   r=parse_vbp(vbp,root)
   self.assertEqual(len(r["local_references"]),1)
   self.assertEqual(len(r["external_references"]),1)
   self.assertEqual(len(r["object_dependencies"]),1)
   self.assertEqual(r["reference_integrity"],"LOCAL_REFERENCES_COMPLETE")

 def test_inventory_excludes_vbw_and_counts_decompiler_markers(self):
  with tempfile.TemporaryDirectory() as d:
   root=Path(d)
   (root/"SorteioReconstrucao.vbp").write_text("Form=frmMain.frm\nClass=cState; cState.cls\n")
   (root/"frmMain.frm").write_text("VERSION 5.00\nloc_00401000: Unknown_VTable_Call[eax+1Ch]\n")
   (root/"cState.cls").write_text("VERSION 1.0 CLASS\n")
   (root/"Project1.vbw").write_text("IDE layout")
   r=inventory(root)
   names={x["path"] for x in r["artifacts"]}
   self.assertNotIn("Project1.vbw",names)
   frm=next(x for x in r["artifacts"] if x["path"]=="frmMain.frm")
   self.assertEqual(frm["loc_label_count"],1)
   self.assertEqual(frm["unknown_vtable_call_count"],1)
   self.assertEqual(frm["artifact_class"],"decompiled_listing")
   self.assertTrue(r["assessment"]["minimal_project_local_dependencies_complete"])

if __name__=="__main__":unittest.main()
