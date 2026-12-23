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

## Shared COM receiver and HRESULT handling

The local dump also confirms one shared object-reference handoff before the three branches:

- `00489F5A`: load the existing object reference from `var_30`.
- `00489F5D`: push that reference.
- `00489F5E`: take the address of `var_19C`.
- `00489F65`: call `__vbaObjSetAddref`.

Each of the three Update callsites uses the same local receiver variable `var_19C` and the same vtable slot `+0ACh`:
- `0048B406` → HRESULT helper at `0048B435`.
- `0048C233` → HRESULT helper at `0048C262`.
- `0048CE64` → HRESULT helper at `0048CE93`.

Each path checks the result through `__vbaHresultCheckObj`. The ADO vtable map identifies slot `+0ACh` as `Recordset15.Update`. This establishes a common COM receiver reference across the mutually exclusive paths; it does not reveal or reconstruct the values assigned to `ULTIMO`.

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

## VB6 error-flow inventory (structural only)

A separate readback of the locally held 353,773-byte low-level `basSenhaMes.bas` dump (SHA-256 `92caed55e8045fa91b78a396617c31eb873f6d4ca52839caf03d56f2942a12be`) inventories procedure-level error helpers without extracting authorization values, Variant payloads, or credential-generation logic.

- Seven procedures are present in this source dump; all seven register `__vbaOnError` once and contain two `__vbaResume` call sites.
- The dump contains 79 `__vbaHresultCheckObj` call sites and one `__vbaEnd` call.
- In `Proc_8_0_489B40`, the two Resume call sites are `0048D0E0` and `0048D0F1`, preceded by immediate pushes `FFFFFFFE` and `FFFFFFFF` respectively.
- Two direct conditional branches in that procedure target the corresponding cleanup/error labels `0048D0D7` and `0048D0E8` (`0048CF47` and `0048CF54`).
- `procedure-error-flow.csv` records per-procedure counts and addresses; `error-flow-summary.json` records the source identity and structural totals.

These are control-flow/helper observations only. The runtime meaning of the Resume modes, error-state transitions, `On Error` target semantics, and COM failure behavior still require the missing VB6 runtime/exception-handler evidence. The report does not claim that all HRESULT failures are swallowed or that `On Error Resume Next` applies globally.

## Opaque result-to-Resume control-flow slice

The main procedure's static slice now records the call at `0048CF0D` to an intentionally opaque callee (`004D89D0`), the EAX-to-local storage chain (`var_1A0`, then `var_2D0`), and the subsequent branch selection. The comparisons against raw discriminators 3, 4, and 5 route to three distinct paths: the first reaches the existing Err-object handling block, while the latter two reach separate `__vbaResume` calls with raw pushed arguments `FFFFFFFE` and `FFFFFFFF`. The default branch reaches `__vbaExitProc` at `0048D0F7`.

This is control-flow provenance only. The callee's implementation, the meanings of the discriminators, the Resume modes, and any authorization-related behavior remain deliberately uninterpreted. The parser uses the local byte-identified dump; the dump itself is not committed.


## Shared VB6 exception-handler registration and IAT call slots

The low-level dump now records the registration operands, not just helper counts. All seven procedures begin with a push of the same pointer `0040C696h` (disassembler comment `__vbaExceptHandler`), at sites `00489B46`, `0048D1E6`, `0048D736`, `0048DDD6`, `0048F4B6`, `0048F856`, and `0048FEA6`. Each procedure then has one indirect `__vbaOnError` call through IAT slot `[004010F8h]`; the seven sites are `00489B8E`, `0048D22E`, `0048D77E`, `0048DE40`, `0048F4FE`, `0048F89E`, and `0048FEEE`.

Each procedure also has two indirect `__vbaResume` calls through the same IAT slot `[0040107Ch]`, for 14 Resume calls total. The evidence CSV now carries exception-handler registration sites and pointer, OnError IAT slot, and Resume IAT slots per procedure. The validator enforces one shared handler pointer and the two shared IAT slots across all seven procedures.

This is an address/operand inventory only. It does not establish the implementation or semantics of `0040C696`, decode the IAT targets, interpret Resume modes, or assign any authorization or Variant meaning. The local source dump remains outside the repository; CI validates the versioned evidence bundle rather than rerunning the source parser.


## Caller/callee structural inventory for Proc_8_4_48F4B0

A readback of the versioned recovered disassembly `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas` (Git blob `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`) identifies eight direct call references to `Proc_8_4_48F4B0` from the main procedure:

| Call site | Recovered address |
|---|---|
| 1 | `0048A7DB` |
| 2 | `0048A7FE` |
| 3 | `0048ADA9` |
| 4 | `0048B0AC` |
| 5 | `0048BBD6` |
| 6 | `0048BED9` |
| 7 | `0048C807` |
| 8 | `0048CB0A` |

The recovered callee body spans 244 instruction records. Its visible IAT helper-call inventory is: `__vbaOnError` (1), `__vbaVarDup` (1), `__vbaStrMove` (1), `__vbaVarMove` (1), `__vbaFreeStr` (1), `__vbaFreeVarList` (3), `__vbaStrCopy` (2), `__vbaFreeStrList` (2), `__vbaObjSet` (2), `__vbaHresultCheckObj` (2), `__vbaFreeObjList` (2), `__vbaResume` (2), `__vbaExitProc` (1), and `__vbaFreeVar` (1). This is a count of the explicitly annotated IAT helper calls in the recovered body, not a complete inventory of direct-call runtime helpers.

This is a static cross-reference and helper inventory only. It does not establish a semantic argument schema, the meaning of any input, or the output value. The eight call references and 244-instruction count are grounded in the versioned recovered disassembly; they are distinct from the locally held 353,773-byte raw dump used by the CFG audit above. No authorization values, computed strings, Variant payloads, or credentials are extracted or published.




## Call-site ABI shape for Proc_8_4_48F4B0

The eight direct calls from `Proc_8_0_489B40` to `Proc_8_4_48F4B0` have now been checked as a common stack shape. Each call is preceded by exactly three `LEA`/`PUSH` pairs, each pushing the address of a caller-local slot. The validator records the eight callsites and asserts the same three-address argument count at every site.

This is an ABI-shape result only. It does not decode the contents or Variant subtypes of those slots, assign argument semantics, or reconstruct any authorization-related transformation. The 244-instruction callee inventory remains a separate bounded readback.

## Shared Recordset receiver across Collect and Update

A second recovered-listing check now validates the receiver setup immediately before all 15 COM calls in `Proc_8_0_489B40`:

- 12/12 `Collect` calls use the same local receiver `var_19C` through vtable slot `+0100h`.
- 3/3 `Update` calls use that same local receiver through vtable slot `+00ACh`.
- At each site, the preceding instruction sequence loads the vtable pointer from the `var_19C` object reference and pushes that same reference as the COM `this` argument.
- Every one of the 15 calls is followed by an annotated `__vbaHresultCheckObj` call.
- The earlier handoff evidence records `var_30` → `var_19C` through `__vbaObjSetAddref` at `00489F65`.

This closes the static receiver-variable continuity question across the three mutually exclusive paths: Collect and Update do not switch to different recovered local receiver variables. It does not prove runtime COM identity beyond the recovered reference flow, identify the underlying database row, or reveal field/Variant payloads. The validator records each callsite, vtable slot, receiver-load/push sites, and HRESULT-check site in the CI artifact.

## Shared opaque-call control-flow pattern across all seven procedures

The recovered listing contains seven direct calls to the same still-unresolved target, `004D89D0`, one in each of the seven `Proc_8_*` procedures. The versioned validator now checks the repeated instruction skeleton at all seven sites without decoding the pushed string contents:

| Procedure entry | Call site | EAX result store | String cleanup |
|---:|---:|---:|---:|
| `00489B40` | `0048CF0D` | `0048CF12` | `0048CF22` |
| `0048D1E0` | `0048D4BF` | `0048D4C4` | `0048D4D4` |
| `0048D730` | `0048DB3E` | `0048DB43` | `0048DB53` |
| `0048DDD0` | `0048F158` | `0048F15D` | `0048F173` |
| `0048F4B0` | `0048F5DE` | `0048F5E3` | `0048F5F3` |
| `0048F850` | `0048FC10` | `0048FC15` | `0048FC25` |
| `0048FEA0` | `0049005B` | `00490060` | `00490070` |

All seven sites have the same bounded shape: two stack-pushed local string addresses precede the call; EAX is stored immediately afterward; `__vbaFreeStrList` is then called with count 2; and the subsequent control-flow tests use the same raw discriminator sequence 3, 4, 5. Branch destinations and default jumps are retained per procedure in the validator output.


### Cross-procedure Resume-path isolation

The validator also builds a bounded direct CFG for each recovered procedure and checks reachability from the discriminator-4 and discriminator-5 branch targets to the two recorded Resume callsites. In all seven procedures, discriminator 4 reaches only the Resume site preceded by `FFFFFFFE`; discriminator 5 reaches only the Resume site preceded by `FFFFFFFF`.

| Procedure entry | Discriminator 4 target | Resume `FFFFFFFE` | Discriminator 5 target | Resume `FFFFFFFF` |
|---:|---:|---:|---:|---:|
| `00489B40` | `0048D0D7` | `0048D0E0` | `0048D0E8` | `0048D0F1` |
| `0048D1E0` | `0048D67A` | `0048D683` | `0048D68B` | `0048D694` |
| `0048D730` | `0048DCF9` | `0048DD02` | `0048DD0A` | `0048DD13` |
| `0048DDD0` | `0048F34C` | `0048F355` | `0048F35D` | `0048F366` |
| `0048F4B0` | `0048F790` | `0048F799` | `0048F7A1` | `0048F7AA` |
| `0048F850` | `0048FDD7` | `0048FDE0` | `0048FDE8` | `0048FDF1` |
| `0048FEA0` | `0049020D` | `00490216` | `0049021E` | `00490227` |

The test asserts all four reachability outcomes per procedure: 4→`FFFFFFFE` true, 4→`FFFFFFFF` false, 5→`FFFFFFFE` false, and 5→`FFFFFFFF` true. This establishes separate direct-CFG paths to the two Resume callsites; it does not interpret the runtime meaning of either argument or claim complete VB6 exception equivalence.

This proves repeated call-site structure only. It does not identify the implementation at `004D89D0`, reveal the string contents, explain the discriminators, or reconstruct monthly authorization/credential logic. The low-level dump remains uncommitted and is not required by CI.

A legacy recovered listing (`Sorteio_reconstruido_REV32_AQ.bas`) also emits the pseudo-name `Proc_004D89D0` at many unrelated callsites, and a REV33 note uses that label in a server-date fallback discussion. That historical label is not a validated symbol or ABI contract for the seven calls above. Until the target's function boundary and call ABI are independently proven against the matching PE bytes, its implementation and semantic identity remain unresolved; do not transfer the older date-helper interpretation to these callsites.

CI validation: `validate_error_flow_evidence.py` now also parses the committed recovered listing and asserts the eight direct callsite addresses, the 244-instruction callee boundary, and the exact annotated IAT helper-call counts. Run `51399370912` passed on commit `551c8811a4409323376546225657921c57b8bc45`. The check is encoding-tolerant for the recovered Windows-1252 listing. It validates the versioned recovered listing only; it does not reanalyze the original binary or rerun the parser against the uncommitted raw dump.


## Recovered module-index cross-reference for opaque target 004D89D0

A read-only lookup in the versioned recovered listing `Sorteio/decompile/Sorteio.txt` (blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`) places the entry `Proc_16_0_4D89D0` under the recovered object heading `modVBGuard`; the next listed entry is `Proc_16_1_4D9580`. This is a useful index-level cross-reference and narrows the symbol lookup for future byte-level review.

It is **not** proof that `004D9580` is the machine-code end boundary of `004D89D0`, nor does it validate the seven callsites' stack contract, argument meanings, return semantics, or relationship to any historical pseudo-name. The listing's module and procedure labels are decompiler metadata. No semantic interpretation is transferred to the seven calls from this index entry.

Next safe check: compare the exact PE image identity and section mapping, then independently validate the entry prologue and control-flow boundary from the matching executable bytes. Until that evidence is available, the seven calls remain opaque and no authorization/credential transformation is reconstructed.
