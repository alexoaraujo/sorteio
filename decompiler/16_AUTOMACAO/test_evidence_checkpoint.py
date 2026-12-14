import pathlib
import tempfile
import unittest
from unittest.mock import patch
from evidence_checkpoint import digest,seal,verify
from original_custody import historical_target, original_entries

class Checkpoints(unittest.TestCase):
    def test_relocation_mapping(self):
        self.assertEqual(historical_target("decompiler/sorteio_original/MSVBVM60.DLL"), "Sorteio/MSVBVM60.DLL")
        self.assertEqual(historical_target("decompiler/MDAC_TYP_extraido/a.dll"), "decompiler/MDAC_TYP_extraido/a.dll")
        self.assertEqual(original_entries({"decompile/Sorteio.bas":b"derived","other.dll":b"original"}), {"other.dll":b"original"})

    def test_tamper_and_missing(self):
        with tempfile.TemporaryDirectory() as tmp:
            base = pathlib.Path(tmp)
            root,out = base/"repo",base/"out"
            root.mkdir()
            out.mkdir()
            p = root/"sample.exe"
            p.write_bytes(b"fixture")
            (out/"summary.json").write_text("{}")
            with patch("evidence_checkpoint.checkout",return_value="abc"):
                seal(out,root,"sample.exe","contracts",digest(p),"abc")
                verify(out,root,"sample.exe","contracts")
                with self.assertRaises(ValueError):
                    verify(out,root,"sample.exe","disassembly")
                (out/"summary.json").write_text("tamper")
                with self.assertRaises(ValueError):
                    verify(out,root,"sample.exe","contracts")
                (out/"summary.json").write_text("{}")
                p.write_bytes(b"changed")
                with self.assertRaises(ValueError):
                    verify(out,root,"sample.exe","contracts")

if __name__=="__main__":
    unittest.main()
