"""Offline checks for the reviewed, plan-only Sorteio configuration."""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
# Update only after reviewing triggers, permissions, checkout and all steps.
WORKFLOW_SHA256 = "68f44c54d7e548e813755ab3cb4ac9e3f9765d7e14322aaa7da8168467f97e3c"

EXPECTED = {
    "mode": ["AWS_ONLY", "CLOUD_ONLY", "FREE_ONLY", "PLAN_ONLY"],
    "repository": "alexoaraujo/sorteio",
    "base_branch": "decompiler",
    "aws.region": "us-east-2",
    "aws.toolkit_region": "us-east-1",
    "aws.profile": "peos-winre",
    "aws.experience": "new",
    "aws.auth": "PENDING",
    "aws.access": "READ_ONLY_REQUIRED",
    "aws.account_plan": "UNVERIFIED",
    "aws.deployment_enabled": False,
    "codex.aws_credentials": False,
    "codex.privacy": "private",
    "codex.network": "package_managers_only",
    "windows.runtime_original_authorized": False,
    "milestone05.semantic_promotion": False,
    "milestone05.dsx_total": 34,
    "milestone05.dsx_pending": 23,
    "milestone05.methodlinks_confirmed": False,
    "milestone05.istream_producer_confirmed": False,
    "milestone05.external_receiver_confirmed": False,
}


def unique_object(pairs):
    result = dict(pairs)
    if len(result) != len(pairs):
        raise ValueError("Duplicate policy key")
    return result


def validate(root):
    policy = json.loads((root / "decompiler/CODEX_CLOUD/policy.json").read_text(
        encoding="utf-8"), object_pairs_hook=unique_object)
    for field, expected in EXPECTED.items():
        value = policy
        for key in field.split("."):
            if not isinstance(value, dict) or key not in value:
                raise ValueError(f"Missing policy field: {field}")
            value = value[key]
        if type(value) is not type(expected) or value != expected:
            raise ValueError(f"Unexpected policy field: {field}")

    instructions = (root / "AGENTS.md").read_text(encoding="utf-8")
    if not all(mode in instructions for mode in EXPECTED["mode"]):
        raise ValueError("Missing project constraints in AGENTS.md")
    workflow = root / ".github/workflows/42-sorteio-codex-cloud.yml"
    data = workflow.read_bytes().replace(b"\r\n", b"\n")
    if hashlib.sha256(data).hexdigest() != WORKFLOW_SHA256:
        raise ValueError("Workflow 42 changed. Review before updating WORKFLOW_SHA256.")


if __name__ == "__main__":
    validate(ROOT)
    print("PASS: AWS_ONLY / CLOUD_ONLY / FREE_ONLY / PLAN_ONLY")
