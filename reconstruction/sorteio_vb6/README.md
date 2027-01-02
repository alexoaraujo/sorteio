# Projeto VB6 — Sorteio (base de reconstrução)

Este diretório contém um **projeto VB6 Standard EXE mínimo e isolado**, criado para fornecer uma estrutura editável no Visual Basic 6.

## Estado

- `SorteioReconstrucao.vbp`: arquivo de projeto.
- `frmMain.frm`: formulário inicial neutro, sem controles ActiveX.
- Nenhuma referência externa, biblioteca COM, OCX ou DLL foi adicionada.
- Nenhuma regra de negócio, autenticação, persistência ou integração com banco foi implementada.

## Limites importantes

O repositório contém artefatos binários do aplicativo legado e saídas de decompilação em `Sorteio/decompile`, mas não contém o projeto-fonte canônico original (`.vbp`, formulários e classes originais). Os módulos `.bas` decompilados não são tratados automaticamente como fonte confiável de um projeto compilável: podem conter declarações incompletas, metadados ausentes ou dependências não recuperadas.

Este projeto é, portanto, um **esqueleto de reconstrução**, não uma restauração funcional nem substituto do executável original. Os formulários, classes, eventos, interfaces COM e dependências devem ser incorporados somente após validação independente dos respectivos contratos.

## Segurança

- Não executar o executável legado.
- Não registrar nem carregar ActiveX/OCX ou `MSVBVM60.DLL`.
- Não adicionar credenciais, conexão de produção ou operações SQL.
- Não presumir semântica de parâmetros COM/ByRef sem evidência documental ou binária suficiente.

## Validação

O projeto foi criado por inspeção estática do repositório e escrita versionada. Não foi compilado nem aberto no IDE VB6 nesta etapa.

## Estado parcial de frmSorteioRandomico

O projeto inclui `cSorteioRandomicoState.cls`, um DTO explicitamente parcial com três membros cuja representação foi correlacionada estaticamente:

- `ID_Rodada As Long`: parâmetro ADO `@Id_Rodada` identificado como `adInteger` de entrada.
- `QtBolaSorteada As Integer`: contador de 16 bits no estado reconstruído.
- `NBolaAtual As String`: membro de texto atribuído por cópia de string e encaminhado ao fluxo de sorteio.

A classe não pretende reproduzir o formulário original. Não contém timers, controles, consultas, chamadas ADO, vetor de bolas ou método COM. O slot de formulário `+0x7B4` tem alvo MethodLinks mapeado para `Proc_15_41_4D38A0`, cujo corpo encaminha a saída `Cartela` para `NumerosCartela` no getter candidato `+0x39C` (fortemente correlacionado a `Bilhete`); IID/ABI, identidade do ponteiro em runtime e nome original permanecem sem prova. A classe shell continua sem implementar esse fluxo.
## Controle operacional — evidência AUD-458

A listagem decompilada registra que `cmdCancelar` (VA `004B0420`) chama `Proc_15_18_4B0730`; no caminho confirmado de interrupção, esse procedimento desativa `tmrSorteio` e apresenta confirmação ao usuário. O mesmo procedimento contém chamadas COM de offsets ainda não identificados e caminhos de interrupção/cancelamento que não foram convertidos em contrato VB6.

`cmdPause` (VA `004B2140`) contém duas chamadas `AutoSize` e chamadas de vtable nos offsets `+0x54` e `+0x1C8`; sem IID/typelib e mapeamento dos objetos, não é seguro nomear essas operações como pausa/resumo nem implementar controles equivalentes.

`cmdPlay` (VA `004B2610`) consulta um campo de 16 bits em `[edx+0x36]`, manipula propriedades/estado de programação, mostra confirmações para retomar ou iniciar e alcança `Proc_15_19_4BA3C0`. O significado completo dos campos e slots permanece parcial. `cmdConfRodada` (VA `004B12A0`) abre `frmConfigGeralRodada` modal; não há designer recuperado para reconstruir essa tela.

**Decisão:** não adicionar eventos, controles, estados Pause/Resume, regras de confirmação ou semântica para offsets COM ao shell até recuperar contratos independentes. Nenhuma lógica foi inventada ou copiada da pseudolistagem para a classe DTO.
## Configuração de rodada — inventário estático AUD-459

A seção decompilada `frmConfigGeralRodada` contém handlers para `txtVl_Linha`, `txtVl_Serie`, `cboTipoRodada`, `cmdAtualizar`, `cmdFechar`, `txtVl_Cartela`, `txtVl_Bingo`, `txtVl_Acumulado` e `txtVl_SuperBingo`. O pseudocódigo de `cmdAtualizar` mostra montagem de comandos `UPDATE Rodada_Config` para valores como `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado` e `Vl_SuperBingo`, além de referências a `Qt_BolaMaxima`. Isso documenta comportamento observado na listagem, mas não fornece designer, tipos dos controles, validações completas, schema autorizado ou contrato de persistência verificável. O projeto VB6 continua sem implementar essa tela ou esses updates.

## Contrato DDL parcial de Rodada_Config — AUD-460

Foi feita leitura offline do snapshot de esquema dbBingo em `D:\\PROJETO-AUDITORIA\\AUDITORIA\\data\\schema_Tables_dbBingo.sql` (3.638 linhas; SHA-256 `f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50`). O DDL define `dbo.Rodada_Config` com os campos de configuração observados em `cmdAtualizar`: seis valores `money NULL`; `Qt_BolaMaxima smallint NULL`; `TipoSerie tinyint NULL`; `Qt_CartJogador int NULL`; `Fl_ValorPremioFixo dbo.TP_FLAG NOT NULL`; `TipoRodada tinyint NOT NULL`; `Fl_HabilitarPreVenda dbo.TP_FLAG NOT NULL`; e `Dt_ProxTurno datetime NULL`. O tipo `dbo.TP_FLAG` está definido no snapshot como alias de `smallint NOT NULL`. O DDL também inclui `Dt_IniProxSorteio datetime NULL`, campo não incluído no UPDATE recuperado em AUD-313.

Defaults documentados no mesmo DDL: `Fl_ValorPremioFixo=0`, `TipoRodada=0` e `Fl_HabilitarPreVenda=0`. Esta correlação confirma tipos/nulabilidade no snapshot, mas não estabelece limites funcionais, validações, permissões, chave da linha ou identidade com o banco efetivamente usado pelo executável. Não implementar CRUD/SQL administrativo com base apenas nesses metadados; manter o adaptador atual sem mudanças funcionais até resolver o escopo do UPDATE e os contratos de validação/autorização.

## Procedures de configuração relacionadas — AUD-461

O snapshot SQL contém duas rotinas distintas que referenciam `dbo.Rodada_Config`; elas não foram confundidas com o handler `frmConfigGeralRodada.cmdAtualizar`:

- `sp_AtuInfoRodada_Config`: o corpo exportado recebe `@Dt`, `@ID_Programacao` e `@Cd_RodadaProgramacao` como OUTPUT, seleciona a próxima linha de `Programacao` com `Data >= @Dt` ordenada por `Data` e, se encontrar linha, atualiza `Rodada_Config` com valores da programação. O inventário ADO registra a chamada no entrypoint `Rotinas.Proc_14_3_4A4860`, `CommandType=4`, com os três parâmetros `adParamInputOutput`; a listagem decompilada mostra chamadas a essa rotina a partir de `frmSorteioRandomico.Proc_15_44_4D5EC0` e `Proc_15_46_4D6DA0`.
- `sp_AtuConfigRodadaEmVenda`: o corpo exportado lê valores de `Rodada_Config`, aplica ramos quando `TipoRodada=0` e `TipoRodada=1`, e atualiza `Rodadas` na linha com o maior `ID_Rodada`. A variável local `@Qt_BolaMaxima` é declarada como `tinyint`, enquanto a coluna da tabela é `smallint`; manter essa diferença documentada, sem inferir limite funcional. O catálogo/dependências lista a rotina em `dbBingo` e `dbBingo_Origem_2004`, mas não foi estabelecido callsite VB6 para ela nesta auditoria.

Esses fluxos de procedure não demonstram que `cmdAtualizar` os invoque. AUD-313/AUD-299 documentam que o handler monta seu próprio texto UPDATE e a cadeia de concatenação; a chamada direta `RotinasSQL.Proc_3_1` recebe uma estrutura de saída, não o texto SQL. Não criar novos adapters, CRUD, regras de UI ou chamadas a essas procedures até correlacionar um callsite e validar o schema-alvo.

### Divergência do binder ADO de sp_AtuInfoRodada_Config — AUD-461

O corpo SQL exportado declara `@Dt smalldatetime OUTPUT`, `@ID_Programacao int OUTPUT` e `@Cd_RodadaProgramacao int OUTPUT`. Já `python_qt/ado_inventory.py` (linha 45; blob `2d6e887ada10675d5bb65942d238bdec4358df31`) registra `Data adDate`, `Id_Programacao adInteger` e `Cd_Rodada adInteger`, todos `adParamInputOutput`. A quantidade e a direção coincidem, mas o primeiro tipo ADO e os três nomes não coincidem literalmente com a assinatura SQL exportada. Não presumir correspondência por nome/ordem nem corrigir o binder sem readback do callsite e da coleção ADO completa. A rotina pertence ao fluxo `Rotinas.Proc_14_3` chamado por duas procedures de `frmSorteioRandomico`; não há evidência de que seja chamada por `frmConfigGeralRodada.cmdAtualizar`.

## Evidência estática do formulário frmConfigGeralRodada — AUD-462

Na listagem `Sorteio/decompile/Sorteio.bas` (blob `633dd994a7db6d281533b3d517be53262a5ba8e3`), `Form_Activate` contém literais para os campos `Vl_Cartela`, `Vl_Serie`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `Qt_CartJogador`, `TipoSerie`, `Fl_HabilitarPreVenda` e `Dt_ProxTurno`. Os valores monetários usam o formato literal `#0.00`; também aparecem os rótulos `12000 cartelas` e `24000 cartelas`, sem mapeamento independente dos valores da enumeração. O handler `cmdAtualizar` contém os formatos `dd/mm/yyyy` e `hh:mm:ss`, o literal `Dt_ProxTurno = Null`, uma mensagem de sucesso e o prompt `Alterar Configuração para a Rodada que está em Venda`.

Os wrappers `txtVl_*` e `cboTipoRodada_*` incluem nomes de contexto terminados em `_KeyPress`, mas a listagem examinada não recupera comparação explícita de `KeyAscii`, whitelist de caracteres ou validação numérica independente. Não inferir validação nem valores de enumeração a partir desses rótulos. O handler de atualização não contém literal explícito `sp_AtuConfigRodadaEmVenda`; o prompt não prova chamada dessa procedure. O designer original permanece ausente, portanto não criar controles/eventos/timers presumidos.

## Lacuna de origem do campo Fl_ValorPremioFixo — AUD-463

O fragmento SQL `Fl_ValorPremioFixo =` foi localizado no binário em `004194E8`, com consumidor associado em `0047C64D` no inventário AUD-299/AUD-313. Entretanto, a listagem `Sorteio/decompile/Sorteio.bas` (24.574 linhas; blob `633dd994a7db6d281533b3d517be53262a5ba8e3`) não contém o literal `Fl_ValorPremioFixo`, inclusive no bloco `Form_Activate`. O valor/control que alimenta essa atribuição permanece sem mapeamento. A árvore GitHub da branch não contém o designer original `frmConfigGeralRodada.frm` nem arquivo `.frx`; o único `.frm` versionado é o `reconstruction/sorteio_vb6/frmMain.frm`. Não criar checkbox, propriedade, valor default ou validação para preencher essa lacuna.

## Correção de endereços dos literais SQL de cmdAtualizar — AUD-464

A leitura direta do PE32 e das referências UTF-16LE corrige o endereço do literal `Fl_ValorPremioFixo =`: início `00419524`, referência no handler `0047C64D`, CALL `0047C651` (`__vbaStrCat`). O endereço `004194E8` citado em AUD-313/AUD-463 não é o início desse texto. O mapa de strings completo e a errata estão em AUD-464 e no suplemento de AUD-313. A correção identifica o literal e sua referência, mas não identifica a origem do valor dinâmico nem o controle da tela; não adicionar propriedade/campo de domínio com base apenas nessa evidência.

A estrutura associada a `frmConfigGeralRodada` também aponta para o bloco de metadata `0041891C`, compartilhado por pelo menos três registros. Ele contém a string UTF-16LE `Fl_Cancelar` e `VBA6.DLL`, mas não é exclusivo do formulário. A ocorrência de `Fl_Cancelar` no decompilado pertence a outros contextos (`frmDtIniSorteio` e `qryBINGO`); não a atribuir a um controle de `frmConfigGeralRodada`.


## Atualização integrada — AUD-627

A revisão AUD-622 confirmou que o VBP, o formulário neutro e a classe DTO correspondem ao escopo mínimo versionado. O projeto continua deliberadamente sem controles, handlers, timers, referências COM ou persistência que não tenham contrato independente. Os três membros do DTO permanecem parciais; não adicionar campos ou eventos com base apenas em nomes do decompilado. A compilação VB6/IDE ainda não foi executada. O próximo avanço do projeto VB6 depende da recuperação do designer/FRX e dos contratos COM originais.
## Artefatos decompilados disponíveis — AUD-643/AUD-644/AUD-645

O repositório contém material de engenharia reversa substancial que deve ser consultado durante a reconstrução:

- `Sorteio/decompile/Sorteio.bas`: listagem principal de 24.574 linhas, com 18 blocos `Object:` e 142 cabeçalhos de procedimentos reconhecidos.
- `Sorteio/decompile/Sorteio.vdd`: artefato de descritores (1.359.436 bytes).
- `Sorteio/decompile/Sorteio.txt`: inventário textual.
- Revisões documentais `Sorteio_inventariado_REV32_AN/AO.bas` e `Sorteio_reconstruido_REV32_AP/AQ.bas`.

Os blocos de `frmSorteioRandomico`, `frmConfigGeralRodada` e `frmProgramacao` estão presentes no `.bas` e permitem mapear eventos, endereços, timers e fluxos. Consulte `reconstruction/sorteio_vb6/OBJECT_INVENTORY.md`, `TRACEABILITY.md` e os relatórios AUD-643/AUD-644/AUD-645.

Essa disponibilidade não deve ser confundida com um projeto canônico restaurado: o pseudocódigo contém labels, registradores, helpers de runtime e chamadas COM desconhecidas; o VDD ainda precisa ser decodificado/correlacionado aos registros do formulário; designers FRM/FRX originais e referências/typelibs completos não foram localizados na árvore Git atual.

**Correção importante:** não falta material VB6 para continuar. A pendência é transformar as evidências decompiladas e descritores em fonte VB6 coerente, preservando proveniência e sem inventar layouts, tipos ou contratos COM.




## AUD-948 correction and AUD-945 to AUD-948 continuity (2027-01-02)

Correction: the older statement above that only frmMain.frm was versioned is superseded. The branch now tracks partial/decompiled .frm/.frx artifacts for Form1, frmConfigGeralRodada, frmDtIniSorteio, frmProgramacao, frmSelecConfig and frmSorteioRandomico. They are not verified original designers and are not all compile-ready.

- AUD-945 reconstructed the ADODB.Connection -> ADODB.Recordset -> Fields.Item("StatusRodada").Value chain, including client-side/keyset/batch-optimistic settings and Recordset disconnection.
- AUD-946 mapped frmSorteioRandomico.ID_Rodada at offset +0x70 and StatusRodada at +0x7C. The reconstructed signature is Function(ByRef ID_Rodada As Long) As Variant with native VT_BOOL return. Status values 10 and 11 are accepted; outside this range the routine beeps twice and displays the round-status message.
- AUD-947 mapped 004D059B and 004D0605 to _ErrObject.Number and _ErrObject.Raise. AUD-949 then classified all 12 indirect calls: eight Recordset15, one Fields15.Item, one Field20.Value and two ErrObject calls; zero remain unclassified. One call has an exact ADO catalog VA join.
- AUD-948 inventoried 17 project artifacts. Project1.vbp has six local forms, three missing external forms and ten OCX dependencies. SorteioReconstrucao.vbp has two complete local references. No VB6 compilation was performed.

The partial form artifacts do not resolve the missing original designer set. See AUD-945 through AUD-948 in docs/audits.


## AUD-949 complete callsite map (2027-01-02)

All 12 indirect calls in Proc_15_37_4CFD50 are classified by receiver provenance and TypeLib vtable slots: 8 Recordset15 methods, Fields15.Item, Field20.Value, _ErrObject.Number and _ErrObject.Raise. The exact ADO historical catalog still has only one VA join (Recordset15.Open); zero callsites remain unclassified. Full mapping: docs/audits/AUD-949-PROC-15-37-COMPLETE-CALLSITE-MAP-20270102.md.


## AUD-950 ADO enum argument validation (2027-01-02)

The x86 ADO 6.1 TypeLib confirms CursorType=1 as adOpenKeyset, LockType=4 as adLockBatchOptimistic, and the three Open enum sentinels of -1 as adOpenUnspecified/adLockUnspecified/adCmdUnspecified. CursorLocation=3 matches the visible adUseClient constant; adUseClientBatch shares value 3 but is restricted in the TypeLib, so the native integer alone does not uniquely identify the source token. AUD-950 reconciles argument forms for all 12 callsites and generates the integrated semantic VB6 overlay.


## AUD-951 shared ADO Connection lifecycle (2027-01-02)

The executable contains 60 lazy-construction sequences for the shared ADODB.Connection global at 004DC0A8, across 38 indexed procedures. Its class descriptor is 00419654 and the constructor import is MSVBVM60!__vbaNew2. Proc_14_13_4ACC40 sets Provider=SQLOLEDB, assigns the settings-derived StrConexao at 004DC0AC, opens the connection and checks State. Credentials are read from VB6 settings and passed through a reversible XOR/hex transform; no credential values were decoded or included. A separate DataEnvironment connection path is tracked independently. See docs/audits/AUD-951-GLOBAL-ADO-CONNECTION-LIFECYCLE-20270102.md.


## AUD-952 global Connection.Execute receiver proof (2027-01-02)

Native frame/register def-use now confirms all 17 catalogued Connection15.Execute calls resolve to the shared global ADODB.Connection slot 004DC0A8, across 16 procedures. Eleven other slot-0x40 calls do not resolve to that global object and remain unclassified. The sole slot-0x3C call is not on the global receiver; no explicit global Connection.Close was found in the analysed listing. See docs/audits/AUD-952-GLOBAL-ADO-CONNECTION-EXECUTE-LIFECYCLE-20270102.md.

## AUD-953 SQL fragment evidence (2027-01-02)

The 17 receiver-proven Connection15.Execute callsites were linked to nearby decompiler source lines containing SQL string literals. All 17 have candidate SQL fragments. This is not a complete reconstruction: helper results, dynamic concatenations, and nearby multiple statements are not fully resolved. See docs/audits/AUD-953-CONNECTION15-EXECUTE-SQL-FRAGMENTS-20270102.md and the generated AUD-953 JSON/CSV.

AUD-954 (2027-01-02): 17 global Connection15.Execute receivers remain confirmed by AUD-952, but none of the 17 SQL BSTR arguments has a complete physical argument def-use proof. See docs/audits/AUD-954-CONNECTION15-EXECUTE-ARGUMENT-PROOF-20270102.md; nearby source fragments remain contextual evidence only.

AUD-955 (2027-01-02): Native PE32 disassembly traces the CommandText push source for all 17 global Connection15.Execute callsites. Producer classes: 11 global BSTR pointer slot 004DC094, 4 VB helper returns, 1 static BSTR literal, 1 EBP frame slot. Thirteen callsites show the four-push ABI sequence; four show only a single push in the local window and retain an argument-layout caveat. Full dynamic SQL strings remain unproven. See docs/audits/AUD-955-CONNECTION15-EXECUTE-COMMANDTEXT-DEFUSE-20270102.md.

AUD-956 (2027-01-02): For the 11 Execute calls whose CommandText pointer is loaded from global slot 004DC094, native PE32 def-use confirms the final write is MSVBVM60 __vbaStrMove in all 11; the immediate source helper is __vbaStrCat in 10 and __vbaStrVarMove in 1. This proves the last global BSTR writer, not the complete dynamic SQL expression. See docs/audits/AUD-956-GLOBAL-BSTR-COMMANDTEXT-FINAL-WRITER-20270102.md.

AUD-957 (2027-01-02): In all 10 StrCat-backed global Execute builders, native code loads Me+0x70, converts the integer with __vbaStrI4, moves the BSTR to a local slot, and consumes it in __vbaStrCat. Adjacent SQL fragments indicate ID_Rodada as a strong semantic candidate, pending independent field-layout confirmation. See docs/audits/AUD-957-ME-FIELD70-COMMANDTEXT-20270102.md.

AUD-958 (2027-01-02): The 0047CC08 CommandText path is traced through two __vbaVarCat stages (three Variant frame inputs in each stage), __vbaStrVarMove, and final __vbaStrMove to global BSTR slot 004DC094. This is the distinct Variant-based builder path; its complete Variant values and SQL concatenation order remain unresolved. See docs/audits/AUD-958-VARIANT-CONCAT-COMMANDTEXT-20270102.md.

AUD-959 (2027-01-02): A 49-entry native method-thunk table includes the nine Execute-builder methods and known frmSorteioRandomico methods that use Me+0x70 in ID_Rodada context. However the builder thunks adjust this by 0xffff, while the known form anchors use 0xff/0xcb. Thus ID_Rodada remains a strong candidate, not a confirmed field name, until the adjusted object/subobject layout is resolved. See docs/audits/AUD-959-FRMSORTEIORANDOMICO-FIELD70-IDENTITY-20270102.md.

AUD-960 (2027-01-02): The 53-entry native method-pointer table at 00415D00 contains all nine Execute-builder methods and two known frmSorteioRandomico methods. The known methods tie Me+0x70 to ID_Rodada; the builder methods are direct-JMP entries in the same table. The field is now confirmed as ID_Rodada for these builders. See docs/audits/AUD-960-FRMSORTEIORANDOMICO-VTABLE-FIELD70-20270102.md.

AUD-963 (2027-01-02) closes the earlier AUD-962 identity gap: descriptor 0041A6EC resolves to CLSID 00000535-0000-0010-8000-00AA006D2EA4 / ADODB.Recordset, with active IID 0000050E-0000-0010-8000-00AA006D2EA4 (Recordset15). The constructed instance at frame slot -0xE4 is the receiver for Recordset15.Open at 004D0108. The 12 native calls in Proc_15_37 are receiver-aware classified: 8 Recordset15, 1 Fields15, 1 Field20, and 2 _ErrObject. See docs/audits/AUD-963-PROC-15-37-RECORDSET-DEFUSE-DSX-RECONCILIATION-20270102.md.

## AUD-981/AUD-982 — comandos DSX e fluxo server-side de ganhadores (2027-01-02)

Os três scripts SQL candidatos da branch histórica `decompiler` têm assinaturas compatíveis com três comandos DSX, mas não possuem proveniência suficiente para serem tratados como corpos implantados. Para `qryInserirGanhadorRodada`, o DSX continua sem callsite direto. Um fluxo cliente distinto chama `sp_SORTEIO`, cujo corpo no snapshot SQL local candidato chama `sp_SORTEIO_Ganhadores`; esta procedure grava `GanhadoresRodada` por SELECT de Cartelas em três ramos e inclui `Vl_Premio`. A relação é server-side/semântica, não identidade de contrato nem prova de execução do DSX. Consulte AUD-981 e AUD-982 em `docs/audits/`.

## AUD-983 — operandos SQL nativos (2027-01-02)

A concatenação CommandText dos dez builders ligados a `Connection.Execute` foi cruzada com os bytes do PE e os IATs VB6. Oito procedimentos acrescentam o sufixo `Where Id_Rodada = <ID_Rodada>`; `Proc_15_35` tem dois templates recuperados integralmente: um `INSERT INTO Rodada_Jogadas ... SELECT` e um `UPDATE Rodada_Config ... WHERE Rodadas.ID_Rodada = ...`. Os valores runtime não são conhecidos e os prefixos financeiros dos outros oito UPDATEs permanecem parciais. Consulte AUD-983 e os artefatos JSON/CSV.

## AUD-984 — UPDATE Rodadas (2027-01-02)

A análise nativa distinguiu duas famílias de SQL: quatro construtores atualizam sete campos financeiros e quatro atualizam três. Foram confirmadas 40 conversões Currency e 40 normalizações rtcReplace(",", "."). Os nomes e a ordem dos campos e o sufixo ID_Rodada foram recuperados; as expressões de origem dos valores monetários ainda precisam de def-use adicional. Consulte AUD-984 e os artefatos JSON/CSV.

AUD-984 context labels: Proc_15_27..30 use CalcValoresPadraoOLD/ComIR/SemIR/SemIR_ate_26122001; Proc_15_31..34 use CalcValoresPremioGarantido/ComIR/SemIR/SemIR_ate_26122001. These are lexical error-context strings, not independent proof of the calculation formulas.

AUD-984 call graph: only Proc_15_29 and Proc_15_33 have direct named calls in Sorteio.bas (two callsites each), both from Proc_15_24_4C1220. The other six builders have no direct named caller in that listing; this is not proof that they are dead or unreachable through indirect dispatch.

## AUD-985 - formulas dos dois helpers ativos (2027-01-02)

Proc_15_29 (CalcValoresPadraoSemIR) e Proc_15_33 (CalcValoresPremioGarantidoSemIR), os dois helpers nomeados pelo dispatcher, tiveram seus coeficientes Currency recuperados. O caminho padrao usa Vl_ArrecRodada como base, define Vl_IR=0, calcula Meta/Clube a partir do pool 35%, e Bingo/Linha/Acumulado a partir do pool 65%. O caminho garantido usa Qt_Cartelas*Vl_Cartela como base e aplica pisos aos valores atuais de Vl_Bingo e Vl_Linha; o acumulado recebe o incremento de 1% do pool 65%. Consulte AUD-985.

## AUD-986 - registro na tabela de ponteiros de metodo (2027-01-02)

Os oito builders Proc_15_27..Proc_15_34 ocupam os slots 31..38 da tabela de ponteiros de metodo (vtable-like) associada a frmSorteioRandomico em 00415D00. Cada entrada aponta para um stub JMP que leva ao corpo nativo correspondente; o prefixo SUB [ESP+4],0xFFFF imediatamente anterior nao e executado pelo ponteiro da tabela. Portanto, os seis sem chamada direta nomeada no BAS nao devem ser tratados como codigo morto. Ver AUD-986.

## AUD-987 - expressao final do BSTR SQL (2027-01-02)

As formulas dos dois helpers ativos foram ligadas aos templates SQL e a serializacao BSTR. Os campos Currency passam por __vbaStrCy e rtcReplace(",", "."); o ID_Rodada vem de __vbaStrI4(Me+0x70). O BSTR final e armazenado em 004DC094 e consumido por Connection15.Execute. Os artefatos mostram expressoes simbolicas, nao SQL literal com valores de runtime. Ver AUD-987.

## AUD-988 - formulas dos oito builders Rodadas (2027-01-02)

A prova foi estendida aos oito builders registrados na tabela de ponteiros de metodo: 56 coeficientes FMUL, 40 conversoes Currency->BSTR, oito acumuladores Currency e pisos de Vl_Bingo/Vl_Linha nos quatro caminhos garantidos. Somente Proc_15_29 e Proc_15_33 possuem chamadas diretas nomeadas no dispatcher BAS. Consulte AUD-988 para a matriz completa das variantes e os limites da prova.

## AUD-989 - selecao do builder por TipoRodada (2027-01-02)

O campo TipoRodada em Me+0x78 seleciona o builder financeiro: valor 2 usa CalcValoresPadraoSemIR; valores 3 e 4 usam CalcValoresPremioGarantidoSemIR. O helper de rotulos confirma 0=Teste, 1=Especial, 2=Padrao, 3=Premio Garantido e 4=Especial (Premio Garantido). A listagem BAS perdeu os immediates 2/4; para o dispatch, usar o PE nativo. Ver AUD-989.

## AUD-990 - referencias aos slots dos builders (2027-01-02)

A varredura da secao .text encontrou quatro chamadas indiretas: duas para Proc_15_29 e duas para Proc_15_33. Nenhuma referencia de call/jmp foi encontrada nos seis offsets previstos dos outros builders. A relacao de offsets usa dois anchors e permanece inferida para os outros seis; ausencia de chamada nesses slots nao prova inalcancabilidade. Ver AUD-990.

## AUD-991 - SQL simbolico dos oito builders (2027-01-02)

As oito expressoes SQL simbolicas foram cruzadas entre os templates nativos AUD-984, as formulas AUD-988, os sufixos BSTR AUD-983 e o dispatch AUD-989. Os dois caminhos ativos (Proc_15_29/Proc_15_33) coincidem exatamente com AUD-987. Valores de runtime nao foram inventados nem SQL executado. Ver AUD-991.

## AUD-992 - chamadas diretas aos builders Rodadas (2027-01-02)

A varredura E8 rel32 nao encontrou chamadas diretas aos oito prefixos, dispatch entries ou corpos dos builders. Os dois metodos selecionados pelo Proc_15_24 sao chamados indiretamente via vtable (AUD-989/AUD-990). A ausencia de E8 nao exclui outros mecanismos dinamicos. Ver AUD-992.


## Correcao AUD-990 (2027-01-02)

A relacao aritmetica entre indices da tabela AUD-986 e offsets 0x784/0x794 de Proc_15_24 nao e um crosswalk valido. Somente os dois offsets observados estao ancorados; os outros seis slots sao desconhecidos. Nao classificar os seis builders como sem referencias ou inalcancaveis. Ver a versao corrigida de AUD-990 e a qualificacao em AUD-992.

## AUD-994 - nomes dos builders no contexto de erro (2027-01-02)

Os oito nomes simbolicos CalcValores... aparecem em blocos de tratamento de erro, associados a frmSorteioRandomico e ao helper modVBGuard.Proc_16_0_4D89D0. Uma chamada nativa por builder foi confirmada. Esses nomes nao comprovam dispatch dinamico. Os seis slots indiretos restantes continuam nao mapeados. Ver AUD-994.

## AUD-995 - DDL dbBingo e SQL dos oito builders (2027-01-02)

AUD-995 cruza 40 atribuicoes dos oito UPDATEs com o snapshot schema-only dbBingo: 3 campos money NOT NULL com default 0, 4 campos money nullable sem default declarado, ID_Rodada int IDENTITY como PK clustered e TipoRodada tinyint NOT NULL default 0. Snapshot schema-only; nao representa garantia sobre o banco em producao. Nenhum SQL foi executado.

## AUD-996 - consultas Recordset e origem dos operandos (2027-01-02)

AUD-996 decodifica seis BSTRs SQL e reconcilia oito Recordsets: quatro builders padrao e quatro garantidos. B/G = Qt_Cartelas * Vl_Cartela em Rodadas, alias Vl_ArrecRodada; A/AL = Rodada_Config.Vl_Acumulado; LI/BI = Rodada_Config.Vl_Linha/Vl_Bingo. Corrige a atribuicao anterior a Rodadas.Vl_Acumulado. A DDL permite NULL e nao impõe linha unica em Rodada_Config; cardinalidade e conversao Null permanecem riscos. Nenhum SQL foi executado.

## AUD-997 - sincronizacao condicional do acumulado (2027-01-02)

Proc_15_35 (contexto FinalizarVenda) copia Rodadas.Vl_Acumulado para Rodada_Config.Vl_Acumulado via Connection.Execute, mas somente para TipoRodada 2/3. TipoRodada 4 desvia. O UPDATE nao possui join predicate para Rodada_Config e nao cria linha. A ordem em relacao aos builders e o caminho alternativo para TipoRodada 4 continuam abertos. Ver AUD-997.

## AUD-998 - ciclo de vida de Rodada_Config (2027-01-02)

AUD-998 fecha escritores e consumidores: frmConfigGeralRodada atualiza 13 campos; sp_AtuInfoRodada_Config carrega parâmetros da Programacao; sp_SORTEIO_Ganhadores zera acumulado após prêmio de 15 bolas; Proc_15_35 sincroniza Rodadas -> Rodada_Config apenas para TipoRodada 2/3; sp_NovaRodada consome a configuração. O esquema não impõe singleton (sem PK/UNIQUE), todos os updates de configuração não têm WHERE e não foi localizado INSERT para criar a linha. O seed inicial continua em aberto. Ver AUD-998.

## AUD-999 - identidade do formulario global e slots 0x714/0x2B0 (2027-01-02)

AUD-999 reconcilia o global `004DC0FC` / descriptor `004151B0`: os usos de `Show` (+0x2B0) e `AtuInfoRodada` (+0x714) identificam com alta confianca a instancia global de `frmSorteioRandomico`. Corrige a atribuicao anterior a `Cartela15.ctrlCartela15` em AUD-243/AUD-894. O slot +0x714 apos a montagem do SQL-like em `cmdAtualizar` e refresh da interface, nao `Connection.Execute`; persistencia SQL continua sendo evidenciada separadamente. ABI exata do Show, IID privado e semantica completa do descriptor seguem pendentes. Ver `docs/audits/AUD-999-GLOBAL-FORM-OBJECT-IDENTITY-SLOTS-714-2B0-20270102.md`.

## AUD-1000 - execucao nativa do UPDATE Rodada_Config (2027-01-02)

AUD-1000 fecha a cadeia do handler `cmdAtualizar`: o BSTR final em `004DC094` e gravado por `__vbaStrVarMove` e consumido por `ADODB.Connection.Execute` em `0047CC08` (conexao global `004DC0A8`, slot `+0x40`). O UPDATE grava 13 campos sem WHERE. A chamada seguinte em `0047CF81` e `AtuInfoRodada` no formulario global `004DC0FC`, refresh de interface, nao execucao SQL. A tabela continua sem garantia DDL de singleton e a criacao da linha inicial permanece desconhecida. Ver AUD-1000.
