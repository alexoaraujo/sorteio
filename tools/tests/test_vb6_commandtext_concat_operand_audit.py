import unittest
from tools.vb6_commandtext_concat_operand_audit import decode_bstr_bytes,STATIC
class ConcatOperandHelpersTests(unittest.TestCase):
 def test_decode_bstr_bytes_utf16(self):
  data='Where Id_Rodada = '.encode('utf-16le'); raw=len(data).to_bytes(4,'little')+data+b'\x00\x00'
  self.assertEqual(decode_bstr_bytes(raw,4),'Where Id_Rodada = ')
 def test_decode_bstr_rejects_odd_length(self):
  raw=(3).to_bytes(4,'little')+b'abc'
  with self.assertRaises(ValueError):decode_bstr_bytes(raw,4)
 def test_static_literal_inventory_has_10_addresses(self):
  self.assertEqual(len(STATIC),10)
  self.assertEqual(STATIC[0x00421590],'Where Id_Rodada = ')
  self.assertEqual(STATIC[0x0041A7EC],')')
if __name__=='__main__':unittest.main()
