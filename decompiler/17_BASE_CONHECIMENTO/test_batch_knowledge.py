import hashlib, io, json, unittest, zipfile
from batch_knowledge import verify_checkpoint, members, image_rva, PIN
class BatchKnowledgeTests(unittest.TestCase):
    def test_checkpoint_and_corruption(self):
        target="decompiler/example.dll"
        data=b"evidence"
        m={"schema":1,"status":"complete","commit":PIN["commit"],"target":target,
           "phase":"contracts","source_sha256":"abc","files":{"summary.json":{"size":len(data),"sha256":hashlib.sha256(data).hexdigest()}}}
        raw=json.dumps(m).encode()
        custody={"status":"PASS","source_sha256":"abc","checkpoint_sha256":hashlib.sha256(raw).hexdigest()}
        for content in (data,b"corrupt!"):
            buf=io.BytesIO()
            with zipfile.ZipFile(buf,"w") as z:
                z.writestr("checkpoint.json",raw); z.writestr("summary.json",content)
            with zipfile.ZipFile(buf) as z:
                args=(z,{"name":"recovery-example.dll-contracts"},target,"contracts","abc",custody)
                if content==data:
                    self.assertEqual(verify_checkpoint(*args),m)
                    with self.assertRaises(ValueError): verify_checkpoint(z,args[1],target,"disassembly","abc",custody)
                else:
                    with self.assertRaises(ValueError): verify_checkpoint(*args)
    def test_path_and_rva(self):
        buf=io.BytesIO()
        with zipfile.ZipFile(buf,"w") as z: z.writestr("../escape","x")
        with zipfile.ZipFile(buf) as z:
            with self.assertRaises(ValueError): members(z)
        img=type("Image",(),{"size":100})()
        self.assertEqual(image_rva(0,img),0)
        self.assertIsNone(image_rva(100,img))
        self.assertIsNone(image_rva(-1,img))
if __name__=="__main__": unittest.main()
