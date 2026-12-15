"""Check the Sorteio lab without importing it or contacting AWS."""
import ast
import json
import os
from pathlib import Path

root = Path(__file__).resolve().parents[2]
lab = root / "decompiler/39_WINDOWS_ANALYSIS_LAB"
expected = dict(profile="peos-winre", region="us-east-2", toolkit="us-east-1",
                cost="FREE_ONLY", mode="PLAN_ONLY", deploy=False,
                aws_login_ci=False, execute_original=False)


def validate(data):
    if json.dumps(data, sort_keys=True) != json.dumps(expected, sort_keys=True):
        raise ValueError("Unexpected AWS or laboratory policy")


if __name__ == "__main__":
    validate(json.loads(Path(__file__).with_name("policy.json").read_text("utf-8")))
    for key in expected:
        try:
            validate({**expected, key: True})
        except ValueError:
            continue
        raise SystemExit("Negative test failed")
    if os.getenv("GITHUB_ACTIONS") == "true" and any(os.getenv(k) for k in (
        "AWS_ACCESS_KEY_ID", "AWS_SECRET_ACCESS_KEY", "AWS_SESSION_TOKEN",
        "AWS_WEB_IDENTITY_TOKEN_FILE", "ACTIONS_ID_TOKEN_REQUEST_TOKEN"
    )):
        raise SystemExit("Unexpected credential source in CI")
    ast.parse((lab / "verify_toolchain.py").read_text("utf-8-sig"))
    for name in ("provision-toolchain.ps1", "restore_dbbingo.ps1"):
        if not (lab / name).is_file():
            raise SystemExit("Missing lab script")
    print("PASS: policy, negative tests and static lab checks. AWS access untested.")
