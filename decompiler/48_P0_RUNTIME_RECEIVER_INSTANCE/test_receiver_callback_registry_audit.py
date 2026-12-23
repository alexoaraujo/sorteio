import unittest

import receiver_callback_registry_audit as audit


class CallbackRegistryAuditTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.result = audit.run_audit()

    def test_source_identity_and_byte_locks(self):
        self.assertEqual(self.result["status"], "PASS_STATIC_REGISTRY_TUPLE_READBACK")
        self.assertEqual(self.result["source"]["size"], 1_386_496)
        self.assertEqual(len(self.result["byte_locks"]), len(audit.BYTE_LOCKS))

    def test_registration_tuple_fields(self):
        registration = self.result["registration_candidate"]
        self.assertEqual(registration["table_va"], "6610EC40")
        self.assertEqual(registration["tuple_1"], ["00000040", "66068653", "[EBP-4]"])
        self.assertEqual(registration["tuple_2"], ["00000040", "66068685", "[EBP-4]"])
        self.assertFalse(registration["containing_function_owner_cfg_anchored"])

    def test_helper_call_graph(self):
        self.assertEqual(
            self.result["validated_rel32_call_targets"]["66004AE2"], "66004B13"
        )
        self.assertEqual(
            self.result["validated_rel32_call_targets"]["66004AF1"], "66004B30"
        )
        self.assertEqual(
            self.result["validated_rel32_call_targets"]["66004B02"], "66004BA4"
        )

    def test_receiver_identity_and_callback_invocation_remain_unproven(self):
        self.assertFalse(self.result["callback_invocation_confirmed"])
        self.assertFalse(self.result["receiver_identity_confirmed"])
        self.assertFalse(self.result["semantic_equivalence"])


if __name__ == "__main__":
    unittest.main()
