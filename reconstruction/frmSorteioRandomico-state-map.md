# frmSorteioRandomico — mapa de estado reconstruido

Este documento centraliza somente os membros de instancia cujo nome foi correlacionado a offsets por evidencias de desassemblagem e/ou contratos ADO. Nao e um layout completo da classe VB6.

| Offset | Membro | Uso observado | Evidencia |
|---|---|---|---|
| `+0x60` | `Id_Programacao` | Estado de programacao da rodada | AUD-328 / AUD-330 |
| `+0x66` | `Cd_Rodada` | Codigo da rodada | AUD-330 |
| `+0x70` | `ID_Rodada` | Endereco passado ao binder `sp_SORTEIO` como entrada `@Id_Rodada` | AUD-328 / AUD-365 |
| +0x78 | TipoRodada | Codigo carregado por AtuInfoRodada, exibido em lblTipoRodada e usado para selecionar os builders financeiros (2 = Padrao; 3/4 = Premio Garantido) | AUD-929 / AUD-989 |
| +0x7C | StatusRodada | Estado/status da rodada armazenado pelo validator e consultado no fluxo de validacao | AUD-909 / AUD-946 |
| `+0x84` | `matBolasSorteadas` | Membro identificado nos metadados; rotina `SortearTodasBolas` inicializa e embaralha 90 entradas textuais, usando ponteiro de dados em `+0x90`; descriptor/runtime ainda não totalmente tipado | AUD-369 / AUD-370; metadados `004D8585–004D85EB`, inicialização `004BC88B–004BC93E`, embaralhamento `004BC945–004BCB74` |
| `+0x9C` | `QtBolaSorteada` | Contador de 16 bits incrementado no frame de sorteio; usado para indexar o vetor cujo ponteiro de dados é lido em `+0x90`; zerado em `004BC247` | AUD-369; string nominal no índice `0x26` e descritor de endereço `+0x9C` no índice `0x27` (`004D85F4–004D864B`), incremento/índice `004D082D–004D08A4` |
| `+0xA0` | `NBolaAtual` | Membro atualizado por `__vbaStrCopy` com o valor obtido da coleção; seu conteúdo é encaminhado ao fluxo visual e convertido no binder para `@BolaSorteada` | AUD-368 / AUD-369; string nominal no índice `0x28` e descritor de endereço `+0xA0` no índice `0x29` (`004D8654–004D86AB`), atribuição `004D08DC–004D08E5`, binder `004D138C–004D13A4` |
| `+0x36` | Não identificado | Campo 16-bit lido por `tmrIniSorteio_Timer`; a associação de seu reset ao ramo de limite 90 não está reconciliada com `Sorteio.bas` | AUD-382 versus listagem `Sorteio/decompile/Sorteio.bas`; ver AUD-455 |
| `+0x3A` | Não identificado | Campo 16-bit que o `tmrIniSorteio_Timer` zera quando o ramo de proximidade temporal é satisfeito | AUD-382; leitura/escrita `004B8FB5–004B8FD0` |
| `+0x44/+0x48` | Não identificado | Valor de data/hora em dois DWORDs usado em `rtcDateDiff` e `rtcDateAdd`; `+0x44` recebe resultado da adição de 30 segundos | AUD-382; `004B8D8B–004B8DD6`, `004B8F20–004B902A` |
| `+0x4C/+0x50` | Não identificado | Cópia dos dois DWORDs em `+0x44/+0x48` antes da operação `rtcDateAdd` | AUD-382; `004B8FD7–004B8FE9` |

## Distincoes importantes

- TipoRodada (+0x78) e StatusRodada (+0x7C) sao membros distintos: o primeiro seleciona o algoritmo de calculo; o segundo representa o estado/resultado da rodada. Nao os trate como sinonimos. AUD-989 confirma o dispatch financeiro por TipoRodada.
- `NBolaAtual` e o nome do membro de estado VB6; `BolaSorteada` e o nome do parametro ADO/SQL. A relacao observada e de origem do valor, nao identidade de nomes. O valor em `NBolaAtual` e copiado por `__vbaStrCopy`; nao o modele como um campo numerico nativo sem preservar a conversao observada.
- O binder transforma o conteudo de `NBolaAtual` antes de armazenar o byte em `var_EC`; preserve a sequencia exata de conversoes do callsite e valide seus casos de borda antes de simplificar o tipo na reconstrução.
- `QtBolaSorteada` e incrementado por leitura-modificacao-escrita de 16 bits em `004D082D–004D0844`. O valor atualizado e usado como indice em `[objeto+0x90]` (`004D085B–004D089E`); o resultado e copiado para `NBolaAtual` (`004D08C0–004D08E5`).
- `QtBolaSorteada` e explicitamente zerado em `004BC247`. A comparação com `0x5A` atribuída a `004B9E9D` em AUD-382 está em conflito com a listagem `Sorteio.bas`, cujo bloco `tmrSorteio_Timer` nesse endereço contém a verificação de `WindowState`; não usar essa comparação como evidência até reconciliar a fonte (AUD-455). Outros ramos verificam limites `4` e `14` (`004D0C07`, `004D429B`, `004D473B`). Esses limites sao observacoes de fluxo, nao regras gerais de negocio.
- O membro `+0xA0` foi identificado pela rotina de metadados: string `NBolaAtual`, ordinal `0x29`, endereco `[ebx+0xA0]`. Os metadados adjacentes registram `QtBolaSorteada` no ordinal `0x28` e `qryAtu_DtHrSorteio` no ordinal `0x2A`.
- O slot de formulário `+0x7B4` continua sem IID/ABI COM independente, mas o alvo MethodLinks está mapeado para `Proc_15_41_4D38A0` (alias candidato `MostraBilheteMaisAvancado`). O callsite `004D13E8` passa a saída ADO `Cartela` (`var_24`); o corpo de destino analisa o BSTR e chama `NumerosCartela` (DISPID `0x6003000D`) no getter candidato `+0x39C`, fortemente correlacionado a `Bilhete`. Ver AUD-903; identidade do ponteiro retornado e nome original do método não foram provados dinamicamente.
- Este mapa nao define tabelas, colunas, constraints ou regras de negocio adicionais.

## Fluxo temporal observado

- `tmrIniSorteio_Timer` (VA `004B8C80`) verifica o campo não identificado `+0x36`, calcula diferenças temporais e, no fluxo observado, chama `qryBINGO.Proc_11_14_4AB930` com o endereço de `ID_Rodada` (`+0x70`). AUD-382/AUD-383 registram a chamada ADO `sp_AtuTempoRodada` com parâmetro único `ID_Rodada` (`adInteger`, Input, size 4). O corpo SQL da procedure ainda não foi recuperado neste fluxo.
- `tmrSorteio_Timer` (VA `004B9E10`): na listagem versionada `Sorteio.bas`, desabilita `tmrSorteio`, consulta `+0x6C`, chama `Proc_15_19` no caminho principal e habilita `tmrIniSorteio`; no caminho alternativo chama slots COM ainda desconhecidos e `Proc_15_38`. A comparação de `+0x9C` com 90 atribuída a este timer em AUD-382 não foi reproduzida nessa listagem e fica pendente de reconciliação (AUD-455). Os campos `+0x36`, `+0x3A` e os pares temporais `+0x44/+0x48`, `+0x4C/+0x50` continuam sem nomes simbólicos confirmados.

## Uso nos projetos C# e Python

Os adaptadores podem documentar que `+0x7B4` encaminha `Cartela` para `Proc_15_41_4D38A0` e que o destino popula `Bilhete` via `NumerosCartela`, mantendo a ressalva de IID/ABI e identidade do ponteiro; não sintetizar interface COM ou nome original sem evidência.

## Seguranca da auditoria

A analise e estatica. O executavel original nao foi executado, OCX/ActiveX nao foi registrado ou carregado, e nenhum banco foi conectado ou alterado.


## FinalizarRodada / FimRodada - static evidence update (AUD-904)

When `FimRodada` is nonzero, `SortearBola` dispatches form slot `+0x7B0` to native target `Proc_15_40_4D1D50` (MethodLinks alias candidate `FinalizarRodada`). The routine displays `Rodada Finalizada !!!`, refreshes `lblAviso`, disables `tmrSorteio`, invokes the `sp_FinalizaRodada(ID_Rodada)` ADO binder, then reads winner rows and updates `Jogador.Premios` through `Connection15.Execute`. The inline winner SELECT has no explicit `Fl_Cancelada` predicate; the server-side T-SQL body and transaction/idempotence are not established by this client trace.

If `chkEnviarEmail` is nonzero, the routine executes the prepared `INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)` command. This is a queue insertion, not proof of SMTP delivery. It also calls `RodadaEmPausa` (`00487650`); when paused, it invokes form slot `+0x730` (target `004B2140`, alias candidate `cmdPause_Click`) and updates `lblQtArmado` with the pause user/time/date. The schedule branch uses `Dt_Servidor`, form slot `+0x7C4` (target `VerHorarioSorteio`) and `+0x75C` (target `IniciaRodada`); a nonzero output enables `tmrIniSorteio`. `Fl_Pausa` at `Me+0x6C` is confirmed by the `cmdPause_Click` handler store at `004B21B5`; the `cmdCancelar` late-bound put reached through form-accessor selector `0x8001000D` remains unnamed. See `docs/audits/AUD-904-FINALIZARRODADA-ADO-PAUSE-SCHEDULE-FLOW-20270101.md`.


## CancelarRodada / interruption UI (AUD-905)

`cmdCancelar_UnknownEvent_9` calls `Proc_15_18_4B0730` (`+0x724` -> `004B0730`) with additional arguments `10,1`; `Form_Unload` is a distinct caller with argument `11`. On the affirmative MsgBox path, the routine disables `tmrSorteio`, updates `lblRodada` using resolved `VB6._Label` members (`Caption`, `ForeColor`, `Height`, `Top`, `Refresh`), calls `ProximaProgramacao` candidate `004D6DA0`, and invokes the `sp_InterrompeRodada(ID_Rodada)` binder `004AA570`. The UI ?Cancelar? path therefore maps to interruption, not `sp_CancelaRodada`. Five `Threed.SSCommand` controls receive Boolean puts through form-accessor selector `0x8001000D`; the property name remains unresolved. See `docs/audits/AUD-905-CANCELARRODADA-LABEL-TIMER-CONTROL-SLOT-CROSSWALK-20270101.md`.


## ProximaProgramacao / cboProgramacao TypeLib crosswalk (AUD-906)

`cboProgramacao` is ControlInfo ID 42 (`SSDataWidgets_B_OLEDB.SSOleDBCombo`, getter candidate `+0x3A0`). The tracked `ssdw3bo.ocx` TypeLib confirms `_DSSDBCombo` IID `4A4AA698-3E6F-11D2-822F-00104B9E07A1` and DISPIDs/types: `DataSourceList` `0x3F1` (`ByRef SAFEARRAY(0x190)`), `Bookmark` `0x09` (`VARIANT`), `Value` `0x2E` (`VARIANT`), `Text` `0xFFFFFDFB` (`BSTR`). In `Proc_15_46_4D6DA0`, the code sets DataSourceList, sets Bookmark from the ADO recordset, sets Value from `ID_Programacao`, reads Text and parses it to Date at `Me+0x44`; `lblProxSorteio` then displays `Pr?x dd/mm - hh:mm:ss`. The fallback branch resets Value to zero and resets the date/ID fields. Receiver correlation is static ControlInfo + PE accessor evidence, not runtime pointer capture. See AUD-906.


## SSOleDBCombo late-bound property map across forms (AUD-907)

Across `frmProgramacao` and `frmSorteioRandomico`, 27 late-bound call records correlate to `SSOleDBCombo`; 24 form-accessor selectors now match `_DSSDBCombo` TypeLib VARDESCs: `DataSourceList` (`0x3F1`, `ByRef SAFEARRAY(0x190)`), `Bookmark` (`0x09`, VARIANT), `Value` (`0x2E`, VARIANT), `Text` (`0xFFFFFDFB`, BSTR), and `DroppedDown` (`0x0F`, BOOL). Three `0x8001000D` calls remain unresolved. Control correlations are `cboTipoRodada` ID29/+36C, `cboTipoSerie` ID30/+370 and `cboProgramacao` ID42/+3A0. See AUD-907.


## Cartela15 / MethodLinks +0x7A4 disambiguation (AUD-908)

Do not conflate the form MethodLinks slot `+0x7A4` (target `004CFD50`, `Proc_15_37_4CFD50`, alias candidate `VerRodadaJogoValido`) with `_ctrlCartela15.Inicializa` TypeLib vtable offset `+0x7A4` (DISPID `0x60030009`). The other `_ctrlCartela15` method `NumerosCartela` is vtable `+0x7AC` / DISPID `0x6003000D`. The actual late-bound calls are `004BDD1D` and `004D3C87`, using the form getter candidate `+0x39C`; its returned object is strongly correlated with `Bilhete` (ControlInfo ID41), but not runtime-proven. The custom IID `0104BAD2...` is a separate interface. See AUD-908.


## StatusRodada validator (AUD-909)

`Proc_15_37_4CFD50` (form MethodLinks slot `+0x7A4`, alias candidate `VerRodadaJogoValido`) queries `Rodadas.StatusRodada` by `ID_Rodada`, stores the integer in `Me+0x7C`, and returns a Boolean Variant true for values 10 or 11; other values trigger two beeps and `Rodada n?o Iniciada ou Terminada !!!`. This is an ADO status check, not a Cartela15 COM call. See AUD-909.


## Painel control semantics (AUD-910)

`Painel` is ControlInfo ID54, getter candidate `+0x3D0`, designer `Painel.ctrlPainel`, `_ctrlPainel` IID `2490DFF7-10CB-4411-8094-7A394BAE4669`. `LimpaTela` sets `CorSorteada=0x00FFFFFF`, `CorUltimaSorteada=0x00FFFFFF`, `CorNaoSorteada=0x00C0C0C0` (each passed as VT_I4 inside a ByRef VARIANT) and calls `ZeraPainel`. `SortearBola` calls `Bola` with a ByRef I2 derived from `Me+0xA0` and ByRef BOOL True. These are `Painel` members, not Cartela15 members. See AUD-910.


## Cartela15 TypeLib callsite coverage (AUD-911)

The current decompiled form/module scan finds two direct `_ctrlCartela15` calls: `Inicializa` at `004BDD1D` with zero explicit arguments (all six TypeLib parameters optional and omitted), and `NumerosCartela` at `004D3C87` with three arguments. No direct calls were found for `TrocaCores`, `Sorteado`, or the eight color properties. The same DISPIDs `0x68030000..02` occur on the separate `Painel` receiver, not Bilhete. See AUD-911.


## ProxSorteio and sp_NovaRodada gate (AUD-913)

Form slot `+0x7C0` targets `Proc_15_44_4D5EC0` (alias candidate `ProxSorteio`). It refreshes the future-program query and `cboProgramacao` (`DataSourceList`, `Bookmark`, `Value`), then returns nonzero exactly when `Trim(Me+0x44)` equals literal `Empty`. `IniciaRodada` invokes it only when `arg_C==0`; nonzero output gates `qryBINGO.Proc_11_1_4A11E0` (`sp_NovaRodada`). That binder passes `Cd_Rodada` from `Me+0x64` as VT_I2/adInteger and `Dt_IniSorteio` from `Me+0x44` as VT_DATE/adDBTimeStamp. Do not conflate `Me+0x64` with `Me+0x66`, which is used separately in the ProxSorteio/configuration path.


## sp_FinalizaRodada parameter ABI (AUD-914)

`Proc_15_40_4D1D50` passes only `Me+0x70` to binder VA `004A3EE0`. The binder (`qryBINGO.Proc_11_5_4A3EE0`, called `Proc_14_2` in AUD-315) uses cached `ADODB.Command` / `ADODB.Connection` objects and `sp_FinalizaRodada` with one input parameter `ID_Rodada`: adInteger (3), size 4, value VT_I4 from `[arg_8]`. It reuses the cached parameter on subsequent calls. Server-side T-SQL remains unknown.


## sp_SORTEIO parameter contract (AUD-915)

`Proc_15_38_4D0750` calls `qryBINGO.Proc_11_0_49EF10` at `004D13CF` with seven arguments. `sp_SORTEIO` uses three ADO inputs (`ID_Rodada` adInteger/VT_I4 from `Me+0x70`; `BolaSorteada` adUnsignedTinyInt/VT_UI1 from `var_EC`, sourced from `Me+0xA0`; `Fl_Cancelar` adInteger/VT_BOOL from `var_F0`) and four outputs (`Cd_Jogada` adInteger/I2, `Qt_JogadoresParaBater` adInteger/I2, `Cartela` adVarChar(255)/BSTR, `FimRodada` adInteger/Boolean). The binder reads outputs from Parameters values; it does not consume Recordset fields. See AUD-915 for full call/parameter VAs and limits.


## Cartela -> Bilhete dataflow (AUD-916)

`sp_SORTEIO` output `Cartela` (BSTR/adVarChar(255)) flows to `SortearBola.var_24`, then through form slot `+0x7B4` to `Proc_15_41_4D38A0` (alias candidate `MostraBilheteMaisAvancado`). That method parses the BSTR into a 15-element SAFEARRAY(BSTR) plus I2/BSTR values and calls `Bilhete.NumerosCartela` (DISPID `0x6003000D`) via getter candidate `+0x39C`. See AUD-916; receiver identity remains structural, not runtime pointer proof.


## SortearBola presentation and end-of-round branch (AUD-917)

`Cd_Jogada` (var_30) -> `DescJogada` helper -> `lblStatus.Caption` and `lblQtArmado.Caption`; `Qt_JogadoresParaBater` (var_28) appears in the latter message when positive. `FimRodada` (var_2C) selects the transition: zero sets `tmrSorteio.Enabled=True`; nonzero calls `Proc_15_40_4D1D50` via slot `+0x7B0`. The latter disables the timer and runs the `sp_FinalizaRodada` client binder. See AUD-917.


## CancelarRodada / sp_InterrompeRodada (AUD-918)

No ramo de interrup??o, `Proc_15_18_4B0730` passa `Me+0x70` ao binder `qryBINGO.Proc_11_12_4AA570` (`sp_InterrompeRodada`). O comando tem um par?metro `ID_Rodada` adInteger/Input/size 4/VT_I4. O timer `tmrSorteio` ? desativado via `VB6._Timer.put_Enabled` antes do binder. Os efeitos SQL e os slots COM adicionais permanecem em aberto.


### CancelarRodada next-program refresh

Before `sp_InterrompeRodada`, `Proc_15_18_4B0730` calls form slot `+0x7C8` at `004B0D86`, target `Proc_15_46_4D6DA0` (alias candidate `ProximaProgramacao`). AUD-906 maps its `cboProgramacao` and `lblProxSorteio` effects. The preceding helper `004A3230` remains unclassified. See AUD-918.


## CancelarRodada Programacao status update (AUD-919)

Before `ProximaProgramacao` and `sp_InterrompeRodada`, `CancelarRodada` executes `UPDATE Programacao SET Situacao = ? WHERE Data = ?` with `Situacao=6` (`adTinyInt`, Input) and a Date selected from form fields (`adDate`, Input). `sp_AtualizaSituacaoProgramacao` is error-context text, not CommandText. Meaning of status 6 remains unknown.


## Timer / restart stored procedures (AUD-920)

`tmrIniSorteio_Timer` calls `sp_AtuTempoRodada(ID_Rodada)`; `IniciaRodada` conditionally calls `sp_RestartaVendaRodada(ID_Rodada)` when `arg_C != 0`, then calls `ProximaProgramacao`. Both ADO binders use `ID_Rodada` adInteger/Input/size 4/VT_I4 from `Me+0x70`. Server-side effects remain unknown.


## tmrIniSorteio_Timer schedule state machine (AUD-921)

`tmrIniSorteio_Timer` compares seconds from global Date `[004DC284]` to `Me+0x44`. The `<1` path marks `Rodadas.Fl_Interrompida=-1`, updates `Programacao.Situacao=2`, and refreshes `ProximaProgramacao`; the other path displays the upcoming round, sets `Programacao.Situacao=3`, enables `tmrSorteio`, and calls `sp_AtuTempoRodada(ID_Rodada)`. Numeric status meanings remain unknown.


### tmrIniSorteio_Timer Qt gate (AUD-921)

When the scheduled time is due (`DateDiff<1`), the timer reads `rsQtJogadorRodada.Qt` (`Count(Distinct Cd_Jogador)`). `Qt>=2` -> `Programacao.Situacao=3`, `tmrSorteio.Enabled=True`; `Qt<2` -> call `AtuInfoRodada`, show not-realized message, set `Rodadas.Fl_Interrompida=-1` and `Programacao.Situacao=2`, refresh `ProximaProgramacao`. When `DateDiff>=1`, it shows the countdown and calls `sp_AtuTempoRodada`.


## AtuInfoRodada / VerValoresVenda (AUD-922)

`AtuInfoRodada` loads `ID_Rodada`, `Cd_Rodada`, and `TipoRodada` into `Me+0x70/+0x74/+0x78`, updates `lblRodada`/`lblTipoRodada`, and calls the `VerValoresVenda` target. The renderer maps five monetary fields and five count/range fields to the corresponding labels; monetary formatting uses `R$ ` and `#0.00`.


## Shared Recordset object pointer (AUD-923)

Global `[004DC064]` ? reutilizado por `frmConfigGeralRodada.Form_Activate`, `AchaJogoRodadaAtual`, `AtuInfoRodada` e `VerValoresVenda`. A associa??o ao DataEnvironment `rsqryCartelasRodada` ? candidata, n?o confirmada; os m?todos podem reabrir/substituir o conte?do do objeto.


### AchaJogoRodadaAtual ? StatusRodada source (AUD-924)

O par?metro `StatusRodada` recebe o valor de `Recordset.Fields.Item("Cd_Jogada").Value`, convertido para I2. `Fl_Interrompida` ? preparado como zero e `ID_Rodada` vem de `pID_Rodada`. O significado de neg?cio de `Cd_Jogada` permanece sem classifica??o.


### AchaJogoRodadaAtual extended flow (AUD-925)

A rotina l? `Cd_Jogada` e `Descricao` do Recordset. `Cd_Jogada` alimenta `StatusRodada`, ? comparado a `255` e gravado em `Me+0x7C`; `Descricao` ? truncada a 10 caracteres para `lblStatus.Caption`. `BOF`/`EOF` s?o testados em refer?ncias obtidas via DISPID `0x583`; a identidade do objeto subjacente n?o foi provada.


### AchaJogoRodadaAtual ? second Recordset gate (AUD-925 refinement)

A segunda consulta usa late-bound DISPID `0x4E1`, `Recordset15.get_BOF` (`+0x34`) e `get_EOF` (`+0x50`), calculando `NOT(BOF AND EOF)`. O caminho vazio define `lblStatus="Sem Jogo"`; o caminho n?o vazio define `lblQtArmado` com BSTR em `00418F58`. Ambos alcan?am o retorno Variant True; o significado para o chamador permanece pendente.


### AchaJogoRodadaAtual ? DataEnvironment commands (AUD-926)

`0x583` = `rsqryBuscaJogoRodada` (consulta `Rodada_Jogadas` + `CadJogada`, par?metro `ID_Rodada`); `0x4E1` = `rsqryBuscaCadJogada` (consulta `CadJogada`, par?metro `pCd_Jogada`). O mapeamento command/SQL est? confirmado por AUD-274 + DSX; a origem efetivamente ligada a cada par?metro ainda n?o foi provada.


### AchaJogoRodadaAtual ? ID_Rodada parameter handoff (AUD-927)

O argumento `pID_Rodada` ? empacotado como Variant I4 e passado a DISPID `0x4D6` imediatamente antes do acesso `0x583` (`rsqryBuscaJogoRodada`), cuja consulta DSX espera `ID_Rodada`. Correla??o forte, mas o nome COM de `0x4D6` ainda n?o foi confirmado. O par?metro `pCd_Jogada` da consulta `0x4E1` permanece sem handoff provado.


### AchaJogoRodadaAtual ? query parameter handoffs (AUD-928)

`pID_Rodada` ? encaminhado por `0x4D6` para `qryBuscaJogoRodada`; `pID_Rodada` + `Cd_Jogada` por `0x4F1` para o UPDATE `qryAtuJogoRodadaAtual`; `Cd_Jogada` por `0x4DC` para `qryBuscaCadJogada`. Correspond?ncia forte com par?metros SQL/DSX; nomes COM e sucesso do UPDATE n?o confirmados.


### IniciaRodada ? schedule/new-round state (AUD-929)

Campos da programa??o: `ID_Programacao -> Me+0x5C`, `Cd_Rodada -> Me+0x64`, `Dt -> Me+0x44`. `sp_NovaRodada` recebe `Cd_Rodada` e `Dt_IniSorteio`; `rsInfoRodadaAtual` fornece `ID_Rodada -> Me+0x70`, `Dt_IniRodada -> Me+0x3C`, `Cd_Rodada -> Me+0x74`, `TipoRodada -> Me+0x78`, al?m de `Vl_Linha`/`Vl_Bingo` em Variants locais. Condicionalmente `sp_RestartaVendaRodada(ID_Rodada)` e `UPDATE Programacao SET Situacao=1 WHERE Data=Dt`.


### FinalizarRodada ? chkEnviarEmail (AUD-930)

`chkEnviarEmail.Value` est? mapeado por TypeLib a `ISSCheck.Value` DISPID `0x2F`; o resultado ? convertido para I4 e qualquer valor n?o-zero habilita o INSERT de `ID_Rodada` em `Rodada_EmailGanhador`. Estados simb?licos unchecked/checked/grayed existem; valores num?ricos e comportamento espec?fico do grayed permanecem sem prova.


### SortearBola ? candidate SQL semantics (AUD-931)

A branch `decompiler` cont?m SQL candidato com assinaturas compat?veis para `sp_SORTEIO`/`sp_SORTEIO_Ganhadores`. No candidato, `FimRodada=-1` apenas quando h? pr?mio e n?o h? pr?xima jogada n?o processada. A proveni?ncia `dbBingo` vs `dbBingo_Origem_2004` n?o est? fechada; o payload de origem marca os corpos truncados. H? conflito potencial no uso de `Fl_Jogou`; n?o promover a sem?ntica como original sem nova valida??o.


### CancelarRodada ? interruption vs cancellation (AUD-932)

O fluxo cliente chama `sp_InterrompeRodada(ID_Rodada)`, com efeito candidato StatusRodada=255, Fl_Interrompida=-1, data fim, pr?-venda desabilitada e jogos marcados, preservando Cd_Jogada=255. N?o confundir com `sp_CancelaRodada` (StatusRodada=254 + registro em Rodadas_Canceladas), cujo callsite n?o foi encontrado nas listagens dispon?veis.


### FinalizarRodada ? candidate server effect (AUD-933)

O candidato `sp_FinalizaRodada(ID_Rodada)` marca todos os jogos exceto `Cd_Jogada=255` como jogados, grava `Dt_FimRodada` e define `Programacao.Situacao=4` (coment?rio SQL: efetuada). ? uma hip?tese fortemente compat?vel com o binder, n?o corpo original certificado.


### cboProgramacao ? COM members (AUD-935)

O getter derivado `+0x3A0` ? usado 17 vezes. Membros identificados: `DataSourceList` (DISPID 0x3F1), `Bookmark` (0x09), `Value` (0x2E), `DroppedDown` (0x0F). Os cinco acessos em `004B3CA5`, `004B3D48`, `004B179B`, `004B1849` e `004D74B8` s?o getters `Text` (DISPID `0xFFFFFDFB` / -517), confirmados por AUD-907/AUD-906; a leitura `-5` na primeira vers?o da AUD-935 foi erro de transcri??o, corrigido pela AUD-936. O selector `0x8001000D` em `004BBFAE` permanece sem membro identificado.


### cboProgramacao Text selectors - AUD-936

Corre??o documental: os cinco callsites previamente descritos como DISPID -5 s?o `Text` (DISPID `0xFFFFFDFB` / -517), conforme AUD-907 e AUD-906. O seletor `0x8001000D` de `004BBFAE` continua sem membro COM identificado.


### cboProgramacao.Text date/time consumption (AUD-937)

Os cinco getters `Text` (AUD-936) t?m usos de data/hora: `004B3CA5` faz Trim + teste de texto n?o vazio; `004B3D48` converte o texto com `__vbaDateStr` e grava `Me+0x44`; `004B179B` converte e compara com `Me+0x44`; `004B1849` converte e atualiza `Me+0x44`; `004D74B8` faz a mesma convers?o no fluxo de pr?xima programa??o (AUD-906). A associa??o do receiver a `cboProgramacao` ? est?tica, sem captura de ponteiro COM em runtime.


### Fl_Jogou: transi??o cliente versus SQL candidato (AUD-938)

A DSX serializada define `qryBuscaJogoRodada` com filtro `Fl_Jogou=0` e `qryAtuJogoRodadaAtual` com update `Fl_Jogou=-1` para `(ID_Rodada, Cd_Jogada)`. O fluxo nativo em `004CE2B0` prepara esses argumentos e chama `0x4F1` em `004CEBB6`. O corpo candidato de `sp_SORTEIO_Ganhadores` na branch `decompiler` tamb?m marca como `-1` a pr?xima jogada escolhida ap?s atualizar `Rodadas.StatusRodada`. Se o corpo candidato for a vers?o pareada com esse cliente/DSX, a jogada pode ser filtrada na consulta subsequente. ? conflito de compatibilidade condicional, n?o bug original confirmado: proveni?ncia do SQL e pareamento de vers?es permanecem sem comprova??o. Ver AUD-938.

### Instancia global do formulario (AUD-999, 2027-01-02)

- Global `004DC0FC` e criado sob demanda por `__vbaNew2` com descriptor `004151B0`.
- Identidade funcional: instancia global de `frmSorteioRandomico` (alta confianca), corroborada por `Show` no slot `+0x2B0` em `004ADA39` e `AtuInfoRodada` no slot `+0x714` em `0047CF81`/`004B9212` (AUD-921/AUD-922/AUD-999).
- A atribuicao anterior desse global a `Cartela15.ctrlCartela15` em AUD-243/AUD-894 foi corrigida por AUD-999. O controle filho `Bilhete` (`Cartela15.ctrlCartela15`) e distinto e continua associado ao getter candidato `+0x39C` via ControlInfo ID 41 (AUD-896/AUD-898).
- `AtuInfoRodada` atualiza `Me+0x70` (`ID_Rodada`), `Me+0x74` (`Cd_Rodada`) e `Me+0x78` (`TipoRodada`), alem dos labels/valores da interface (AUD-922).
- O call em `0047CF81` nao e `Connection.Execute` e nao recebe o BSTR SQL como argumento explicito; comprova refresh do formulario, nao persistencia do UPDATE.
- ABI/argumentos do `Show` em `+0x2B0`, IID customizado `0104BAD2...` e semantica interna completa do descriptor permanecem pendentes.

### Rodada_Config cmdAtualizar persist/refresh chain (AUD-1000, 2027-01-02)

`frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`: final CommandText global `004DC094` (AUD-956, final store `__vbaStrMove` em `0047CB21` (source producer `__vbaStrVarMove` em `0047CB14`)) -> `ADODB.Connection.Execute` no receiver global `004DC0A8`, slot `+0x40`, callsite `0047CC08`. O UPDATE atualiza 13 campos de `Rodada_Config` sem WHERE. Depois, condicionalmente, global form `004DC0FC` recebe `AtuInfoRodada` pelo slot `+0x714` em `0047CF81` para refresh visual; essa chamada nao executa SQL. Ver AUD-998/AUD-999/AUD-1000.
