# Sorteio em C# — reconstrução parcial

Projeto .NET 8 independente com classificador parcial do frame VA `0x004D0750`, sequência estrutural de 90 bolas, RNG VB6 reconstruído e adaptador dbBingo protegido.

## Executar

```sh
dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj -- --self-test
```

O modo `--self-test` cobre valores 3, 4, 5, casos padrão, conversões VB6, mapeamento Single, recorrência LCG e invariantes do vetor de 90 bolas. AUD-616 registra build Release com 0 avisos/erros e self-test aprovado em SDK 8.0.428/runtime .NET 8.0.34 nativos, sem roll-forward (target net8.0). AUD-613 documenta a validação anterior com runtime .NET 10 e roll-forward, superada pela execução nativa posterior.

## Sequência de bolas (AUD-370)

`LegacyBallSequence` inicializa os textos `1..90`, aplica trocas descendentes com índice injetado e avança o contador antes de ler o próximo slot. `LegacyVb6Random` implementa a recorrência 24-bit, a mistura do Timer e a seed padrão 0x00050000 identificadas em MSVBVM60 6.00.9782. AUD-378 correlaciona o construtor, o membro +0x2C e o accessor TLS; AUD-379 registra vetores determinísticos e validação.

## Mapeamento confirmado

| DWORD | Destino VA |
|---:|---:|
| 3 | `0x004D1872` |
| 4 | `0x004D19D6` |
| 5 | `0x004D19E7` |
| demais | `0x004D19F6` |

## Limites

Isto não é o fonte original nem uma aplicação Sorteio funcional. Os efeitos dos blocos, a semântica de negócio do DWORD, os contratos COM dos slots `+0x1C` e `+0x44`, e alguns helpers IAT continuam sem identificação independente. Nenhum desses comportamentos é inventado neste projeto.

Evidência primária: `docs/audits/AUD-360-DECODIFICACAO-RAMOS-LIMPEZA-FRAME-4D0750-20261229.md` e disassembly/xrefs em `decompiler/00_SORTEIO_FRAME_4D0750/output/`.


| Integração SQL C# | AUD-363; definição exportada de dbo.sp_SORTEIO | Alta para assinatura | Adaptador chama a procedure; sem execução SQL; build e self-test C# aprovados em staging |
| Parâmetros de entrada/saída | @Id_Rodada int; @BolaSorteada tinyint; @Cancelar int; quatro parâmetros OUTPUT | Alta | Contrato recuperado do módulo SQL, não do slot COM 004D0750 |
| Guarda de escrita CLI | --confirm-write e variável de ambiente | Projeto | Segurança adicional da aplicação nova, não comportamento VB6 |


## RNG legado (AUD-376)

| Componente | Evidência | Estado |
|---|---|---|
| LCG 24-bit | MSVBVM60 6.00.9782, rtcRandomNext RVA 0xDC234 | Implementado; testes de transição aprovados |
| Saída Single | estado × 2^-24 | Implementado |
| Randomize sem argumento | AUD-380: KERNEL32!GetLocalTime → SYSTEMTIME; AUD-376: Single e mistura de bits | Implementado; seed inicial 0x00050000 conforme AUD-378 |
| Inicialização do estado por contexto/thread | AUD-378/AUD-380: construtor, alocador, membro +0x2C e KERNEL32!TlsGetValue | Seed padrão 0x00050000 confirmada; vetores de estado e Timer aprovados (AUD-379) |

## AUD-664 — evidência lifecycle VB6
- `RoundLifecycleRepository.FinalizeRoundAsync`: anotado com `Rotinas.Proc_14_2_4A3EE0`, VA `004A3EE0`, cujo corpo contém a string `sp_FinalizaRodada`.
- `RoundLifecycleRepository.InterruptRoundAsync`: anotado com `Rotinas.Proc_14_9_4AA570`, VA `004AA570`, cujo corpo contém `sp_InterrompeRodada`.
- `RestartSaleAsync`: explicitamente marcado como sem rotina VB6 correspondente estabelecida até AUD-664.
- As anotações não resolvem slots COM nem comprovam execução/semântica SQL. Os testes offline existentes verificam apenas o despacho do adapter.

## AUD-666 — reinício de venda
`RoundLifecycleRepository.RestartSaleAsync` agora registra `Rotinas.Proc_14_10_4AAF50`, VA `004AAF50`, cujo corpo contém `sp_RestartaVendaRodada`. A correlação é nominal/por VA; os slots COM e o contrato efetivo permanecem pendentes.

## AUD-667 — contrato ADO lifecycle
Os três binders lifecycle usam `ID_Rodada`, `adInteger`, Input, tamanho 4. O call site de restart em torno de VA `004BBF3B` é condicional; AUD-392 descreve `arg_C` como ponteiro para Int16 signed usado como guarda zero/não-zero, sem semântica de negócio conhecida. Comentários XML no adapter refletem essa evidência sem alterar execução.


## AUD-668–AUD-670 — reconciliação com o relatório mestre de 24/12
- AUD-668 compara as árvores Git das branches `docs/relatorio-mestre-reconstrucao-20261224` e `docs/aud-242-form-descriptor-20261228`; não houve merge, cherry-pick ou cópia em massa.
- AUD-669 confirma correspondências documentais entre os três adapters lifecycle e os binders VB6 (finalizar `004A3EE0`, interromper `004AA570`, reiniciar venda `004AAF50`), sem provar contratos COM completos ou execução SQL.
- O plano histórico CANCEL (`sp_CancelaRodada`) não está correlacionado ao callsite VB6 do botão cancelar, que alcança a rotina de interrupção; manter operações separadas.
- O helper de interrupção histórico não representa o escopo global do UPDATE sem WHERE em `Rodada_Config`; não usar como equivalente integral.
- AUD-670 registra ausência do export SQL primário citado por AUD-387 na árvore atual. Os efeitos de procedure permanecem documentados por auditoria, mas não foram revalidados diretamente contra o export primário neste snapshot.
- Nenhum adapter funcional foi alterado nesta reconciliação. Os testes atuais são testes offline de contrato/dispatch e não provam semântica de servidor.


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
A análise estática encontrou `ID_Programacao` em operações COM late-bound dentro de `Proc_15_46_4D6DA0` e apresentação de `ProximaProgramacao`; `tmrHora_Timer` e `Proc_15_45_4D64C0` montam texto de UPDATE para `Rodada_Config.Dt_ProxTurno`, mas ambos usam vtable desconhecida. `ID_ProgramacaoAtual`, `ID_ProxProgramacao`, `Cd_RodadaProgramacao`, `Cd_RodadaProxProgramacao` e `Dt_IniProxSorteio` aparecem como propriedades distintas. Nenhum mapeamento de schema/DTO ou lógica C# foi inferido ou alterado. Ver `docs/audits/AUD-682-ANALISE-CRUZADA-PROGRAMACAO-PROXIMA-PROGRAMACAO-20261230.md`.


## AUD-684 — limites dos testes offline e transação do adapter
A revisão estática confirma que o harness C# testa despacho lifecycle por seam injetado e construção desconectada de `dbo.sp_SORTEIO`; não abre conexão nem executa procedures. O comentário XML de `RoundLifecycleRepository` esclarece que cada chamada abre conexão sem transação cliente explícita, uma decisão do adapter novo e não evidência do limite transacional VB6. Ver `docs/audits/AUD-684-REVISAO-ESTATICA-COBERTURA-TESTES-ADAPTERS-20261230.md`.


## AUD-686 — divergência FimRodada ADO/SQL
O binder VB6 declara `FimRodada/adInteger/OUTPUT`, mas a assinatura SQL documentada declara `@FimRodada smallint OUTPUT`. O adapter C# usa `SqlDbType.SmallInt`, representando a camada SQL; o teste desconectado não comprova compatibilidade com o copyback ADO original. Manter a distinção até validação controlada de provider. Ver `docs/audits/AUD-686-RECONCILIACAO-TIPO-FIMRODADA-ADO-SQL-20261230.md`.

## AUD-688 — limite do contrato e copyback
A chamada C# reconstruída de `sp_SORTEIO` não valida o copyback do binder ADO original: os tipos SQL documentados e o teste desconectado não identificam os slots COM nem a direção efetiva dos parâmetros legados. A seleção de programação e a persistência temporal continuam sem contrato comprovado; não inferir equivalência entre IDs ou campos de data. Ver `docs/audits/AUD-688-ANALISE-SP-SORTEIO-PROGRAMACAO-ADO-COPYBACK-20261230.md`.

## AUD-690 — consulta de programação futura não portada
A consulta VB6 `SELECT TOP 8` de programação futura está documentada, mas não há prova da associação do resultado com `ID_ProxProgramacao` ou `ProximaProgramacao`, nem do significado de `Situacao = 2`. Não implementar seleção automática equivalente no C# até resolver executor, consumo do recordset e contrato primário do banco. Ver `docs/audits/AUD-690-CROSSWALK-PROGRAMACAO-FUTURA-PROX-20261230.md`.

## AUD-692 — seleção de programação não portada
O VB6 possui tela seletora que consulta programações por data e apresenta `Dt`, `Cd_Rodada` e `ID_Programacao`; a confirmação chama slot COM não identificado. Não implementar seleção ou persistência equivalente em C# até resolver o destino do slot e o contrato SQL primário. A rotina de atualização diária contém DELETE por intervalo, mas o INSERT localizado não foi associado ao mesmo fluxo. Ver `docs/audits/AUD-692-FLUXO-FORM-SELEC-CONFIG-E-PROGRAMACAO-DIARIA-20261230.md`.

## AUD-694 — matriz de cobertura e lacunas de integração
O harness C# testa dispatch lifecycle via seam e `sp_SORTEIO` com `SqlCommand` desconectado; não abre conexão nem valida provider/SQL Server, transação, outputs reais ou copyback COM/ADO. A cobertura de `DBNull` é demonstrada apenas para `Cartela`; não há cobertura de outputs numéricos ausentes/limites. Nenhuma execução de build/teste foi feita nesta auditoria. Ver `docs/audits/AUD-694-MATRIZ-COBERTURA-OFFLINE-SP-SORTEIO-LIFECYCLE-20261230.md`.

## AUD-696 — conversão dos outputs e casos-limite
`ReadResult` converte dois outputs numéricos por `Convert.ToInt16`, `FimRodada` por `Convert.ToBoolean` e `DBNull Cartela` para vazio. O harness não cobre outputs numéricos `DBNull`, overflow via `ReadResult` nem coerções de tipos do provider. O tipo `SmallInt` de `@FimRodada` permanece não conciliado com o registro ADO `adInteger`; não alterar sem contrato primário. Ver `docs/audits/AUD-696-REVISAO-CONVERSAO-OUTPUTS-SP-SORTEIO-EDGE-CASES-20261230.md`.

## AUD-698 — proveniência primária ausente
O inventário Git não encontrou export SQL nem projeto/designer VB6 original, FRX ou typelibs verificáveis. Binários legados estão versionados, mas não foram carregados/executados e não provam contratos COM/ADO. Os adapters C# permanecem reconstruções com contrato parcialmente documentado, não integração validada. Ver `docs/audits/AUD-698-INVENTARIO-ARTEFATOS-PRIMARIOS-COM-SQL-20261230.md`.

## AUD-700 — evidências VB6/COM/SQL em branches de auditoria
Em `audit/dbbingo-origem-2004-20261215` há VBP/FRM/FRX recuperados/decompilados, binários OCX, TLBs verificáveis de MS ADORuntime/ADO e metadados de interfaces. Não tratar fontes CLS/CTL reconstruídas como implementação original. O catálogo `dbBingo_Origem_2004` lista 41 procedures e outros módulos, mas os 85 corpos SQL permanecem truncados/não recuperados integralmente. Ver `docs/audits/AUD-700-RECONCILIACAO-ARTEFATOS-EM-OUTRAS-BRANCHES-20261230.md`.

## AUD-702 — evidência de procedures e schema legado
A branch `work/full-schema-legacy-regressions-20261223` contém schema de teste com 161 tabelas e 41 procedures, inclusive `sp_SORTEIO`, `sp_SORTEIO_Ganhadores`, `sp_InterrompeRodada`, `sp_FinalizaRodada` e `sp_NovaRodada`. A documentação R99/R100 identifica o banco reproduzido como cópia descartável `dbBingo`, não a origem. Os corpos devem ser reconciliados com binders e assinaturas antes de portar. As 31 triggers têm extração read-only da origem documentada separadamente. Ver `docs/audits/AUD-702-RECUPERACAO-SCHEMA-PROCEDURES-TRIGGERS-SQL-20261230.md`.

## AUD-704 — sentinels de outputs cobertos
Os corpos SQL disponíveis definem `Cd_Jogada` fallback para status, `Qt_JogadoresParaBater=-1`, `Cartela=''` e `FimRodada` como 0/-1. `Vb6Compat` já preserva `-1` e converte booleano não-zero. O harness foi ampliado para verificar esses sentinels e ambos os estados de `FimRodada`; execução pendente. Ver AUD-704.

## AUD-706 — limite do adapter C# frente à semântica SQL
C# permanece thin adapter: cálculo de sequência, bitmap, contadores, vencedores, prêmios e transição de status permanecem no SQL. Os corpos recuperados não mostram BEGIN TRAN/COMMIT explícitos; R100 reproduz corrida de `BolaNum` duplicado em cópia descartável. Não adicionar locking, transação ou índice único sem decisão de contrato. Ver AUD-706.

## AUD-708 — limites dos adapters lifecycle
Os wrappers existentes permanecem restritos a `sp_FinalizaRodada`, `sp_InterrompeRodada` e `sp_RestartaVendaRodada`, todos com `@ID_Rodada INT`. A análise dos corpos SQL não autoriza acrescentar métodos para `sp_NovaRodada` ou `sp_PausaRodada`: falta callsite/binder VB6 independente e contrato de parâmetros. Finalização usa `Rodadas.ID_Programacao`, preenchido pela trigger `tr_NovaRodada` por igualdade de data; não inferir seleção de programação em C#. Ver AUD-708.

## AUD-709 — limites de integração SQL e triggers
Os resultados PASS versionados de sete triggers são testes SQL Server 2008 R2 SP3 separados do smoke de schema/procedures R100 (SQL Server 2022). Não atribuir cobertura de trigger ao schema smoke. O lock por rodada aparece somente no wrapper de teste de `sp_SORTEIO`, não no adapter C# nem na procedure legado. 24 triggers e ramos específicos permanecem sem teste comportamental. Ver AUD-709.


## AUD-711 — venda e conversão não portadas
A evidência SQL descreve a atribuição de faixa de cartelas, atualização de contadores, débito/crédito e lançamentos contábeis em triggers e procedures. O teste downstream anterior cobre somente uma venda sintética com Fl_VendaAntecipada=0, prêmio de 12,345 arredondado e saque TipoOperacao=4; não valida venda antecipada, múltiplas linhas em Inserted, limites/wrap da faixa, nem conversão TipoOperacao=1. O formulário recuperado contém apenas literal sp_Creditos em vetor de descritores; não prova binder ADO, parâmetros efetivos, direção/copyback ou callsite completo. sp_BonusCompraConversao não tem callsite VB6 independente identificado. Manter C# como thin adapter e Python sem lógica de negócio; não adicionar operações de venda/conversão nem reproduzir regras SQL por inferência. Ver docs/audits/AUD-711-VENDA-CARTELAS-PREMIACAO-CONVERSAO-20261230.md.


## AUD-712/AUD-713 — correção de classificação sp_Creditos
A referência textual sp_Creditos em frmSorteioRandomico.frm foi reclassificada como literal no vetor de descritores de formulário, não como binder ADO. Nenhum parâmetro efetivo ou Execute foi provado. Não há adapter de crédito/venda/conversão no C#. Ver AUD-713.



## AUD-714 — binder ADO sp_Creditos
A evidência VB6 recuperada confirma a preparação ADO de sp_Creditos no Form_Load, com seis parâmetros. Não demonstra Execute, atribuição final ou transação. Não foi adicionado método de crédito/venda/conversão ao C#. AUD-713 supersedida; ver AUD-714.

## AUD-715 — compra de cartelas
O binder VB6 `sp_EfetivaCompraCartelas` e os dois callsites foram identificados, com parâmetros e valores de flags registrados em AUD-715. O C# não recebe nova operação de venda: o corpo SQL examinado está em snapshot de teste, não validado contra origem, e não há contrato de transação/provider suficiente. Ver AUD-715.

## AUD-716/AUD-717 — referências VA do módulo VB6
O índice `Sorteio.txt` contém 142 entradas VA e o texto decompilado `Sorteio.bas` contém 24.110 rótulos `loc_` distintos e 37 alvos `Proc_` distintos, conforme AUD-716/AUD-717. Esses catálogos são restritos aos artefatos citados e não constituem xrefs binárias completas nem autorizam atribuir nomes originais a eventos desconhecidos. Nenhuma operação C# foi acrescentada; os contratos de compra/crédito permanecem sem portabilidade funcional até fechar os callgraphs e validar a proveniência SQL.

## AUD-718 — cross-reference lexical Proc
O texto decompilado contém 120 símbolos `Proc_` distintos, com 1.032 ocorrências e 949 linhas de referência fora de declarações. O catálogo é lexical e não comprova chamadas COM indiretas nem contratos SQL. Nenhum método C# foi adicionado a partir desses tokens; ver AUD-718.

## AUD-719 — mapeamentos estáticos de slots VA
O módulo de links recuperado lista 49 slots com destino VA e seis chamadas prioritárias com destino. É evidência estática de associação, não prova de dispatch COM em runtime nem contrato suficiente para novos métodos C#. Ver AUD-719.

## AUD-720/AUD-721 — inventário lexical dos módulos VB6
Foram varridos 25 arquivos em `decompiler/02_CODIGO_RECUPERADO`: 14 apresentaram rótulos `loc_` e/ou alvos `call` nos padrões analisados e 11 não. Os catálogos não são xrefs binárias completas e não autorizam implementação C# por inferência. Ver AUD-720 e AUD-721.

## AUD-722 — catálogo consolidado de referências VA
AUD-722 registra 98.314 VAs únicos no núcleo CSV; com os 18 VAs novos de agenda em AUD-723, a união passa a 98.332 VAs únicos. AUD-724 acrescenta 32 contextos de binder/lifecycle para endereços já catalogados. O catálogo é evidência estática do legado, não especificação funcional suficiente para implementar novos contratos C#. A validação de xrefs binárias, referências indiretas e semântica COM permanece pendente. Ver `docs/audits/AUD-722-CATALOGO-CONSOLIDADO-REFERENCIAS-VA-20261230.md`.

## AUD-723 — suplemento de thunks/callsites da agenda
AUD-723 catalogou 18 thunks de campo, 16 callsites e cinco destinos distintos no módulo VB6 recuperado. Os vínculos são estáticos e não definem contratos C# nem provam dispatch COM em runtime. Nenhum método foi implementado com base apenas nesses endereços; validar ABI, assinatura e xrefs binárias antes de portar comportamento. Ver `docs/audits/AUD-723-REFERENCIAS-VA-AGENDA-THUNKS-CALLSITES-20261230.md`.

## AUD-724 — contextos de binder e lifecycle
AUD-724 mapeia 32 endereços de binders ADO, parâmetros, callsites de compra, Execute e procedimentos de lifecycle. O mapeamento é evidência estática e não fornece contrato funcional suficiente para implementar operações C#; permanecem pendentes o callsite/retorno de `sp_Creditos`, a proveniência SQL de origem e validações COM/PE. Ver `docs/audits/AUD-724-VA-BINDERS-ADO-E-LIFECYCLE-20261230.csv`.

## AUD-725 — xrefs PE REL32
AUD-725 validou estaticamente 1.543 arestas REL32 em 142 procedimentos VB6: 1.054 `call` e 489 `jmp`, com opcode, bytes, destino recalculado e intervalo de procedimento conferidos. O escopo não cobre dispatch COM indireto nem define novos contratos funcionais C#. Nenhuma operação foi portada com base apenas nessas arestas. Ver `docs/audits/AUD-725-XREF-REL32-PE-20261230.md`.

## AUD-726 — MethodLinks PE/COM
AUD-726 mapeia 122 MethodLinks em dez formulários: 104 destinos nativos correspondem a entradas de procedimento e 18 são thunks de campo. Há 57 divergências de nome e 18 contratos de campo ainda pendentes de ABI/runtime. Nenhuma semântica foi portada ao C# a partir do mapa isolado. Ver `docs/audits/AUD-726-FORM-METHODLINKS-PE-122-20261230.md`.

## AUD-727 — callsites COM por vtable
AUD-727 cataloga 502 callsites COM indiretos com opcode e intervalo de procedimento confirmados nos mapas PE. IID/assinatura de dois casos e dispatch runtime permanecem pendentes; não representam contratos funcionais suficientes para novos métodos C#. Ver `docs/audits/AUD-727-COM-VTABLE-CALLSITES-20261230.md`.

## AUD-728 — accessors de controles
AUD-728 cataloga 306 callsites de controles validados nos mapas PE. A identidade final do receiver e a semântica de IID/slot permanecem pendentes; nenhum método C# foi criado apenas a partir desses offsets. Ver `docs/audits/AUD-728-ACCESSOR-CALLSITES-20261230.md`.

## AUD-729 — chamadas indiretas ME/slot
AUD-729 identifica 61 chamadas indiretas `FF /2` por receiver+slot, com bytes, slot, intervalo do procedimento e alvo MethodLink validados. A identidade do receiver e a semântica do dispatch runtime permanecem pendentes; não implementar handlers C# apenas por associação estática. Ver `docs/audits/AUD-729-ME-SLOT-INDIRECT-CALLS-20261230.md`.

## AUD-730 — candidatos de VA e fronteira do runtime
AUD-730 separa 40 DWORDs brutos sem def-use, 34 candidatos DSX sem designer call confirmado e 21 assinaturas do runtime em imagem externa. Nenhum candidato foi convertido em contrato funcional C#; VAs do runtime não pertencem ao endereço-base de `Sorteio.exe`. Ver `docs/audits/AUD-730-VA-CANDIDATES-AND-RUNTIME-SIGNATURES-20261230.md`.

## AUD-731 — callsites ADO com slot físico validado
AUD-731 cataloga 113 calls ADO com opcode `FF /2` e slot físico confirmados nos mapas PE. O join typelib não prova os argumentos físicos, defaults, out parameters ou semântica do retorno; nenhum contrato C# foi ampliado só com essa evidência. Ver `docs/audits/AUD-731-ADO-VTABLE-CALLSITES-20261230.md`.
