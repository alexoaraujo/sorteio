import json, pathlib, unittest
P = pathlib.Path(__file__).with_name("objective7_factory.json")
class Objective7FactoryTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.e = json.loads(P.read_text(encoding="utf-8"))
    def test_static_factory_binding_pass(self):
        self.assertEqual(self.e["status"], "PASS_STATIC_FACTORY_BINDING")
        self.assertEqual(self.e["factory"], "6606E3BC")
    def test_clsid_and_original_server_table_match(self):
        self.assertEqual(self.e["clsid"], "3D5C6BF2-69A3-11D0-B393-00A0C9055D8E")
        self.assertEqual(self.e["msderun_static_class_entry"]["creation_callback"], "57204458")
    def test_factory_methods_are_distinguished(self):
        self.assertIn("+0Ch", self.e["factory_modes"]["standard"])
        self.assertIn("+1Ch", self.e["factory_modes"]["licensed"])
    def test_runtime_is_not_promoted(self):
        self.assertFalse(self.e["registered_server_identity_confirmed"])
        self.assertFalse(self.e["runtime_factory_call_observed"])
        self.assertFalse(self.e["actual_sorteio_instance_confirmed"])
        self.assertTrue(self.e["objective6_remains_open"])
    def test_caller_bit_selects_argument_not_call(self):
        self.assertIn("both request bit-1 paths", self.e["caller"]["condition"])
        self.assertIn("[EBX+0Ch]", self.e["caller"]["condition"])
        self.assertIn("cache hit skips", self.e["lock_server"])
    def test_cfg_closed(self):
        self.assertFalse(self.e["factory_cfg"]["stops"])
        self.assertFalse(self.e["factory_cfg"]["budget_exhausted"])
if __name__ == "__main__":
    unittest.main()
