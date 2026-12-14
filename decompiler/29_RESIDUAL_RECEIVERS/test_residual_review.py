import unittest
from residual_review import origin,update,classify_target,cfg
class ResidualTests(unittest.TestCase):
    def test_record_index_to_call(self):
        md=cfg.decoder();ins=list(md.disasm(bytes.fromhex("8b04bdc0a20166ff5014"),0x1000))
        state=update(ins[0],{})
        self.assertEqual(classify_target(ins[1],state),("record_field14_load",0x6601a2c0))
    def test_record_literal_via_register(self):
        md=cfg.decoder();ins=list(md.disasm(bytes.fromhex("b8b8dc10668b4014ffd0"),0x1000))
        state=update(ins[1],update(ins[0],{}))
        self.assertEqual(classify_target(ins[2],state),("record_field14_load",0x6610dcb8))
    def test_unrelated_vtable(self):
        i=next(cfg.decoder().disasm(bytes.fromhex("ff5014"),0x1000))
        self.assertIsNone(classify_target(i,{}))
if __name__=="__main__":unittest.main()
