import unittest

import receiver_hash_table_owner_audit as audit


class HashTableOwnerArrayAuditTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.result = audit.run_audit()

    def test_source_identity(self):
        self.assertEqual(
            self.result["status"], "PASS_STATIC_HASH_TABLE_OWNER_AND_ARRAY_PROVENANCE"
        )
        self.assertEqual(self.result["source"]["size"], 1_386_496)

    def test_primary_initializer_owner_and_loop(self):
        primary = self.result["primary_initializer_66004933"]
        self.assertEqual(primary["direct_caller"], "66003D53")
        self.assertEqual(primary["loop"]["first_index"], 16)
        self.assertEqual(primary["loop"]["tuple_offset_first"], "0x40")
        self.assertIn("660049C5", primary["owner_cfg"]["instructions"])
        self.assertIn("660049D8", primary["owner_cfg"]["instructions"])

    def test_parallel_callback_entry_arrays(self):
        arrays = self.result["primary_initializer_66004933"][
            "returned_node_pointer_arrays"
        ]
        self.assertIn("66068653", arrays["6610EC50"])
        self.assertIn("66068685", arrays["6610EC58"])
        self.assertEqual(arrays["6610EC54"], "count")

    def test_secondary_initializer_owner(self):
        secondary = self.result["secondary_initializer_66009AF7"]
        self.assertEqual(secondary["direct_caller"], "66009A1D")
        self.assertIn("66009B67", secondary["owner_cfg"]["instructions"])
        self.assertIn("66009B95", secondary["owner_cfg"]["instructions"])

    def test_hash_descriptor_schema(self):
        descriptor = self.result["hash_table"]
        self.assertEqual(descriptor["descriptor_header_hex"], "210e010404042a00c6990166")
        self.assertEqual(descriptor["key_field_offsets"], [0x21, 0x0E, 0x01])
        self.assertEqual(descriptor["key_field_widths"], [4, 4, 4])

    def test_shared_array_copy_callers(self):
        callers = set(self.result["array_copy_and_cleanup"]["copy_helper_callers"])
        self.assertTrue({"6605A060", "6605A34C", "66009D59"}.issubset(callers))

    def test_no_unproven_semantics_are_promoted(self):
        self.assertFalse(self.result["callback_invocation_confirmed"])
        self.assertFalse(self.result["same_instance_identity_confirmed"])
        self.assertFalse(self.result["semantic_equivalence"])


if __name__ == "__main__":
    unittest.main()
