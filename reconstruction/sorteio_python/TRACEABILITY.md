# Rastreabilidade — projeto Python

| Implementação | Evidência | Confiança | Limitação |
|---|---|---|---|
| Entrada no domínio uint32 | Operando `CMP dword ptr [EBP-0x19C]` | Alta | Origem/semântica de domínio desconhecida |
| 3 → `TARGET_004D1872` | VA `004D1845–004D184C` | Alta | Efeitos do ramo não implementados |
| 4 → `TARGET_004D19D6` | VA `004D184E–004D1855` | Alta | Efeitos do ramo não implementados |
| 5 → `TARGET_004D19E7` | VA `004D185B–004D1862` | Alta | Efeitos do ramo não implementados |
| padrão → `TARGET_004D19F6` | VA `004D1868` | Alta | Efeitos do destino não implementados |
| rejeição de bool/não inteiro/faixa inválida | Decisão de robustez da API Python | Projeto | Não é comportamento alegado do binário |

| inicialização textual de 1..90 | AUD-370, VA 004BC88B–004BC93E | Alta | Vetor interno sem tipo VB6 completo |
| trocas descendentes | AUD-370, VA 004BC945–004BCB59 | Alta para o padrão de trocas | Mapeamento `Fix(i*Rnd)+1` e RNG 24-bit implementados (AUD-372/AUD-376/AUD-377) |
| incremento e leitura sequencial | AUD-369/AUD-370, VA 004D082D–004D08E5 | Alta | Helpers Variant/COM não simulados |

A validação de entrada Python é uma proteção da nova API, não uma afirmação sobre a validação feita pelo executável original. Slots COM, HRESULT e limpeza de temporários continuam apenas documentados na AUD-360, sem implementação especulativa.


## RNG legado (AUD-376)

| Componente | Evidência | Estado |
|---|---|---|
| LCG 24-bit | MSVBVM60 6.00.9782, rtcRandomNext RVA 0xDC234 | Implementado; teste de transição aprovado |
| Saída Single | estado × 2^-24 | Implementado |
| Randomize sem argumento | AUD-380: KERNEL32!GetLocalTime → SYSTEMTIME; AUD-376: Single e mistura de bits | Implementado; seed inicial 0x00050000 conforme AUD-378 |
| Inicialização do estado por contexto/thread | AUD-378/AUD-380: construtor, alocador, membro +0x2C e KERNEL32!TlsGetValue | Seed padrão 0x00050000 confirmada; vetores de estado e Timer aprovados (AUD-379) |

## AUD-664 — evidência lifecycle VB6
`lifecycle_repository.py` agora documenta que VA `004A3EE0` (`Rotinas.Proc_14_2_4A3EE0`) contém `sp_FinalizaRodada` e VA `004AA570` (`Rotinas.Proc_14_9_4AA570`) contém `sp_InterrompeRodada`. A correspondência para `sp_RestartaVendaRodada` não foi estabelecida. São correlações por VA e string, não prova do contrato COM ou da semântica server-side.

## AUD-666 — reinício de venda
O módulo `lifecycle_repository.py` documenta a terceira correlação: VA `004AAF50`, `Rotinas.Proc_14_10_4AAF50`, string `sp_RestartaVendaRodada`. A resolução por VA não valida o dispatcher COM nem o servidor.

## AUD-667 — contrato ADO lifecycle
`sp_FinalizaRodada`, `sp_InterrompeRodada` e `sp_RestartaVendaRodada` são inventariadas como StoredProc com `ID_Rodada/adInteger/Input/size 4`. O restart é chamado condicionalmente e `arg_C` é uma guarda Int16 signed zero/não-zero; semântica de negócio não estabelecida. Docstring no adapter atualizada, sem alteração funcional.


## AUD-668–AUD-670 — reconciliação com o relatório mestre de 24/12
- AUD-668 compara as árvores Git das branches `docs/relatorio-mestre-reconstrucao-20261224` e `docs/aud-242-form-descriptor-20261228`; não houve merge nem cópia em massa.
- AUD-669 confronta os helpers históricos `round_lifecycle.py`, `phase_transition.py`, `prize_allocation.py` e `ticket_projection.py` com a evidência VB6/ADO posterior. Os três planos de lifecycle (finalizar, interromper e reiniciar venda) têm correspondência documental; CANCEL permanece distinto e sem callsite SQL correspondente comprovado.
- O plano histórico de interrupção simplifica o escopo do UPDATE de `Rodada_Config` (sem WHERE no SQL transcrito). Não portar esse helper como reprodução integral do SQL.
- AUD-670 registra que o export SQL primário citado por AUD-387 não está presente na árvore da branch atual. Os efeitos SQL são, portanto, evidência documental ainda sem readback primário independente neste snapshot.
- Os helpers históricos de fase, rateio e cartelas permanecem não portados; validar fontes SQL/VB6 primárias antes de promover regras a código executável.


## AUD-672 — rastreamento do fluxo de prêmios
O procedimento `frmSorteioRandomico.Proc_15_40_4D1D50` constrói consulta sobre `GanhadoresRodada`/`Jogador` e um UPDATE aditivo de `Jogador.Premios` por `Cd_Jogador`. O executor permanece em chamadas `Unknown_VTable_Call`; não foi atribuído a `qryBINGO`, `RotinasSQL` ou `Proc_00487650`. Nenhuma regra de rateio/transação foi inferida e nenhuma lógica foi portada. Ver `docs/audits/AUD-672-RASTREAMENTO-EXECUTOR-COM-PREMIOS-4D1D50-20261230.md`.


## AUD-674 — refinamento da lacuna COM de prêmios
A leitura de `RotinasSQL` (objeto 3) identificou rotinas de formatação de controles, formatação de datas e validação de versão/licenciamento; não há chamada nominal desse objeto em `Proc_15_40_4D1D50`. Portanto, sua presença no inventário não prova que execute a consulta de `GanhadoresRodada` ou o UPDATE de `Jogador.Premios`. O objeto criado via `__vbaNew(0041A6ECh)` e os métodos vtable usados no fluxo continuam sem identidade. Ver `docs/audits/AUD-674-REFINAMENTO-RASTREAMENTO-COM-PREMIOS-20261230.md`; sem portabilidade funcional.


## AUD-676 — proveniência SQL cross-branch
A verificação da branch `docs/relatorio-mestre-reconstrucao-20261224` encontrou apenas três arquivos SQL do protótipo isolado `src/draw_engine` (schemas RebuildDraw), não o export legado dbBingo. A branch atual continua sem arquivos SQL primários; `sp_SORTEIO_Ganhadores` e o schema original de `GanhadoresRodada` permanecem sem fonte primária verificável. Não copiar schemas do protótipo como contrato legado. Ver `docs/audits/AUD-676-VERIFICACAO-CRUZADA-PROVENIENCIA-SQL-GANHADORES-20261230.md`.


## AUD-678 — callsite temporal e identidade COM
`Proc_15_45_4D64C0`, chamada após o fluxo de ganhadores, trata cálculo temporal e apresentação de `lblProxSorteio`; em um ramo monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...` encaminhado por vtable não identificada. Isso não identifica executor nem transação e não prova relação com a persistência de prêmios. `__vbaNew(0041A6ECh)` aparece em muitos callsites, mas o endereço sozinho não identifica ProgID/CLSID/interface ou papel. Sem portabilidade funcional. Ver `docs/audits/AUD-678-CALLSITE-PROXIMO-TURNO-LIMITES-CLASSE-COM-20261230.md`.


## AUD-680 — crosswalk de atualização temporal
Identificado segundo callsite que monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...`: `tmrHora_Timer` (entrada VA `004B7C50`, encaminhamento por vtable desconhecida em `004B889D`), além de `Proc_15_45_4D64C0` (VA `004D64C0`, encaminhamento em `004D6824`). Ambos permanecem sem executor/conexão/transação comprovados. `Proc_15_44_4D5EC0` é chamada por múltiplos fluxos de apresentação/programação, mas seus slots internos não foram resolvidos. Não equiparar `Dt_IniProxSorteio` (propriedade do formulário) a `Rodada_Config.Dt_ProxTurno`. Sem portabilidade funcional. Ver `docs/audits/AUD-680-CROSSWALK-ATUALIZACAO-DT-PROX-TURNO-20261230.md`.


## AUD-682 — programação e atualização temporal
A análise estática registra acessos late-bound a `ID_Programacao` e apresentação de `ProximaProgramacao`, além de dois callsites com montagem textual de UPDATE para `Rodada_Config.Dt_ProxTurno` e executor COM não identificado. A lista de propriedades contém nomes separados (`ID_ProgramacaoAtual`, `ID_ProxProgramacao`, `Cd_RodadaProgramacao`, `Cd_RodadaProxProgramacao`, `Dt_IniProxSorteio`); não presumir sinonímia ou regra de seleção. Nenhuma lógica Python foi portada ou alterada. Ver `docs/audits/AUD-682-ANALISE-CRUZADA-PROGRAMACAO-PROXIMA-PROGRAMACAO-20261230.md`.


## AUD-684 — limites dos testes offline e transação do adapter
Os testes com mock validam allowlist, chamada ODBC, `autocommit=True`, retorno `rowcount` e fechamento de recursos, mas não comprovam comportamento do driver/servidor nem transação legada. A docstring/comentário de `lifecycle_repository.py` foi esclarecida para identificar `autocommit=True` como decisão do adapter, não fato histórico. Ver `docs/audits/AUD-684-REVISAO-ESTATICA-COBERTURA-TESTES-ADAPTERS-20261230.md`.


## AUD-686 — divergência FimRodada ADO/SQL
O contrato ADO legado registra `FimRodada/adInteger/OUTPUT`; a assinatura SQL documentada usa `smallint OUTPUT`. O adapter Python mantém a variável SQL `smallint` e conversão VB6, mas mocks não provam o copyback ODBC/ADO. Não alterar o inventário do cliente para refletir o tipo SQL. Ver `docs/audits/AUD-686-RECONCILIACAO-TIPO-FIMRODADA-ADO-SQL-20261230.md`.

## AUD-688 — limite do contrato e copyback
Os mocks do adapter Python não validam o copyback ADO original, a direção/tipagem efetiva de `FimRodada`, nem o executor COM dos updates de `Dt_ProxTurno`. Os campos de programação e datas permanecem distintos até obtenção das fontes primárias. Ver `docs/audits/AUD-688-ANALISE-SP-SORTEIO-PROGRAMACAO-ADO-COPYBACK-20261230.md`.

## AUD-690 — consulta de programação futura não portada
A consulta VB6 de até oito programações futuras foi localizada, mas a associação entre resultado, `rsAcompProgramacao`, `ProximaProgramacao` e `ID_ProxProgramacao` não foi demonstrada. O significado do filtro `Situacao <> 2` permanece desconhecido. Não portar seleção de próxima programação por inferência. Ver `docs/audits/AUD-690-CROSSWALK-PROGRAMACAO-FUTURA-PROX-20261230.md`.

## AUD-692 — seleção de programação não portada
O VB6 consulta `Programacao` por data e expõe `Dt`, `Cd_Rodada` e `ID_Programacao` na grade de seleção; a confirmação é delegada a slot COM desconhecido. Não portar seleção/persistência por inferência. O DELETE por intervalo e o INSERT encontrado em outro procedimento não têm ligação de callgraph demonstrada. Ver `docs/audits/AUD-692-FLUXO-FORM-SELEC-E-PROGRAMACAO-DIARIA-20261230.md`.

## AUD-694 — matriz de cobertura e lacunas de integração
Os testes Python com mocks verificam allowlists, validação, chamadas ODBC simuladas, `autocommit=True`, outputs fake e fechamento de recursos. Não validam driver/servidor, `rowcount`, transação, outputs reais ou copyback ADO/COM. O caso de sucesso de `sp_SORTEIO` usa um único resultado fake e não cobre saídas numéricas nulas/extremas. Nenhum teste foi executado nesta auditoria. Ver `docs/audits/AUD-694-MATRIZ-COBERTURA-OFFLINE-SP-SORTEIO-LIFECYCLE-20261230.md`.

## AUD-696 — conversão dos outputs e casos-limite
O adapter converte outputs numéricos por `to_vb6_i2`, booleano por `to_vb6_boolean` e `Cartela None` para vazio. Os testes não cobrem outputs numéricos `None`, overflow no mapeamento completo ou coerções/arredondamento do provider. A diferença `adInteger`/`smallint` para `FimRodada` permanece aberta. Não criar fallback sem contrato primário. Ver `docs/audits/AUD-696-REVISAO-CONVERSAO-OUTPUTS-SP-SORTEIO-EDGE-CASES-20261230.md`.

## AUD-698 — proveniência primária ausente
O inventário Git não encontrou export SQL, projeto/designer VB6 original, FRX ou fontes originais de controles/classes. Binários e OCX presentes não foram executados nem usados para inferir contratos. A reconstrução Python permanece condicionada à obtenção de fontes primárias para validar SQL, COM/ADO e comportamento legado. Ver `docs/audits/AUD-698-INVENTARIO-ARTEFATOS-PRIMARIOS-COM-SQL-20261230.md`.

## AUD-700 — fontes adicionais e proveniência
A busca em outras branches localizou formulários FRM/FRX recuperados, VBP com metadados do VB Decompiler, binários OCX e TLBs estáticos com hashes. Isso amplia a base de evidências, mas não comprova fontes autorais originais nem resolve todos os contratos COM. Export de catálogo `dbBingo_Origem_2004` está incompleto: 85 corpos de módulos SQL precisam de reexportação sem truncamento. `dbBingo_AUDIT` é snapshot distinto. Ver `docs/audits/AUD-700-RECONCILIACAO-ARTEFATOS-EM-OUTRAS-BRANCHES-20261230.md`.

## AUD-702 — recuperação de SQL e limites de proveniência
Encontrado schema completo da cópia de teste e 41 corpos de procedures em outra branch; 31 triggers são documentadas como extraídas diretamente de `dbBingo_Origem_2004` com hashes. A identidade exata dos corpos das procedures com a origem ainda não foi comprovada. Não assumir equivalência entre cópia de teste e origem nem aplicar correções. Ver `docs/audits/AUD-702-RECUPERACAO-SCHEMA-PROCEDURES-TRIGGERS-SQL-20261230.md`.

## AUD-704 — sentinels de outputs cobertos
Os corpos SQL disponíveis definem fallbacks para outputs e `FimRodada` 0/-1. O teste de contrato foi ampliado para validar `Cd_Jogada`, `Qt_JogadoresParaBater=-1`, `Cartela=''` e `FimRodada=-1`, além do caso 0. Teste não executado nesta revisão. A proveniência dos corpos SQL com a origem ainda é uma pendência. Ver AUD-704.

## AUD-706 — limite do adapter Python frente à semântica SQL
Python permanece thin adapter e não replica lógica de sorteio/premiação. A procedure conta bolas ativas + 1; cancelamento usa XOR e marca a bola cancelada. R100 reproduz corrida concorrente de sequência na cópia de teste. Não corrigir algoritmo/atomicidade no adapter sem contrato aprovado; proveniência exata da procedure com origem ainda aberta. Ver AUD-706.

## AUD-708 — lifecycle e programação
O adapter Python continua com três operações comprovadas por VA: finalizar, interromper e reiniciar venda. `sp_NovaRodada` e `sp_PausaRodada` têm SQL disponível, mas não foram adicionadas ao adapter porque seus contratos VB6/ADO não foram estabelecidos. A trigger `tr_NovaRodada` associa programação por `Data = Dt_IniSorteio`, com comparação datetime/smalldatetime e sem prova de regra por dia. Ver AUD-708.

## AUD-709 — cobertura e limites de triggers
Sete triggers têm evidência de teste em SQL Server 2008 R2 SP3; o workflow R100 do schema SQL Server 2022 não instala triggers. Os testes com application lock usam wrapper de teste e não mudam `sp_SORTEIO`. `TipoOperacao=1` em `tr_SacaPremiacao` e 24 triggers adicionais permanecem sem cobertura comportamental. Ver AUD-709.


## AUD-711 — limites da reconstrução de venda e premiação
A semântica SQL recuperada relaciona venda de cartelas, conversão de prêmio e bônus, mas não há contrato VB6/ADO independente para os parâmetros efetivos de sp_Creditos/sp_BonusCompraConversao, nem callgraph comprovado para os eventos de venda. Os testes históricos downstream cobrem venda normal, arredondamento e saque tipo 4; não cobrem conversão tipo 1, venda antecipada ou entradas multi-row. Não portar cálculo, saldo, tributação ou bônus para Python/C# nem criar adapters até recuperar callsite e binder verificáveis. Ver docs/audits/AUD-711-VENDA-CARTELAS-PREMIACAO-CONVERSAO-20261230.md.


## AUD-712/AUD-713 — correção de classificação sp_Creditos
A referência textual sp_Creditos em frmSorteioRandomico.frm pertence a descritor de formulário e não prova chamada ADO. Nenhum contrato de venda/conversão foi identificado; não adicionar lógica correspondente ao Python/Qt. Ver AUD-713.



## AUD-714 — binder ADO sp_Creditos
O Form_Load recuperado prepara comando ADO sp_Creditos e seis parâmetros, mas não há Execute/callsite posterior nem valores finais provados. O adapter Python/Qt permanece sem lógica de venda/conversão. AUD-713 supersedida; ver AUD-714.

## AUD-715 — compra de cartelas
O binder VB6 `sp_EfetivaCompraCartelas` e dois callsites foram localizados; parâmetros e flags estão documentados em AUD-715. Python/Qt permanece sem lógica de venda, débito/crédito ou pré-venda, pois o corpo SQL disponível não foi comprovado contra a origem e os efeitos continuam server-side. Ver AUD-715.

## AUD-716/AUD-717 — referências VA do módulo VB6
O inventário de `Sorteio.txt` registra 142 entradas VA; `Sorteio.bas` contém 24.110 rótulos `loc_` distintos e 37 tokens `Proc_` distintos, catalogados em AUD-716/AUD-717. A cobertura é lexical e limitada aos arquivos citados, não uma recuperação integral de xrefs binárias/indiretas. Nenhuma lógica de venda, crédito ou conversão foi adicionada ao Python/Qt; manter a separação até que os callgraphs e contratos de origem estejam demonstrados.

## AUD-718 — cross-reference lexical Proc
O texto decompilado contém 120 símbolos `Proc_` distintos, com 1.032 ocorrências e 949 linhas de referência fora de declarações. A lista não constitui xref binária completa nem autoriza portar lógica para Python/Qt. Ver AUD-718.

## AUD-719 — mapeamentos estáticos de slots VA
O módulo de links recuperado contém 49 associações slot→VA e seis associações de chamadas prioritárias→destino. Elas não provam dispatch COM dinâmico nem contrato funcional para Python/Qt. Ver AUD-719.

## AUD-720/AUD-721 — inventário lexical dos módulos VB6
Foram varridos 25 arquivos de código recuperado: 14 contêm os padrões de rótulo `loc_` e/ou chamada direta `call` pesquisados; 11 não os contêm. Os catálogos não abrangem chamadas indiretas nem referências de dados sem marcador. Nenhuma lógica de venda/conversão foi adicionada ao Python/Qt. Ver AUD-720 e AUD-721.

## AUD-722 — catálogo consolidado de referências VA
AUD-722 consolida 98.314 VAs únicos no núcleo CSV; com os 18 VAs novos de agenda em AUD-723, a união é de 98.332 VAs únicos. AUD-724 acrescenta 32 contextos de binder/lifecycle para endereços já catalogados. A cobertura é estática e lexical; não comprova referências binárias indiretas nem semântica de runtime. Nenhuma lógica foi portada ao Python/Qt a partir de endereços isolados. Ver `docs/audits/AUD-722-CATALOGO-CONSOLIDADO-REFERENCIAS-VA-20261230.md`.

## AUD-723 — suplemento de thunks/callsites da agenda
AUD-723 lista 18 thunks de acesso a campo, 16 callsites e cinco destinos distintos em um módulo VB6 recuperado. São evidências estáticas, sem validação dinâmica de ABI ou dispatch COM. Nenhuma lógica foi portada ao Python/Qt a partir desses endereços; manter as pendências de xref e semântica. Ver `docs/audits/AUD-723-REFERENCIAS-VA-AGENDA-THUNKS-CALLSITES-20261230.md`.

## AUD-724 — contextos de binder e lifecycle
AUD-724 relaciona 32 VAs de binders ADO, parâmetros, callsites de compra, Execute, retorno VARIANT e procedures de lifecycle. São evidências estáticas; não autorizam portar semântica não comprovada para Python/Qt. Permanecem pendentes o Execute/callsite de `sp_Creditos`, a validação SQL de origem e as xrefs COM/PE. Ver `docs/audits/AUD-724-VA-BINDERS-ADO-E-LIFECYCLE-20261230.csv`.

## AUD-725 — xrefs PE REL32
AUD-725 registrou 1.543 arestas REL32 validadas estaticamente em 142 procedimentos (1.054 `call`, 489 `jmp`). A validação confirma bytes/opcodes e destinos recalculados, mas não cobre chamadas COM indiretas, callbacks ou referências de dados. Nenhuma lógica foi portada ao Python/Qt a partir dessas arestas isoladas. Ver `docs/audits/AUD-725-XREF-REL32-PE-20261230.md`.

## AUD-726 — MethodLinks PE/COM
AUD-726 mapeia 122 MethodLinks de dez formulários: 104 destinos nativos coincidem com entradas de procedimento e 18 são thunks de campo. As divergências de nomes e contratos de ABI/runtime continuam pendentes; nenhuma lógica foi portada ao Python/Qt. Ver `docs/audits/AUD-726-FORM-METHODLINKS-PE-122-20261230.md`.

## AUD-727 — callsites COM por vtable
AUD-727 cataloga 502 callsites COM indiretos, validados como instruções `call` e associados a intervalos de procedimento. IID/assinatura de dois casos e dispatch runtime permanecem pendentes. Ver `docs/audits/AUD-727-COM-VTABLE-CALLSITES-20261230.md`.

## AUD-728 — accessors de controles
AUD-728 registra 306 callsites de acesso a controles validados nos mapas PE. A semântica do receiver/slot e o caso `offset_only_candidate` permanecem pendentes; nenhuma lógica foi portada ao Python/Qt. Ver `docs/audits/AUD-728-ACCESSOR-CALLSITES-20261230.md`.

## AUD-729 — chamadas indiretas ME/slot
AUD-729 cataloga 61 chamadas indiretas por receiver+slot, validadas por bytes, slot e correlação MethodLink. O receiver efetivo, ABI e semântica runtime não estão provados; nenhuma lógica foi portada ao Python/Qt. Ver `docs/audits/AUD-729-ME-SLOT-INDIRECT-CALLS-20261230.md`.

## AUD-730 — candidatos de VA e fronteira do runtime
AUD-730 preserva 40 DWORDs sem def-use, 34 candidatos DSX sem callsite provado e 21 assinaturas do runtime em imagem separada. Nenhuma lógica foi portada ao Python/Qt a partir desses candidatos; VAs externos não são VAs do aplicativo. Ver `docs/audits/AUD-730-VA-CANDIDATES-AND-RUNTIME-SIGNATURES-20261230.md`.

## AUD-731 — callsites ADO com slot físico validado
AUD-731 registra 113 calls ADO com opcode `FF /2` e slot físico confirmados. A disposição dos argumentos, defaults, out parameters e retorno permanece sem prova física; nenhuma lógica foi portada ao Python/Qt. Ver `docs/audits/AUD-731-ADO-VTABLE-CALLSITES-20261230.md`.
