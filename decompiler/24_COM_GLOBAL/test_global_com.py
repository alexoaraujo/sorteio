import unittest
from global_com import decoder, classify, resolve
class GlobalCOMTests(unittest.TestCase):
    def test_slot_and_stack(self):
        m=decoder()
        self.assertEqual(classify(m,bytes.fromhex("ff90fc060000"),0x401000)["slot"],0x6fc)
        self.assertEqual(classify(m,bytes.fromhex("ff542408"),0x401000)["kind"],"memory_indirect")
        self.assertEqual(classify(m,bytes.fromhex("ff1500204000"),0x401000)["absolute_va"],0x402000)
        self.assertEqual(classify(m,bytes.fromhex("ffd0"),0x401000)["kind"],"register_indirect")
        self.assertEqual(classify(m,bytes.fromhex("e801000000"),0x401000)["direct_va"],0x401006)
        with self.assertRaises(ValueError): classify(m,bytes.fromhex("90"),0x401000)
    def test_exports(self):
        modules={"a.dll":["hash"]}
        exports={("hash","Foo"):[{"forwarder":None}],("hash","#1"):[{"forwarder":"B.Bar"}]}
        self.assertEqual(resolve("A.DLL!Foo",modules,exports)["status"],"local_export_candidate")
        self.assertEqual(resolve("A.DLL!foo",modules,exports)["status"],"export_missing")
        self.assertEqual(resolve("A.DLL!#1",modules,exports)["status"],"forwarder_candidate")
        self.assertEqual(resolve("B.DLL!Foo",modules,exports)["status"],"module_external_or_unselected")
        self.assertEqual(resolve("A.DLL!Foo",{"a.dll":["x","y"]},exports)["status"],"module_ambiguous")
if __name__=="__main__": unittest.main()
