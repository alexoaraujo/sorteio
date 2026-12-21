import unittest

from python_qt.ado_contracts import (
    Direction,
    ParameterSpec,
    SP_SORTEIO_PARAMETERS,
    validate_parameter_contract,
)


class AdoContractTests(unittest.TestCase):
    def test_sp_sorteio_has_three_inputs_and_four_outputs(self):
        inputs = [p for p in SP_SORTEIO_PARAMETERS if p.direction is Direction.INPUT]
        outputs = [p for p in SP_SORTEIO_PARAMETERS if p.direction is Direction.OUTPUT]
        self.assertEqual(len(inputs), 3)
        self.assertEqual(len(outputs), 4)

    def test_cartela_output_size(self):
        cartela = next(p for p in SP_SORTEIO_PARAMETERS if p.name == "Cartela")
        self.assertEqual((cartela.ado_type, cartela.size), ("adVarChar", 255))

    def test_contract_rejects_order_or_type_drift(self):
        validate_parameter_contract(SP_SORTEIO_PARAMETERS)
        altered = list(SP_SORTEIO_PARAMETERS)
        altered[0] = ParameterSpec("ID_Rodada", "adSmallInt", Direction.INPUT)
        with self.assertRaises(ValueError):
            validate_parameter_contract(tuple(altered))


if __name__ == "__main__":
    unittest.main()
