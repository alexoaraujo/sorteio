# Inventário estático de objetos VB6 decompilados

## Fontes e artefatos disponíveis

O repositório contém mais que uma listagem nominal. Os principais artefatos versionados são:

- `Sorteio/decompile/Sorteio.bas`: saída principal do VB Decompiler 8.3.538, 24.574 linhas.
- `Sorteio/decompile/Sorteio.vdd`: artefato de descritores, 1.359.436 bytes.
- `Sorteio/decompile/Sorteio.txt`: inventário de objetos e procedures.
- `Sorteio/decompile/Sorteio_inventariado_REV32_AN.bas` e `..._AO.bas`: revisões documentais.
- `Sorteio/decompile/Sorteio_reconstruido_REV32_AP.bas` e `..._AQ.bas`: revisões de reconstrução documental.

As revisões documentais preservam os 18 cabeçalhos `Object:` e 142 declarações de procedimentos extraídas da listagem principal. São material de engenharia reversa valioso, mas não são automaticamente fontes canônicas VB6 nem projetos compiláveis.

## Inventário nominal de objetos

| Objeto listado | Prefixo/nome | Classificação nominal (não confirmada) |
|---|---|---|
| frmDtIniSorteio | frm | formulário provável |
| envJogoBingo | env | classe/objeto, tipo não confirmado |
| frmConfigGeralRodada | frm | formulário provável |
| RotinasSQL | — | módulo/classe, tipo não confirmado |
| frmFundo | frm | formulário provável |
| basRotinasBingo | bas | módulo padrão provável |
| frmSelecConfig | frm | formulário provável |
| frmImgBola | frm | formulário provável |
| basSenhaMes | bas | módulo padrão provável |
| frmSenhaMes | frm | formulário provável |
| frmProgramacao | frm | formulário provável |
| qryBINGO | qry | objeto de consulta/classe, tipo não confirmado |
| basCONST | bas | módulo padrão provável |
| basSORTEIO | bas | módulo padrão provável |
| Rotinas | — | módulo/classe, tipo não confirmado |
| frmSorteioRandomico | frm | formulário provável |
| modVBGuard | mod | módulo, tipo não confirmado |
| frmVBGuard | frm | formulário provável |

## Cobertura concreta nos blocos decompilados

- `frmSorteioRandomico`: 10.730 linhas e 49 cabeçalhos de procedimentos, incluindo `AchaJogoRodadaAtual` e `AtuInfoRodada`. Inclui handlers para `cmdPlay`, `cmdPause`, `cmdCancelar`, `cmdConfRodada`, quatro timers nomeados e rotinas auxiliares `Proc_15_18` a `Proc_15_48`.
- `frmConfigGeralRodada`: 1.447 linhas e 12 cabeçalhos, incluindo os auxiliares `Proc_2_10` e `Proc_2_11`, incluindo `Form_Activate`, `cmdAtualizar`, `cmdFechar` e handlers de campos de configuração.
- `frmProgramacao`: 3.309 linhas e 19 cabeçalhos, incluindo processamento, atualização, checagem de inconsistências e eventos da grade.
- `qryBINGO`: inclui o binder decompilado `Proc_11_0_49EF10`.

Os nomes `UnknownEvent_*`, `Unknown_VTable_Call` e os endereços VA são evidência parcial, não nomes finais de eventos nem contratos de interfaces COM. Preservar a associação com o endereço e com o bloco original.

## Projeto VB6 editável de reconstrução

O projeto em `reconstruction/sorteio_vb6/` permanece um Standard EXE isolado com `frmMain` neutro e `cSorteioRandomicoState` parcial. Ele é uma estrutura de reconstrução, não substitui os artefatos decompilados nem afirma ser o VBP original.

Não foram criados formulários vazios para os 18 objetos. Também não foram copiados automaticamente os grandes `.bas` decompilados para o VBP: pseudocódigo com `loc_*`, registradores, chamadas de runtime e stubs COM não é fonte VB6 compilável sem reconstrução e validação.

## Próximas ações

1. Produzir mapas por objeto com procedimento, endereço VA, evento/control citado, chamadas internas, campos/offsets e confiança.
2. Reconciliar os handlers e timers com xrefs independentes e relatórios AUD existentes.
3. Separar rotinas puramente VB6 reconstruíveis das chamadas COM cujo IID/typelib/slot não está resolvido.
4. Comparar os arquivos locais mencionados pelo usuário com os blobs versionados quando o acesso local estiver disponível; registrar SHA-256 e proveniência.
5. Incorporar ao VBP somente módulos cuja sintaxe, dependências e semântica estejam suficientemente comprovadas.

## Limites de designer e segurança

A árvore examinada não contém um VBP original nem FRM/FRX de designers originais. Isso é uma lacuna de designer/projeto, não ausência de artefatos decompilados. Não carregar nem registrar DLL, OCX, ActiveX ou `MSVBVM60.DLL`; não executar `Sorteio.exe`; não alterar Registry ou conectar a banco de produção.



## frmSorteioRandomico member mapping (AUD-945/AUD-946)

| Reconstructed member | Native offset | Evidence |
|---|---:|---|
| ID_Rodada | +0x70 | Caller Proc_15_36_4CDC20 copies Me+0x70 to a ByRef local; callee uses the value in the Rodadas.ID_Rodada SQL predicate. |
| StatusRodada | +0x7C | Recordset.Fields.Item("StatusRodada").Value is converted to Long and stored directly at Me+0x7C. |

Proc_15_37_4CFD50 is reconstructed as Function(ByRef ID_Rodada As Long) As Variant with VARIANT/VT_BOOL return. Accepted status values are 10 and 11; other values trigger two Beeps and a MsgBox. These are evidence-backed reconstructions, not recovered original declarations.

## VB6 Err runtime evidence (AUD-947)

Calls 004D059B and 004D0605 map to _ErrObject.Number (slot 0x1C) and _ErrObject.Raise (slot 0x44), correlated with VBA6 TypeLib 6.0. AUD-949 completes the 12/12 interface/method map: 8 Recordset15, 1 Fields15.Item, 1 Field20.Value and 2 _ErrObject calls; zero unresolved.


## Complete callsite classification - AUD-949

All twelve indirect calls in Proc_15_37_4CFD50 have an interface/method mapping. Eight calls use the constructed Recordset15 object at [EBP-0xE4]; Fields15.Item uses the collection result at [EBP-0xD4]; Field20.Value uses the Field result at [EBP-0xDC]; the two error calls map to _ErrObject.Number and _ErrObject.Raise. One call has an exact VA join in the ADO callsite catalog; the other ADO calls are established by receiver def-use and TypeLib contracts.


## ADO enum argument validation - AUD-950

The x86 ADO 6.1 TypeLib confirms adOpenKeyset=1, adLockBatchOptimistic=4, adOpenUnspecified=-1, adLockUnspecified=-1 and adCmdUnspecified=-1. CursorLocation=3 matches adUseClient; the same value is also assigned to restricted adUseClientBatch, so the numeric value does not uniquely prove the source-level constant name.


## Shared ADODB.Connection global - AUD-951

- Global object slot: 004DC0A8.
- VB6 class descriptor: 00419654 (ADODB.Connection).
- Lazy construction: 60 native sequences across 38 indexed procedures via MSVBVM60!__vbaNew2.
- Connection15 IID: 00000515-0000-0010-8000-00AA006D2EA4.
- Provider put at 004ACD17 (slot 0x84): SQLOLEDB.
- ConnectionString put at 004ACD7B (slot 0x24): global StrConexao pointer at 004DC0AC.
- Open at 004ACDE3 (slot 0x50); State get at 004ACE41 (slot 0x88).
- Settings keys: User, Password, Nm_Server, Nm_Database and StrConexao. Credential values are not decoded; the transformation helper is classified as reversible XOR/hex obfuscation.
- The DataEnvironment connection at 0047B5A6 is a separate receiver and is not the global object.


## Global Connection.Execute and Close usage - AUD-952

- 17 Connection15.Execute callsites (slot 0x40) were joined to the ADO inventory and independently traced by native frame/register def-use to global object slot 004DC0A8.
- These 17 calls occur in 16 procedures; Proc_15_35_4CD2C0 has two.
- Eleven other slot-0x40 calls do not resolve to global 004DC0A8 and remain unclassified.
- One slot-0x3C call was found, but its receiver does not resolve to the global Connection.
- No explicit Close call on global slot 004DC0A8 was found in the analysed decompiled listing; this is not proof that runtime teardown never closes it.

## Connection15.Execute SQL fragment evidence - AUD-953

- 17 receiver-proven Execute calls were inventoried.
- 17/17 have one or more SQL-like string literal fragments in the bounded source window.
- Fragments include Rodada_Config, Rodadas, Programacao, Rodada_Jogadas, Jogador and winner/player query references.
- Fragment co-occurrence is not proof that all strings belong to the same final SQL statement. Full reconstruction requires native string def-use and argument-stack analysis.

AUD-954 (2027-01-02): 17 global Connection15.Execute receivers remain confirmed by AUD-952, but none of the 17 SQL BSTR arguments has a complete physical argument def-use proof. See docs/audits/AUD-954-CONNECTION15-EXECUTE-ARGUMENT-PROOF-20270102.md; nearby source fragments remain contextual evidence only.

AUD-955 (2027-01-02): Native PE32 disassembly traces the CommandText push source for all 17 global Connection15.Execute callsites. Producer classes: 11 global BSTR pointer slot 004DC094, 4 VB helper returns, 1 static BSTR literal, 1 EBP frame slot. Thirteen callsites show the four-push ABI sequence; four show only a single push in the local window and retain an argument-layout caveat. Full dynamic SQL strings remain unproven. See docs/audits/AUD-955-CONNECTION15-EXECUTE-COMMANDTEXT-DEFUSE-20270102.md.

AUD-956 (2027-01-02): For the 11 Execute calls whose CommandText pointer is loaded from global slot 004DC094, native PE32 def-use confirms the final write is MSVBVM60 __vbaStrMove in all 11; the immediate source helper is __vbaStrCat in 10 and __vbaStrVarMove in 1. This proves the last global BSTR writer, not the complete dynamic SQL expression. See docs/audits/AUD-956-GLOBAL-BSTR-COMMANDTEXT-FINAL-WRITER-20270102.md.

AUD-957 (2027-01-02): In all 10 StrCat-backed global Execute builders, native code loads Me+0x70, converts the integer with __vbaStrI4, moves the BSTR to a local slot, and consumes it in __vbaStrCat. Adjacent SQL fragments indicate ID_Rodada as a strong semantic candidate, pending independent field-layout confirmation. See docs/audits/AUD-957-ME-FIELD70-COMMANDTEXT-20270102.md.

AUD-958 (2027-01-02): The 0047CC08 CommandText path is traced through two __vbaVarCat stages (three Variant frame inputs in each stage), __vbaStrVarMove, and final __vbaStrMove to global BSTR slot 004DC094. This is the distinct Variant-based builder path; its complete Variant values and SQL concatenation order remain unresolved. See docs/audits/AUD-958-VARIANT-CONCAT-COMMANDTEXT-20270102.md.

AUD-959 (2027-01-02): A 49-entry native method-thunk table includes the nine Execute-builder methods and known frmSorteioRandomico methods that use Me+0x70 in ID_Rodada context. However the builder thunks adjust this by 0xffff, while the known form anchors use 0xff/0xcb. Thus ID_Rodada remains a strong candidate, not a confirmed field name, until the adjusted object/subobject layout is resolved. See docs/audits/AUD-959-FRMSORTEIORANDOMICO-FIELD70-IDENTITY-20270102.md.

AUD-960 (2027-01-02): The 53-entry native method-pointer table at 00415D00 contains all nine Execute-builder methods and two known frmSorteioRandomico methods. The known methods tie Me+0x70 to ID_Rodada; the builder methods are direct-JMP entries in the same table. The field is now confirmed as ID_Rodada for these builders. See docs/audits/AUD-960-FRMSORTEIORANDOMICO-VTABLE-FIELD70-20270102.md.

AUD-963 (2027-01-02) closes the earlier AUD-962 identity gap: descriptor 0041A6EC resolves to CLSID 00000535-0000-0010-8000-00AA006D2EA4 / ADODB.Recordset, with active IID 0000050E-0000-0010-8000-00AA006D2EA4 (Recordset15). The constructed instance at frame slot -0xE4 is the receiver for Recordset15.Open at 004D0108. The 12 native calls in Proc_15_37 are receiver-aware classified: 8 Recordset15, 1 Fields15, 1 Field20, and 2 _ErrObject. See docs/audits/AUD-963-PROC-15-37-RECORDSET-DEFUSE-DSX-RECONCILIATION-20270102.md.
