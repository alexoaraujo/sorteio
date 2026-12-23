# basSenhaMes — structural Update-path CFG readback

Date: 2026-12-23  
Branch: `work/bassenhames-update-cfg-20261223`  
Parser: `bassenhames_cfg_audit.py`

## Source custody

The audit used the locally held low-level disassembly dump of `basSenhaMes`; the dump is deliberately not committed to this repository.

- Local source size: 353,773 bytes.
- SHA-256: `92caed55e8045fa91b78a396617c31eb873f6d4ca52839caf03d56f2942a12be`.
- Lines: 6,277.
- Instruction records: 6,256.
- Target procedure: `Proc_8_0_489B40`, range `00489B40` to `0048D1E0` (end exclusive).
- Procedure instruction records: 3,329; reachable instruction addresses in the direct CFG: 3,139; direct conditional/unconditional branches: 151.

The parser reads instruction addresses, byte lengths, mnemonics, and direct branch targets only. It does not extract arithmetic operands, computed strings, Variant payloads, authorization values, or credentials. It does not execute VB6 code or COM.

## Twelve Collect calls and three Update paths

All twelve recorded Collect callsites are present as CALL instructions and reachable from the procedure entry. Within each group, the four Collect calls are sequentially reachable, and the final Collect reaches its corresponding Update call.

| Path | Collect callsites | Update call |
|---|---|---|
| A | `0048AA91`, `0048ACF2`, `0048AFDC`, `0048B2DF` | `0048B406` |
| B | `0048B8BE`, `0048BB1F`, `0048BE09`, `0048C10C` | `0048C233` |
| C | `0048C4EF`, `0048C750`, `0048CA3A`, `0048CD3D` | `0048CE64` |

## Mutually exclusive control-flow paths

The CFG confirms that all three Update callsites are reachable from the procedure entry, but no Update call can reach either of the other two Update calls after its return. The three paths are therefore mutually exclusive within this procedure's direct CFG.

The shortest entry-to-Update paths show these branch outcomes:

| Update | `0048A9C8: jz 0048B45F` | `0048B7F5: jz 0048C28C` | `0048C426: jz 0048CEBA` |
|---|---|---|---|
| `0048B406` | Fallthrough | Not reached | Not reached |
| `0048C233` | Taken | Fallthrough | Not reached |
| `0048CE64` | Taken | Taken | Fallthrough |

The branch outcomes are structural path facts only; the parser does not infer the business meaning of the tested conditions.

## Result

- All 12 Collect callsites: present, reachable, grouped in three sequential chains.
- All 3 Update callsites: present and reachable.
- Cross-group Collect reachability: none.
- Pairwise Update reachability after return: none.
- Parser result: `PASS_BASSENHAMES_UPDATE_PATH_CFG`.

This resolves the earlier open question about whether the three Update sites can execute sequentially in one invocation: they cannot, according to the recovered direct CFG.

## Limits and next work

This does not reconstruct the value written to `ULTIMO`, the monthly authorization algorithm, or any credential. It does not establish the semantic meaning of the branch conditions or prove application-level equivalence.

Next safe structural work:
1. Map the `On Error`/exception-handler edges and determine which failures can bypass an Update.
2. Confirm the Recordset object identity at each Collect/Update path without decoding Variant payloads.
3. Map the caller and type-coercion contract for `Proc_8_4_48F4B0` without calculating or publishing authorization strings.
