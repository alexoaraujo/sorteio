import unittest

from sorteio_frame_4d0750.inicia_round_contract import (
    CONTINUE_INTERRUPTED_SALE,
    START_NEW_ROUND,
    INITIAL_BYREF_OUTPUT,
    EXPLICIT_FAILURE_BYREF_OUTPUT,
    SLOT_7C0_FALSE_EARLY_EXIT_OUTPUT,
    should_enter_existing_round_path,
    should_call_sp_nova_rodada,
)


class IniciaRoundContractTests(unittest.TestCase):
    def test_observed_byref_output_values(self):
        self.assertEqual(INITIAL_BYREF_OUTPUT, -1)
        self.assertEqual(EXPLICIT_FAILURE_BYREF_OUTPUT, 0)
        self.assertEqual(SLOT_7C0_FALSE_EARLY_EXIT_OUTPUT, -1)

    def test_dialog_arguments_are_signed_words(self):
        self.assertEqual(CONTINUE_INTERRUPTED_SALE, -1)
        self.assertEqual(START_NEW_ROUND, 0)

    def test_zero_arg_c_and_same_round_enters_existing_round_path(self):
        self.assertTrue(should_enter_existing_round_path(0, 42, 42))

    def test_minus_one_arg_c_suppresses_existing_round_path(self):
        self.assertFalse(should_enter_existing_round_path(-1, 42, 42))

    def test_different_round_id_suppresses_existing_round_path(self):
        self.assertFalse(should_enter_existing_round_path(0, 42, 43))
        self.assertFalse(should_enter_existing_round_path(-1, 42, 43))

    def test_word_bitwise_not_semantics_for_other_values(self):
        # Not is a 16-bit bitwise operation, not logical negation.
        self.assertTrue(should_enter_existing_round_path(1, 42, 42))
        self.assertTrue(should_enter_existing_round_path(-32768, 42, 42))
        self.assertTrue(should_enter_existing_round_path(32767, 42, 42))

    def test_sp_nova_rodada_gate(self):
        self.assertTrue(should_call_sp_nova_rodada(0, True))
        self.assertFalse(should_call_sp_nova_rodada(0, False))
        self.assertFalse(should_call_sp_nova_rodada(-1, True))
        self.assertFalse(should_call_sp_nova_rodada(1, True))

    def test_sp_nova_rodada_gate_rejects_invalid_inputs(self):
        with self.assertRaises(TypeError):
            should_call_sp_nova_rodada(True, True)
        with self.assertRaises(TypeError):
            should_call_sp_nova_rodada(0, 1)

    def test_rejects_non_word_input(self):
        with self.assertRaises(TypeError):
            should_enter_existing_round_path(True, 42, 42)
        with self.assertRaises(ValueError):
            should_enter_existing_round_path(32768, 42, 42)

    def test_rejects_round_ids_outside_signed_sql_int(self):
        for value in (-(2**31) - 1, 2**31):
            with self.subTest(value=value), self.assertRaises(ValueError):
                should_enter_existing_round_path(0, value, 42)
            with self.subTest(value=value), self.assertRaises(ValueError):
                should_enter_existing_round_path(0, 42, value)


if __name__ == "__main__":
    unittest.main()
