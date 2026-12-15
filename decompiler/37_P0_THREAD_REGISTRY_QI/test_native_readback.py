import copy
import unittest
from validate_native_readback import load_inputs, verify

class NativeReadbackTests(unittest.TestCase):
    def test_original(self):
        self.assertEqual(verify(*load_inputs())["first_unclosed"], 6)

    def test_reject_false_promotion(self):
        for index, field, value in ((0, "actual_sorteio_instance_confirmed", True),
                                    (1, "runtime_receiver_confirmed", True),
                                    (2, "first_unclosed", 7)):
            with self.subTest(index=index, field=field):
                items = copy.deepcopy(load_inputs())
                target = items[index]["native"] if index == 0 else items[index]
                target[field] = value
                with self.assertRaises(ValueError):
                    verify(*items)

    def test_allow_objective7_partial_without_advancing_8(self):
        items = copy.deepcopy(load_inputs())
        items[2]["ordered_objectives"]["7"] = "PARTIAL_STATIC_FACTORY_BINDING_RUNTIME_SERVER_UNPROVEN"
        self.assertEqual(verify(*items)["first_unclosed"], 6)
        items[2]["ordered_objectives"]["8"] = "PARTIAL"
        with self.assertRaises(ValueError):
            verify(*items)

    def test_reject_wrong_slot(self):
        items = copy.deepcopy(load_inputs())
        items[0]["native"]["aggregated"]["interfaces"]["IPersistStorage"]["slot_rvas"][6] = "00000000"
        with self.assertRaises(ValueError):
            verify(*items)

    def test_reject_duplicate_cross_qi(self):
        items = copy.deepcopy(load_inputs())
        rows = items[0]["native"]["nonaggregated"]["cross_qi"]
        rows[-1] = rows[0]
        with self.assertRaises(ValueError):
            verify(*items)

    def test_reject_digest_drift(self):
        items = copy.deepcopy(load_inputs())
        items[0]["source"]["artifact_published_sha256"] = "0" * 64
        with self.assertRaises(ValueError):
            verify(*items)

if __name__ == "__main__":
    unittest.main()
