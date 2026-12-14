import unittest, struct
from focused_dsx import raw_refs, decoder, operands
class FocusedTests(unittest.TestCase):
    def test_raw_reference(self):
        v=0x6602ae88; b=struct.pack("<I",v)
        img=type("Img",(),{"data":b"\x00"+b+b"\x90"+b,"raw_sections":[(0x1000,10,0)],"base":0x66000000})()
        self.assertEqual(raw_refs(img,v),[0x66001001,0x66001006])
    def test_operand(self):
        m=decoder()
        i=next(m.disasm(bytes.fromhex("6888ae0266"),0x66010000))
        self.assertEqual(list(operands(i)),[("immediate",0x6602ae88)])
        i=next(m.disasm(bytes.fromhex("ff5030"),0x66010000))
        self.assertEqual(list(operands(i)),[])
if __name__=="__main__": unittest.main()
