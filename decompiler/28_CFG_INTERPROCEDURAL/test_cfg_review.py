import unittest
from cfg_review import cfg,join,initial,num,add,target_hint
class Image:
    def __init__(self,data):self.data=bytes.fromhex(data)
    def read(self,va,n):
        return self.data[va:va+n] if 0<=va and va+n<=len(self.data) else None
class CFGTests(unittest.TestCase):
    def test_join_disagreement(self):
        a=initial();b=initial();a[0]["eax"]=num(1);b[0]["eax"]=num(2)
        self.assertIsNone(join(a,b)[0]["eax"])
    def test_join_same_constant(self):
        # Both branches set EAX=0x3f3, join at PUSH EAX then CALL EDX.
        img=Image("7407b8f3030000eb05b8f303000050ffd2c3")
        r=cfg(img,0,len(img.data))
        self.assertEqual(r["calls"][15]["args"][0]["constant"],0x3f3)
    def test_join_conflict(self):
        img=Image("7407b8f3030000eb05b8f903000050ffd2c3")
        r=cfg(img,0,len(img.data))
        self.assertIsNone(r["calls"][15]["args"][0])
    def test_fresh_stack_after_unknown_call(self):
        img=Image("ffd268f3030000ffd2c3")
        r=cfg(img,0,len(img.data))
        self.assertEqual(r["calls"][7]["args"][0]["constant"],0x3f3)
    def test_static_cell_and_affine(self):
        self.assertEqual(target_hint(("static_cell:0x6610dccc",0)),0x66085131)
        self.assertEqual(add(("in:esp",0),num(4),-1),("in:esp",0xfffffffc))
if __name__=="__main__":unittest.main()
