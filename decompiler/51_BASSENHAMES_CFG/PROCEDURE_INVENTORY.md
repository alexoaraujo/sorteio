# basSenhaMes — recovered procedure inventory

Date: 2026-12-23
Source listing: `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`
Source blob: `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`
Recovered listing: 6,278 lines; 215,693 characters.
Local low-level dump identity used by the CFG audit: 353,773 bytes, SHA-256 `92caed55e8045fa91b78a396617c31eb873f6d4ca52839caf03d56f2942a12be`.

## Procedure inventory

The recovered object index lists seven procedures under `basSenhaMes`. Their exact listing boundaries are:

| Procedure | Entry address | Listing lines | Records/size status |
|---|---:|---:|---|
| `Proc_8_0_489B40` | `00489B40` | 2–3332 | 3,329 instruction records; detailed CFG evidence exists |
| `Proc_8_1_48D1E0` | `0048D1E0` | 3334–3679 | boundary recovered; semantic inventory pending |
| `Proc_8_2_48D730` | `0048D730` | 3681–4079 | boundary recovered; semantic inventory pending |
| `Proc_8_3_48DDD0` | `0048DDD0` | 4081–5358 | boundary recovered; semantic inventory pending |
| `Proc_8_4_48F4B0` | `0048F4B0` | 5360–5605 | 244 instruction records; caller/ABI shape inventory exists |
| `Proc_8_5_48F850` | `0048F850` | 5607–6002 | boundary recovered; semantic inventory pending |
| `Proc_8_6_48FEA0` | `0048FEA0` | 6004–6277 | boundary recovered; semantic inventory pending |

These are listing boundaries, not proof of source-level names, semantic purpose, or full machine-code function boundaries.

## Adjacent user-interface object

The recovered module index separately lists object `frmSenhaMes` with:
- `Form_Load` at `00490700`
- `cmdOK_Click` at `004902C0`
- `Proc_9_2_490AB0` at `00490AB0`

This establishes that the monthly-password UI is a separate object from the seven procedures in `basSenhaMes`. It does not, by itself, establish the exact call sequence or data contract between the form and module. Those relationships require explicit call-reference evidence.

## Confirmed structural facts for the main procedure

For `Proc_8_0_489B40`, existing evidence records:
- 12 `Collect` calls grouped into three sequential chains.
- Three mutually exclusive `Recordset15.Update` callsites: `0048B406`, `0048C233`, and `0048CE64`.
- All 15 calls use the same recovered receiver local `var_19C`; `Collect` uses vtable slot `+0100h`, and `Update` uses `+00ACh`.
- The receiver local is populated through a `var_30` → `var_19C` `__vbaObjSetAddref` handoff at `00489F65`.
- Each COM call is followed by an annotated `__vbaHresultCheckObj` call.
- Eight direct calls to `Proc_8_4_48F4B0`; each passes three caller-local slot addresses using three LEA/PUSH pairs.
- Seven procedures share the recorded error-helper pattern: one `__vbaOnError` registration and two `__vbaResume` callsites each. Aggregate listing counts include 79 `__vbaHresultCheckObj` and one `__vbaEnd`.
- Seven procedures call the still-opaque target `004D89D0), with the repeated two-string-address call skeleton and subsequent raw discriminators 3, 4, and 5.

These facts are structural. They do not disclose field values, Variant payloads, credential strings, or the meaning of the opaque call and discriminators.

## Reconstruction requirements for the new system

Implement the module as an explicit application service, keeping the old VB6/COM mechanics out of the new domain model:

1. Define a typed request/response contract for the monthly-access workflow.
2. Keep authorization as an external, authorized provider contract; do not recreate or bypass the legacy credential algorithm.
3. Model persistence operations with explicit transaction boundaries and concurrency behavior. Confirm the legacy data contract before selecting schema or write semantics.
4. Preserve observable UI states and error outcomes only when supported by evidence or approved product requirements.
5. Add tests for valid/invalid provider responses, persistence failures, retries, duplicate requests, concurrency, and recovery using synthetic fixtures.
6. Record a traceability link from each legacy procedure and call path to its new service method and tests.

## Remaining evidence gaps

- Full semantic purpose, parameters, local types, and return contract for all seven procedures.
- Verified call graph between `frmSenhaMes` and `basSenhaMes`.
- Exact PE identity/section mapping and byte-level function boundary for `004D89D0`.
- Database object/field mapping and actual persisted values, without inferring them from COM slot usage.
- Runtime exception semantics and application-level equivalence tests.
- Approved specification for the replacement authorization provider.

## Safety and validation scope

No legacy executable, VB6 code, COM component, or original database was executed or modified. This inventory documents recovered listing boundaries and previously validated structural evidence only. CI validation of the evidence bundle is not proof of runtime equivalence or complete functional reconstruction.


## Addendum — integração primária com frmSenhaMes (2026-12-23)

A recuperação posterior do artefato `frmSenhaMes.frm` (668 linhas; 35.783 bytes) e a leitura do projeto `Project.vbp` acrescentaram evidência que não estava disponível quando o inventário foi inicialmente escrito:

- `Project.vbp` inclui explicitamente `Form=frmSenhaMes.frm`.
- O designer confirma `txtSenha`, `cmdOK`, o campo público `Tentativa As Integer`, título e propriedades visuais.
- `Form_Load` (`00490700`) atualiza a legenda conforme o contador público de apresentação.
- `cmdOK_Click` (`004902C0`) lê `txtSenha.Text`, transfere a entrada para o slot global de passagem `004DC180` e executa `Unload Me`.
- Em `Proc_8_2_48D730`, o listing x86 tem call-site de método de formulário em `0048D965`, slot `+02B0h`. O pseudocódigo independente identifica a chamada como `frmSenhaMes.Show 1` (modal).
- O handler do botão recolhe a entrada; não executa a decisão de autorização. A decisão permanece no chamador/provedor externo e não é especificada aqui.

Isso confirma uma ligação estática entre `Proc_8_2_48D730` e `frmSenhaMes`, mas não fecha todos os dispatches indiretos, comportamento de X/Esc, cancelamento, mapeamento de persistência ou equivalência runtime. Consulte `FORM_MODULE_PRIMARY_EVIDENCE.md` para a matriz detalhada.

A validação CI do pacote de evidências não deve ser interpretada como teste de runtime nem como conclusão da reconstrução funcional.
