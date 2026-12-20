# REA + Ghidra readback — frmSenhaMes cross-audit

Date: 2026-12-20  
Workflow: `REA-Sorteio-SenhaMes-Ghidra.yml`  
Run: [50664494123](https://github.com/alexoaraujo/sorteio/actions/runs/50664494123)  
Artifact: `rea-ghidra-senhames-50664494123`  
Input commit: `008a8d1bcb54b883b34b41954118f1f0d6471521`

## Reproducibility and integrity

- REA CLI: `rea-agents@7.1.0`.
- Ghidra: `12.2_PUBLIC`, downloaded with SHA-256 verification.
- PE: x86, image base `0x400000`, file size 909,312 bytes.
- Source SHA-256 before and after analysis: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- The workflow copied the PE to the runner temporary directory and verified the copy with `cmp`; the source identity hash is unchanged.
- Ghidra auto-analysis, targeted reference script, REA overview, and artifact upload all completed successfully.
- REA overview reports 5 memory segments, 317 defined procedures and 2,443 defined strings. Its own coverage field says discovery coverage is unknown; these are inventory counts, not proof of completeness.

## Function recognition

The targeted Ghidra program database recognized all six requested procedure entries:

| VA | Previous label used for targeting | Ghidra function | Body range |
|---|---|---|---|
| `00489B40` | `basSenhaMes.Proc_8_0` | `FUN_00489b40` | `00489B40–0048D1BF` |
| `0048D730` | `basSenhaMes.Proc_8_2` | `FUN_0048d730` | `0048D730–0048DDCC` |
| `0048DDD0` | `basSenhaMes.Proc_8_3` | `FUN_0048ddd0` | `0048DDD0–0048F4A3` |
| `004902C0` | `frmSenhaMes.cmdOK_Click` | `FUN_004902c0` | `004902C0–004906D3` |
| `00490700` | `frmSenhaMes.Form_Load` | `FUN_00490700` | `00490700–00490A82` |
| `00490AB0` | `frmSenhaMes.Proc_9_2` | `FUN_00490ab0` | `00490AB0–00490B98` |

The two data targets `004DC180` and `004DCB20` are not functions, as expected.

## Cross-reference findings

### Confirmed direct references

- `Proc_8_0` → `Proc_8_2`: call references at `0048A9D9`, `0048B806`, and `0048C437`. This independently corroborates the earlier PE-map/CSV findings.
- `Proc_8_2` → `Proc_8_3`: call reference at `0048D794`.
- Additional incoming call reference to `Proc_8_0`: `004AD7B5`, from Ghidra function `FUN_004acc40`. This caller was not in the previously documented three-procedure local call graph and should be added as an external dependency edge, without assigning business meaning to it.
- The Ghidra incoming reference to `frmSenhaMes.cmdOK_Click` at `0040D88A` is classified by the reference manager as `UNCONDITIONAL_CALL`, while the source instruction mnemonic is `JMP`. Treat it as an anomalous candidate/thunk edge requiring instruction-level review, not as a confirmed ordinary call.

### Global `004DC180`

The three Ghidra references exactly match the earlier static data-flow finding:

| VA | Containing function | Reference |
|---|---|---|
| `004903C2` | `FUN_004902c0` | data reference |
| `0048D7E2` | `FUN_0048d730` | data reference |
| `0048D9B3` | `FUN_0048d730` | read reference |

This corroborates the static edge `frmSenhaMes.cmdOK_Click → 004DC180 → basSenhaMes.Proc_8_2`. No interpretation of the opaque procedure's internal behavior is made.

### Global `004DCB20`

Ghidra identifies references to this global from multiple procedures outside `frmSenhaMes`, including the functions at `0047D3E0`, `00483880`, `00494A40`, `004ACC40`, `004B4F50`, `004B6F90`, `004CD2C0`, `004CDC20`, `004D89D0`, `004D96F0`, `004D9B60`, `004DA2B0`, and `004DA630`. The `frmSenhaMes.cmdOK_Click` function also references it. This establishes a broader shared-global reference cluster, not the identity or semantic contract of the COM object. The `VBGlobal+0x10` method identification remains unconfirmed.

## Interpretation limits

- This report is a static reference inventory, not a decompilation of credential routines.
- Ghidra function names are auto-generated placeholders; prior VB procedure labels are address annotations supplied to the script.
- Ghidra's reference manager may classify unusual control-flow edges as call references; the `0040D88A` JMP discrepancy is explicitly unresolved.
- The global reference cluster does not establish object ownership, construction order, or method semantics.
- REA inventory coverage is reported as unknown. A missing reference in this output does not prove absence in the PE.
- No runtime execution, authentication attempt, database query, or credential derivation was performed.
- No `_TabCod.ULTIMO` value was read or exported.
- The original executable and database were not modified.

## Artifact contents

- `readback/functions.tsv`: six target function recognition records.
- `readback/references.tsv`: address-only references and call/jump inventory.
- `rea-overview.json`: normalized PE inventory and coverage limitations.
- `ghidra.log`: headless analysis log.
- `source-sha256.txt` / `source-sha256-after.txt`: source integrity evidence.
