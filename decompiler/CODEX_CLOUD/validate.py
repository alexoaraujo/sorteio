"""Validate project constraints; no network or cloud operations."""
import json
from pathlib import Path
root = Path(__file__).resolve().parents[2]
p = json.loads((root / "decompiler/CODEX_CLOUD/policy.json").read_text())
assert p["mode"] == ["AWS_ONLY", "CLOUD_ONLY", "FREE_ONLY", "PLAN_ONLY"]
assert p["aws"]["region"] == "us-east-2" and p["aws"]["toolkit_region"] == "us-east-1"
assert p["aws"]["profile"] == "peos-winre" and p["aws"]["auth"] == "PENDING"
assert not p["aws"]["deployment_enabled"] and not p["codex"]["aws_credentials"]
assert not p["windows"]["runtime_original_authorized"]
assert not p["milestone05"]["semantic_promotion"]
assert p["milestone05"]["dsx_pending"] == 23
assert "AWS_ONLY" in (root / "AGENTS.md").read_text()
w = (root / ".github/workflows/42-sorteio-codex-cloud.yml").read_text()
for forbidden in ("id-token: write", "configure-aws-credentials", "secrets.", "terraform apply", "packer build", "pull_request_target"):
    assert forbidden not in w.lower(), forbidden
assert "contents: read" in w and "persist-credentials: false" in w
print("PASS: AWS_ONLY / CLOUD_ONLY / FREE_ONLY / PLAN_ONLY")
