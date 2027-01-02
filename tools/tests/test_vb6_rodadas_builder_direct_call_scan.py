import unittest
from tools.vb6_rodadas_builder_direct_call_scan import EXPECTED_SHA
class RodadasBuilderDirectCallScanTests(unittest.TestCase):
 def test_expected_binary_hash_is_pinned(self):
  self.assertEqual(len(EXPECTED_SHA),64)
 def test_expected_pe32_sha256_prefix(self):
  self.assertTrue(EXPECTED_SHA.startswith('73cede2c98e0'))
if __name__=='__main__':unittest.main()
