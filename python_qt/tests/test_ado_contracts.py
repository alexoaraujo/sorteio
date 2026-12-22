import unittest
from dataclasses import replace

from python_qt.ado_contracts import Direction, ParameterSpec, SP_SORTEIO_PARAMETERS, validate_parameter_contract


class AdoContractTests(unittest.TestCase):
    def test_contract_has_three_inputs_and_four_outputs(self):
        self.assertEqual(sum(p.direction is Direction.INPUT for p in SP_SORTEIO_PARAMETERS), 3)
        self.assertEqual(sum(p.direction is Direction.OUTPUT for p in SP_SORTEIO_PARAMETERS), 4)

    def test_cartela_output_size_is_255(self):
        cartela = next(p for p in SP_SORTEIO_PARAMETERS if p.name == "Cartela")
        self.assertEqual((cartela.ado_type, cartela.size), ("adVarChar", 255))

    def test_fl_cancelar_keeps_observed_type_and_variant_note(self):
        cancel = next(p for p in SP_SORTEIO_PARAMETERS if p.name == "Fl_Cancelar")
        self.assertEqual(cancel.ado_type, "adInteger")
        self.assertIn("Variant Boolean", cancel.note)

    def test_exact_signature_passes_and_changed_order_fails(self):
        validate_parameter_contract(SP_SORTEIO_PARAMETERS)
        with self.assertRaises(ValueError):
            validate_parameter_contract(tuple(reversed(SP_SORTEIO_PARAMETERS)))

    def test_type_drift_fails(self):
        changed = list(SP_SORTEIO_PARAMETERS)
        changed[0] = replace(changed[0], ado_type="adBigInt")
        with self.assertRaises(ValueError):
            validate_parameter_contract(tuple(changed))


if __name__ == "__main__":
    unittest.main()
