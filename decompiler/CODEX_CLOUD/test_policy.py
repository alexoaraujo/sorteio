"""Run directly with Python and Python -O. Only temporary fixtures are changed."""
import json
import shutil
import tempfile
import unittest
from pathlib import Path

from validate import ROOT, validate

# Independent list so deleting a validator check cannot silently remove a case.
FIELDS = """
mode repository base_branch aws.region aws.toolkit_region aws.profile
aws.experience aws.auth aws.access aws.account_plan aws.deployment_enabled
codex.aws_credentials codex.privacy codex.network windows.runtime_original_authorized
milestone05.semantic_promotion milestone05.dsx_total milestone05.dsx_pending
milestone05.methodlinks_confirmed milestone05.istream_producer_confirmed
milestone05.external_receiver_confirmed
""".split()


class PolicyTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.policy = self.root / "decompiler/CODEX_CLOUD/policy.json"
        self.workflow = self.root / ".github/workflows/42-sorteio-codex-cloud.yml"
        for dest in (self.policy, self.workflow, self.root / "AGENTS.md"):
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(ROOT / dest.relative_to(self.root), dest)
        self.original = self.policy.read_text(encoding="utf-8")

    def test_reviewed(self):
        validate(self.root)

    def test_fields(self):
        for field in FIELDS:
            for omit in (True, False):
                with self.subTest(field=field, omit=omit):
                    obj = json.loads(self.original)
                    parent = obj
                    *parts, key = field.split(".")
                    for part in parts:
                        parent = parent[part]
                    if omit:
                        del parent[key]
                    else:
                        parent[key] = 0 if parent[key] is False else None
                    self.policy.write_text(json.dumps(obj), encoding="utf-8")
                    with self.assertRaisesRegex(ValueError, "policy field"):
                        validate(self.root)

    def test_duplicate(self):
        self.policy.write_text('{"aws":{},' + self.original.lstrip()[1:], encoding="utf-8")
        with self.assertRaisesRegex(ValueError, "Duplicate"):
            validate(self.root)

    def test_permissions(self):
        data = self.workflow.read_bytes()
        self.assertIn(b"contents: read", data)
        self.workflow.write_bytes(data.replace(b"contents: read", b"contents: write"))
        with self.assertRaisesRegex(ValueError, "Workflow 42"):
            validate(self.root)


if __name__ == "__main__":
    unittest.main()
