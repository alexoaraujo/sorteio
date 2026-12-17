import unittest

from cripto_compat import (
    cripto_alteraconfig,
    cripto_bassenhames,
    cripto_rotinas,
    transform,
)


class CriptoCompatibilityTests(unittest.TestCase):
    def test_ascii_implementations_share_xor_core(self):
        sample = "SORTEIO-123"
        a = cripto_alteraconfig(sample)
        b = cripto_bassenhames(sample)
        c = cripto_rotinas(sample)
        self.assertEqual(a, b)
        self.assertEqual(a, c)
        self.assertEqual(cripto_alteraconfig(a), sample)

    def test_cp1252_accents_round_trip(self):
        sample = "Ação, prêmio, São Paulo"
        encrypted = cripto_alteraconfig(sample, encoding="cp1252")
        self.assertEqual(cripto_alteraconfig(encrypted, encoding="cp1252"), sample)
        self.assertEqual(cripto_bassenhames(sample), encrypted)

    def test_cp1252_undefined_slots_round_trip(self):
        for sample in ("Â", "Î", "Ì", "Ó", "Þ"):
            with self.subTest(sample=sample):
                encrypted = cripto_alteraconfig(sample, encoding="cp1252")
                self.assertEqual(cripto_alteraconfig(encrypted, encoding="cp1252"), sample)

    def test_hex_input_and_output(self):
        plain_hex = "414243"
        encrypted_hex = cripto_rotinas(
            plain_hex, hex_input=True, hex_output=True
        )
        restored_hex = cripto_rotinas(
            encrypted_hex, hex_input=True, hex_output=True
        )
        self.assertEqual(restored_hex, plain_hex)
        self.assertEqual(
            transform(plain_hex, input_format="hex", output_format="hex"),
            encrypted_hex,
        )

    def test_rotinas_flags_off_match_simple_xor(self):
        sample = "senha123"
        self.assertEqual(
            cripto_rotinas(sample, hex_input=False, hex_output=False),
            cripto_alteraconfig(sample),
        )

    def test_multibyte_codepage_is_rejected(self):
        with self.assertRaises(ValueError):
            cripto_alteraconfig("漢", encoding="cp932")

    def test_invalid_hex_is_rejected(self):
        with self.assertRaises(ValueError):
            cripto_rotinas("0XZ1", hex_input=True)


if __name__ == "__main__":
    unittest.main()
