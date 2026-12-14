import struct,unittest
from continuation import rel32,record_table
class Tests(unittest.TestCase):
    def test_second_caller(self):
        self.assertEqual(rel32(bytes.fromhex("e8eefcffff"),0x66098a2b),0x6609871e)
    def test_first_caller(self):
        self.assertEqual(rel32(bytes.fromhex("e8103b0100"),0x66084c09),0x6609871e)
    def test_record_index(self):
        values=[0]*43;values[38]=0x6610dcb8
        self.assertEqual(record_table(struct.pack("<43I",*values))[38],0x6610dcb8)
if __name__=="__main__":unittest.main()
