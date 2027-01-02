# Rastreabilidade da reconstrução VB6

Este documento liga o shell editável aos artefatos de engenharia reversa. Ele não afirma que o shell reproduz o projeto original.

## Fontes primárias versionadas

| Fonte | SHA/blob | Papel |
|---|---|---|
| `Sorteio/decompile/Sorteio.bas` | `633dd994a7db6d281533b3d517be53262a5ba8e3` | Pseudocódigo decompilado, endereços VA e blocos por objeto |
| `Sorteio/decompile/Sorteio.vdd` | `106a6ccb43e27048530cf7dbfcd9096cf6715b0e` | Artefato de descritores; conteúdo binário ainda não interpretado nesta revisão |
| `Sorteio/decompile/Sorteio.txt` | `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c` | Inventário nominal de objetos e procedimentos |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` | `9ce69a0ca503c17f12af5dd7d2d695f462d77e68` | Apêndice documental sobre temporizadores/RNG, sobre a listagem base |
| `docs/audits/AUD-644-MAPA-EVENTOS-CONTROLES-E-TIMERS-FRMSORTEIORANDOMICO-20261230.md` | relatório auditado | Mapa inicial de handlers/timers |

## Estado de implementação

| Arquivo do shell | Estado | Proveniência/limite |
|---|---|---|
| `SorteioReconstrucao.vbp` | Projeto Standard EXE mínimo | Inclui apenas `frmMain` e `cSorteioRandomicoState` |
| `frmMain.frm` | Formulário neutro | Não contém controles/eventos do formulário original |
| `cSorteioRandomicoState.cls` | DTO parcial | Três membros documentados em AUD-452/AUD-602; não representa a classe/formulário original |

## Mapa inicial de frmSorteioRandomico

| Membro | VA | Evidência/limite |
|---|---:|---|
| `cmdCancelar_UnknownEvent_9` | `004B0420` | Chama `Proc_15_18_4B0730`; sem implementação no shell |
| `cmdConfRodada_UnknownEvent_9` | `004B12A0` | Mostra `frmConfigGeralRodada` modal; designer não reconstruído |
| `cmdPause_UnknownEvent_9` | `004B2140` | Usa `AutoSize` e slots COM `+54/+1C8`, ainda não nomeados |
| `cmdPlay_UnknownEvent_9` | `004B2610` | Fluxos de início/retomada com campos e chamadas COM parcialmente conhecidos |
| `tmrRelogio_Timer` | `004B7730` | Atualiza `txtDt_Atual` com `HH:MM:SS`; não ativado no shell |
| `tmrHora_Timer` | `004B7C50` | Usa offsets `+34/+38` e slot COM `+54`; sem semântica presumida |
| `tmrIniSorteio_Timer` | `004B8C80` | Usa `DateDiff` e aritmética temporal; análise ramo a ramo pendente |
| `tmrSorteio_Timer` | `004B9E10` | Coordena rotina interna e timer de início; slots COM não resolvidos |

## Política para adicionar código ao projeto

1. Cada novo módulo deve indicar arquivo-fonte, blob SHA, VA inicial/final, callsites e nível de confiança.
2. Não converter labels/registradores do decompilador em código VB6 executável por tradução mecânica.
3. Não declarar controles, propriedades ou tipos a partir apenas do identificador lexical.
4. Não implementar chamadas COM sem IID/typelib e assinatura/semântica independente.
5. Não ativar timers nem chamadas ADO/SQL no shell até validar a ordem de eventos, parâmetros e ambiente.
6. Código de domínio puro e comprovado pode ser separado em módulos VB6 sem dependência visual; manter os testes Python/C# como referências cruzadas, sem alegar equivalência de runtime.

## Próximos alvos

- `Proc_15_18_4B0730`: fluxo de cancelamento/interrupção chamado por `cmdCancelar` e `Form_Unload`.
- `Proc_15_19_4BA3C0`: rotina chamada por `cmdPlay` e `tmrSorteio_Timer`.
- `Proc_15_38_4D0750`: frame central de sorteio já isolado em artefatos decompilados; aprofundar campos, callsites e efeitos observáveis.
- `frmConfigGeralRodada`: mapear os 11 procedimentos, parâmetros de configuração e referências a `Rodada_Config` sem implementar SQL.

## Limites de validação

O shell VB6 ainda não foi compilado nem aberto no IDE VB6 nesta etapa. Não executar `Sorteio.exe`; não carregar `MSVBVM60.DLL`, OCX, ActiveX ou typelibs; não alterar Registry; não abrir banco nem executar procedures.
## Expansão da matriz de rastreabilidade

- `docs/audits/AUD-645-MAPA-EVENTOS-FRMSORTEIORANDOMICO-CONFIGURACAO-E-PROGRAMACAO-20261230.md`: mapa de 11 procedimentos de `frmConfigGeralRodada` e 19 de `frmProgramacao`, com VAs e limites.
- `docs/audits/AUD-646-FLUXO-CANCELAMENTO-PROC-15-18-4B0730-20261230.md`: análise de `Proc_15_18_4B0730`, seus chamadores, confirmação, desligamento do timer e chamadas COM ainda não resolvidas.

### Achado de cancelamento

`cmdCancelar` e `Form_Unload` alcançam `Proc_15_18_4B0730` por caminhos com argumentos adicionais diferentes. O procedimento contém confirmação opcional, desabilita `tmrSorteio`, prepara a mensagem de rodada interrompida e executa chamadas COM nos offsets `+54`, `+6C`, `+8C`, `+7C` e `+1C8`, além de chamar `Proc_15_46_4D6DA0` e `Proc_004AA570`. Não existe prova suficiente, neste ponto, para mapear essas chamadas a procedures SQL específicas ou reproduzi-las no shell.

- `docs/audits/AUD-647-ANALISE-ESTATICA-PROC-15-46-4D6DA0-20261230.md`: análise estática de `Proc_15_46_4D6DA0` (linhas 23594–23794 da listagem; VA aproximado de entrada `004D6DC9`), callsites, referências a `ID_Programacao`/`Cd_Rodada` e apresentação de próxima programação. Slots COM e semântica de persistência permanecem não resolvidos.

### Achado de próxima programação

O bloco de `Proc_15_46_4D6DA0` contém os textos `ProximaProgramacao`, `Próx`, `dd/mm` e `hh:mm:ss`, referência a `lblProxSorteio` e operações tardias associadas lexicalmente a `ID_Programacao` e `Cd_Rodada`. Isso sustenta a associação com a apresentação da próxima programação, mas não prova como os dados são selecionados, de onde vêm, nem se helpers/COM encapsulam persistência. Não gerar SQL ou código executável a partir dessa evidência isolada.

- `docs/audits/AUD-648-ANALISE-ESTATICA-FRAME-SORTEIO-PROC-15-38-4D0750-20261230.md`: análise de `Proc_15_38_4D0750` e helper `Proc_15_41_4D38A0`, incluindo parada/reabilitação condicional de `tmrSorteio`, atualização visual da bola e lacunas dos helpers/slots COM.

### Achado do frame de sorteio

`Proc_15_38_4D0750` desabilita `tmrSorteio`, manipula referências visuais `frmImgBola.imgBola` e `lblBolasRecentes`, prepara o texto `"ª bola sorteada"`, chama `Proc_0049EF10` e `Proc_15_41_4D38A0`, e reabilita o timer em um ramo condicionado. O helper `Proc_15_41_4D38A0` segmenta uma string usando `Len`, `Mid$`, `Right` e `CInt`, mas a gramática da string e os contratos COM continuam desconhecidos. O algoritmo RNG e a persistência não são demonstrados por esse frame.

- `docs/audits/AUD-649-DECOMPOSICAO-FLUXO-INICIALIZACAO-PROC-15-19-4BA3C0-20261230.md`: decomposição do fluxo de inicialização/preparação de rodada, ramo de falha, referências lexicais a metadados e habilitação condicional de `tmrIniSorteio`; dependências COM/helpers permanecem pendentes.

### Achado de inicialização da rodada

`Proc_15_19_4BA3C0` apresenta um ramo com mensagem explícita de falha de inicialização e, em outro caminho, consulta identificadores como `ID_Rodada`, `Dt_IniRodada`, `Cd_Rodada`, `TipoRodada`, `Vl_Linha` e `Vl_Bingo`. Prepara a apresentação de próxima programação e estado `Aguardando p/início do sorteio`, e habilita `tmrIniSorteio` no caminho observado. A direção das transferências, o schema, as regras de validação e qualquer persistência continuam sem prova independente.

- `docs/audits/AUD-650-ANALISE-ESTATICA-PROC-15-20-4BC830-RANDOMIZE-RND-20261230.md`: evidência de `Randomize`/`Rnd` em helper chamado no caminho de preparação da rodada; parâmetros, domínio, estrutura de destino e equivalência do RNG permanecem não demonstrados.

### Achado RNG auxiliar

`Proc_15_20_4BC830` contém chamada explícita a `Randomize` e `Rnd`, além de laço e operações de indexação. Não se demonstrou que produza a sequência canônica 1..90, que impeça repetição ou que corresponda ao RNG principal. Não alterar implementações C#/Python com base apenas neste helper.

- `docs/audits/AUD-651-ANALISE-ESTATICA-PROC-15-40-4D1D50-QUERY-GANHADORES-UPDATE-PREMIOS-20261230.md`: análise estática de SQL textual montado em `Proc_15_40_4D1D50`: consulta em `GanhadoresRodada`/ `Jogador`/ `CadFranquia` e instrução `UPDATE Jogador SET Premios = Premios + ... WHERE Cd_Jogador = ...`. A execução, transação, idempotência e envio de e-mail não foram provados; nenhum SQL foi executado.

### Achado de ganhadores/prêmios

A listagem decompilada contém strings SQL que selecionam dados de ganhadores por `ID_Rodada` e montam atualização de `Jogador.Premios` com valor derivado de `Vl_Premio`. Isso constitui evidência textual de SQL legado, mas não comprova o método COM executor, confirmação transacional ou resultado efetivo. Não copiar esses nomes para schema/adapters e não executar a instrução sem contrato e ambiente isolado aprovados.

- `docs/audits/AUD-651-ANALISE-ESTATICA-PROC-15-40-4D1D50-QUERY-GANHADORES-UPDATE-PREMIOS-20261230.md`: SQL textual montado para selecionar ganhadores por rodada e atualizar o acumulado lexical `Jogador.Premios`; o mecanismo executor e a transação permanecem desconhecidos. Nenhuma consulta executada.

- `docs/audits/AUD-652-CORRELACAO-PROC-004AA570-BINDER-SP-INTERROMPERODADA-20261230.md`: correlaciona `Proc_004AA570` ao binder ADO `sp_InterrompeRodada` pelo endereço `0x004AA570`, com parâmetro único `ID_Rodada` (`adInteger`, Input, 4 bytes), conforme inventário e AUD-387/AUD-388. A declaração VB6 nomeada não foi localizada, mas o binder possui evidência cruzada. AUD-646 recebeu aditivo corrigindo essa lacuna.

- `docs/audits/AUD-653-ANALISE-ESTATICA-PROC-15-23-4BF5E0-ATUALIZACAO-VISUAL-20261230.md`: mapa da atualização visual de valores de cartela/linha/bingo/acumulados, bola máxima, intervalo e quantidade de cartelas/jogadores; formatação monetária textual `R$`/`#0.00`; dependências de controle/COM não resolvidas.

- `docs/audits/AUD-654-CORRELACAO-PROC-0049EF10-BINDER-SP-SORTEIO-20261230.md`: correlaciona o call site de `Proc_0049EF10` no frame de sorteio ao binder ADO `sp_SORTEIO` pelo endereço `0x0049EF10`; contrato de três inputs e quatro outputs já testado offline em AUD-640; argumentos concretos/copyback do call site permanecem pendentes. AUD-648 recebeu aditivo.

- `docs/audits/AUD-655-ANALISE-ESTATICA-PROC-15-45-4D64C0-UPDATE-DT-PROX-TURNO-20261230.md`: documenta a montagem textual de `UPDATE Rodada_Config SET Dt_ProxTurno = ...` e o slot COM `+0x40` subsequente, além do ramo de apresentação de próxima programação. Execução SQL, escopo e regra temporal não comprovados.

- `docs/audits/AUD-656-COMPARACAO-PROC-15-29-PROC-15-33-CALCULO-VALORES-UPDATE-RODADAS-20261230.md`: compara dois caminhos de cálculo de valores; ambos montam `UPDATE Rodadas` filtrado por `Id_Rodada`, com conjuntos diferentes de campos e fontes de arrecadação. Slots COM executores, fórmulas completas, regras e transações não comprovados; nenhum SQL executado.

- `docs/audits/AUD-657-DISPATCHER-PROC-15-24-ROTINA-HISTORICA-PROC-15-34-20261230.md`: dispatcher `Proc_15_24_4C1220` seleciona `Proc_15_29_4C4800` quando `var_D8=0`, `Proc_15_33_4CA3A0` quando `var_D8>0`; ramo negativo não chama esses helpers. `Proc_15_34_4CBB30` parece rotina histórica sem call site direto encontrado, com sufixo `_ate_26122001`; semântica dos temporários não resolvida.

- Aditivo AUD-657: único call site direto encontrado para `Proc_15_24_4C1220` é `Proc_15_23_4BF5E0` (linha 18290), com argumento literal `1`; a associação desse argumento a `var_D8` não foi provada.

- `docs/audits/AUD-658-INSPECAO-ESTATICA-PRELIMINAR-CONTENTOR-VDD-20261230.md`: leitura binária somente do VDD (1.382.096 bytes, assinatura textual inicial `VDD`); identificadas strings ASCII com formulários, controles, eventos e procedimentos, incluindo `frmConfigGeralRodada`, `frmProgramacao` e `frmSorteioRandomico`. Formato binário, registros e descritores ainda não decodificados; strings não provam designers completos.

- `docs/audits/AUD-659-AGRUPAMENTO-STRINGS-VDD-METADADOS-APRESENTACAO-20261230.md`: varredura de strings ASCII/UTF-16LE no VDD identifica padrões `#.##0,00`, `##,##0.00`, `Caption:`, `{F2}` e `{F4}` em regiões próximas aos nomes de formulários/controles; evidência de metadados textuais de apresentação, sem associação comprovada a propriedades/controles específicos.

- `docs/audits/AUD-660-JANELAS-HEX-VDD-LIMITES-INFERENCIA-ESTRUTURAL-20261230.md`: documenta janelas hexadecimais antes de strings de formulários, campos e handlers. Prefixos/bytes vizinhos ainda não têm semântica comprovada; não inferir comprimentos, IDs ou registros sem amostras repetidas e validação cruzada.

- `docs/audits/AUD-661-ANALISE-ESTATICA-PROC-15-40-4D1D50-CONSULTA-GANHADORES-E-ACUMULO-PREMIOS-20261230.md`: `Proc_15_40_4D1D50` monta consulta a `GanhadoresRodada` com joins a `Jogador`/`CadFranquia` e texto `UPDATE Jogador SET Premios = Premios + ... WHERE Cd_Jogador = ...`. Evidência de montagem textual, não de execução; slots COM, transação, idempotência, semântica de `Premios` e eventual envio de e-mail continuam não resolvidos. Nenhum SQL executado.

- `docs/audits/AUD-662-CALLGRAPH-SORTEAR-BOLA-E-HELPERS-NAO-RESOLVIDOS-20261230.md`: `Proc_15_38_4D0750` chama `Proc_15_40_4D1D50` no contexto `SortearBola`; o corpo do segundo referencia `Proc_00487650`, `Proc_004A1DE0` e `Proc_004A3EE0`, sem declaração nomeada localizada em `Sorteio.bas`. Ausência na listagem não prova ausência no binário/outros módulos. Executor e transação permanecem desconhecidos.

- `docs/audits/AUD-663-RESOLUCAO-HELPERS-POR-VA-E-CORRECAO-ALIASES-ADO-20261230.md`: corrige aliases por endereço: `Proc_00487650` = `Proc_5_3_487650` (`basRotinasBingo`); `Proc_004A1DE0` = `Proc_13_0_4A1DE0` (`basSORTEIO`); `Proc_004A3EE0` = `Proc_14_2_4A3EE0` (`Rotinas`); `Proc_004AA570` = `Proc_14_9_4AA570` (`Rotinas`). Os corpos 004A3EE0/004AA570 contêm strings `sp_FinalizaRodada`/`sp_InterrompeRodada`; slots COM e contratos efetivos permanecem pendentes. 00487650 não é identificado como executor SQL. Corrige a classificação de ausência de declaração em AUD-662.

- `docs/audits/AUD-664-CORRELACAO-ROTINAS-LIFECYCLE-VB6-COM-ADAPTERS-CSHARP-PYTHON-20261230.md`: correlaciona `Proc_14_2_4A3EE0` (VA `004A3EE0`, `Rotinas`, texto `sp_FinalizaRodada`) e `Proc_14_9_4AA570` (VA `004AA570`, `Rotinas`, texto `sp_InterrompeRodada`) aos adapters C#/Python por nome e endereço. `ID_Rodada` aparece lexicalmente; identidade/slot COM, assinatura efetiva e semântica server-side permanecem não comprovados. `sp_RestartaVendaRodada` não foi correlacionada nesta etapa.

- `docs/audits/AUD-665-ATUALIZACAO-FONTES-ADAPTERS-LIFECYCLE-COM-EVIDENCIA-VB6-20261230.md`: os fontes C# e Python receberam comentários/docstrings que registram a correlação `004A3EE0` → `sp_FinalizaRodada` e `004AA570` → `sp_InterrompeRodada`, bem como a ausência de correlação VB6 comprovada para `sp_RestartaVendaRodada`. Nenhum comportamento foi alterado; nenhum build/teste foi executado nesta atualização.

- `docs/audits/AUD-666-RESOLUCAO-SP-RESTARTA-VENDA-VA-004AAF50-E-CORRECAO-AUD664-20261230.md`: resolve `sp_RestartaVendaRodada` em `Rotinas.Proc_14_10_4AAF50`, VA `004AAF50`; o corpo referencia `ID_Rodada`, `qryBINGO` e slots COM ainda desconhecidos. Corrige a lacuna de correlação registrada em AUD-664/AUD-665.

- `docs/audits/AUD-667-CONTRATOS-ADO-LIFECYCLE-ID-RODADA-E-GUARDA-RESTART-20261230.md`: consolida os três binders StoredProc com `ID_Rodada/adInteger/Input/size 4`; o call site de restart é condicional e `arg_C` é uma guarda Int16 signed zero/não-zero, sem semântica de negócio resolvida. Fontes C#/Python anotados sem mudança funcional.


## AUD-668–AUD-670 — reconciliação entre snapshots
- AUD-668 compara a branch do relatório mestre de 24/12 com a branch de auditoria atual; não foi feito merge ou cópia automática.
- AUD-669 correlaciona os binders lifecycle por VA: `004A3EE0` (finalização), `004AA570` (interrupção) e `004AAF50` (reinício de venda). Os parâmetros ADO documentados são `ID_Rodada/adInteger/Input/4`; os contratos COM continuam pendentes.
- O plano histórico `sp_CancelaRodada` não deve ser confundido com o fluxo VB6 `cmdCancelar`, que alcança a rotina associada à interrupção. A equivalência entre evento, helper e procedure não foi demonstrada.
- O modelo histórico de interrupção não preserva o escopo do UPDATE de `Rodada_Config` sem WHERE; não traduzir essa abstração diretamente para código VB6.
- AUD-670 registra que o arquivo SQL primário citado em AUD-387 não está presente na árvore atual. Corpos SQL devem ser revalidados contra fonte primária versionada antes de gerar código executável.
- O shell VB6 continua parcial e não foi atualizado com regras de negócio derivadas exclusivamente dos helpers históricos.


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
A leitura cruzada de `Proc_15_44_4D5EC0`, `Proc_15_46_4D6DA0`, `Proc_15_45_4D64C0` e `tmrHora_Timer` identifica acessos late-bound a `ID_Programacao` e apresentação de `ProximaProgramacao`, além de dois callsites que montam `UPDATE Rodada_Config SET Dt_ProxTurno = ...` e despacham por vtable desconhecida. A lista de propriedades do formulário contém separadamente `ID_ProgramacaoAtual`, `ID_ProxProgramacao`, `Cd_RodadaProgramacao`, `Cd_RodadaProxProgramacao` e `Dt_IniProxSorteio`; não há prova de equivalência entre esses nomes nem com `Rodada_Config.Dt_ProxTurno`. Sem identidade COM, fonte primária de designer ou export dbBingo, não portar regra de seleção/persistência. Ver `docs/audits/AUD-682-ANALISE-CRUZADA-PROGRAMACAO-PROXIMA-PROGRAMACAO-20261230.md`.


## AUD-686 — divergência FimRodada ADO/SQL
O binder VB6 `Proc_11_0_49EF10` mantém `FimRodada` como `adInteger/OUTPUT` (AUD-365), enquanto a assinatura SQL documentada declara `@FimRodada smallint OUTPUT` (AUD-640). Preservar separadas a representação ADO e a assinatura SQL; não corrigir uma camada pela outra sem validação de binding/copyback em SQL Server isolado. Ver `docs/audits/AUD-686-RECONCILIACAO-TIPO-FIMRODADA-ADO-SQL-20261230.md`.

## AUD-688 — binder sp_SORTEIO, copyback e programação
A leitura estática confirma a preparação de parâmetros nomeados no binder `Proc_11_0_49EF10` e a chamada identificada como `sp_SORTEIO`, mas os slots COM desconhecidos não permitem provar tipo/direção efetivos nem copyback de outputs. `tmrHora_Timer` e `Proc_15_45_4D64C0` montam UPDATE de `Rodada_Config.Dt_ProxTurno` e despacham por vtable não identificada. `Proc_15_46_4D6DA0` acessa `ID_Programacao`/`Cd_Rodada` e atualiza apresentação; a enumeração separada de propriedades não prova equivalência entre IDs/datas. Ver `docs/audits/AUD-688-ANALISE-SP-SORTEIO-PROGRAMACAO-ADO-COPYBACK-20261230.md`.

## AUD-690 — consulta de programação futura
`Proc_14_5_4A7190` monta `SELECT TOP 8` em `Programacao`, filtra `Data > getDate()` e `Situacao <> 2`, junta descrições de tipo/situação e ordena por `Data`. A execução é delegada a vtable desconhecida. `rsAcompProgramacao` aparece no mesmo procedimento, mas o consumo do recordset não foi resolvido; `ID_ProxProgramacao` e propriedades correlatas só aparecem na enumeração persistida, sem atribuição textual demonstrada. Não inferir que o primeiro resultado seja `ProximaProgramacao`. Ver `docs/audits/AUD-690-CROSSWALK-PROGRAMACAO-FUTURA-PROX-20261230.md`.

## AUD-692 — seleção de configuração e programação diária
`frmSelecConfig.Form_Load` chama `Proc_6_3_488BC0`, que consulta `Programacao` a partir de uma data e ordena por `Data`; a grade `rsGrid` enumera `Fl_Cancelou`, `Dt`, `Cd_Rodada` e `ID_Programacao`. O evento confirmar lê `Data`, `Cd_Rodada` e `ID_Programacao`, mas delega a ação final ao slot COM desconhecido `+2B4h`. `frmProgramacao.cmdAtualizar` monta DELETE por intervalo de datas; um INSERT separado para `Programacao` não foi ligado ao mesmo callgraph. Ver `docs/audits/AUD-692-FLUXO-FORM-SELEC-CONFIG-E-PROGRAMACAO-DIARIA-20261230.md`.

## AUD-694 — limites da cobertura offline dos adapters
A inspeção estática dos harnesses C#/Python confirma testes locais de despacho, validação de entrada, construção de comando, conversão e limpeza de recursos. Eles não executam SQL Server nem provam provider, outputs reais, transação, `SET NOCOUNT`, copyback ADO/COM ou compatibilidade do contrato primário. Nenhum build/teste foi executado nesta auditoria. Ver `docs/audits/AUD-694-MATRIZ-COBERTURA-OFFLINE-SP-SORTEIO-LIFECYCLE-20261230.md`.

## AUD-696 — conversão dos outputs de sp_SORTEIO
Os adapters C#/Python convertem `Cd_Jogada` e `Qt_JogadoresParaBater` para Int16, `FimRodada` para booleano e `Cartela` nula para string vazia. Os testes cobrem valores ordinários e `Cartela` nula, mas não definem comportamento para outputs numéricos NULL, coerção de tipos ou arredondamento do provider. O binder COM/ADO ainda não prova copyback nem resolve a divergência `adInteger`/`smallint`. Não inferir fallback. Ver `docs/audits/AUD-696-REVISAO-CONVERSAO-OUTPUTS-SP-SORTEIO-EDGE-CASES-20261230.md`.

## AUD-698 — proveniência dos artefatos primários
Inventário da árvore Git (586 arquivos) não encontrou projeto/designer VB6 original, FRX, fontes de controles/classes originais ou arquivos SQL. Apenas shell VB6 reconstruído e transcrições decompiladas. A árvore contém binários/OCX/DLL, mas sua presença não comprova identidade de typelib, contrato COM ou banco; não foram carregados/executados. Ver `docs/audits/AUD-698-INVENTARIO-ARTEFATOS-PRIMARIOS-COM-SQL-20261230.md`.

## AUD-700 — artefatos recuperados em outras branches
A busca além desta branch encontrou, em `audit/dbbingo-origem-2004-20261215` (commit `676640f6769edf5c572ab3751fb934d3bc69eaf7`), `Project.vbp`, FRM/FRX de formulários e binários do executável. O VBP contém metadados `[VB Decompiler]`; classificar os formulários/projeto como recuperados/decompilados, não como fontes autorais originais comprovadas. Há CLS de assinaturas e CTL reconstruídos; OCXs binários estão presentes. Ver `docs/audits/AUD-700-RECONCILIACAO-ARTEFATOS-EM-OUTRAS-BRANCHES-20261230.md`.

## AUD-702 — reconciliação do projeto recuperado e SQL
O `Project.vbp`, `frmSorteioRandomico.frm/.frx`, `COM/TYPELIBS.md` e `MSDERUN_TYPELIB_1_1033.tlb` têm blobs idênticos entre as branches `audit/dbbingo-origem-2004-20261215` e `work/full-schema-legacy-regressions-20261223`. O schema SQL completo e 41 procedures estão na segunda branch, como cópia de teste `dbBingo`; não presumir que os corpos das procedures sejam byte a byte da origem. As 31 triggers em `triggers_original/` são documentadas como extraídas read-only de `dbBingo_Origem_2004`, com SHA-256. Ver `docs/audits/AUD-702-RECUPERACAO-SCHEMA-PROCEDURES-TRIGGERS-SQL-20261230.md`.

## AUD-704 — outputs de sp_SORTEIO e sentinels
Os corpos SQL recuperados de `sp_SORTEIO` e `sp_SORTEIO_Ganhadores` estabelecem fallbacks no caminho normal: `Cd_Jogada` recebe o status se NULL, `Qt_JogadoresParaBater` recebe -1, `Cartela` recebe string vazia; `FimRodada` inicia em 0 e pode tornar-se -1 ao fim da rodada. A assinatura coincide com o catálogo de parâmetros. A identidade dos corpos da cópia de teste com a origem ainda não está provada. Ver `docs/audits/AUD-704-CONTRATO-OUTPUTS-SP-SORTEIO-CORPOS-SQL-RECUPERADOS-20261230.md`.

## AUD-706 — semântica SQL de sorteio e cancelamento
A procedure SQL disponível calcula `BolaNum` por contagem de bolas ativas + 1; inclusão atualiza bitmap/contadores e insere `BolasRodada`; cancelamento aplica XOR/decrementos e marca `Fl_Cancelada=-1`. `sp_SORTEIO_Ganhadores` avalia Linha/Bingo, grava ganhadores e transita status. R99/R100 reproduzem corrida de sequência duplicada na cópia de teste. Corpos das procedures ainda não têm identidade byte a byte comprovada com a origem. Ver AUD-706.

## AUD-708 — lifecycle SQL e associação de programação
`sp_NovaRodada` foi localizada no BAS em torno de VA `004A1B6F`; o corpo cria `Rodadas` e atualiza programações vencidas (`Situacao=2`, exceto `4`). A trigger `tr_NovaRodada`, extraída read-only de `dbBingo_Origem_2004` com SHA-256 preservado, zera estado das cartelas e associa `Rodadas.ID_Programacao` por igualdade de `Programacao.Data` com `Dt_IniSorteio`. `sp_FinalizaRodada`, `sp_InterrompeRodada` e `sp_RestartaVendaRodada` têm corpos e aliases VB6 por VA documentados. `sp_PausaRodada` não foi encontrado como string no BAS. Slots COM e parâmetros efetivos de `sp_NovaRodada` permanecem não resolvidos. Ver AUD-708.

## AUD-709 — cobertura das triggers e ambientes
Sete triggers têm testes comportamentais versionados em scripts separados para SQL Server 2008 R2 SP3: quatro de rodada/cartelas e três downstream de venda/premiação. O schema R100 de SQL Server 2022 não instala triggers. A cobertura de `tr_SacaPremiacao` limita-se a `TipoOperacao=4`; 24 triggers restantes não têm testes comportamentais. O application lock nos testes de `sp_SORTEIO` está no wrapper de teste, não na procedure legado. Ver AUD-709.


## AUD-711 — venda de cartelas e conversão de prêmios
A análise dos corpos SQL preservados na branch de evidências identifica tr_AtualizaVendidas como trigger FOR INSERT em CartelasVendidas: calcula faixa circular de cartelas até 24000, atribui Cd_Jogador, atualiza UltimaCartela, registra Rodada_Jogadores, recalcula Rodadas.Qt_Jogadores e incrementa Qt_Cartelas. Quando Fl_VendaAntecipada=0, debita Jogador.Creditos e registra movimento 11 em ContaCorrente; venda antecipada não debita novamente. A implementação usa variáveis escalares extraídas de Inserted e seleciona a rodada mais recente, não Inserted.ID_Rodada; não presumir suporte multi-row nem associação por ID de venda. tr_Premiacao arredonda Vl_Premio a duas casas e soma em Jogador.Premios. tr_SacaPremiacao distingue TipoOperacao=1 (conversão em cartelas) de TipoOperacao=4 (pagamento de débito), limita solicitação ao saldo, calcula IR conforme flags locais e atualiza saldos/status. Para conversão, chama sp_Creditos com ID 3 e depois sp_BonusCompraConversao tipo 1. O caminho TipoOperacao=1 não consta no teste comportamental versionado.

sp_Creditos recebe @Cd_Jogador int, @Qt int, @Valor float, @ID tinyint, @Obs varchar(255), @Cd_Usuario char(4); ID 3 registra conversão de prêmio e ID 9 registra bônus de conversão, ambos acrescentando @Qt a Jogador.Creditos. sp_BonusCompraConversao recebe @Tipo tinyint, @Cd_Jogador int, @Valor money, @Cd_Usuario char(4), procura faixa ativa de bonificação por data/valor e, quando positiva, calcula cartelas e chama sp_Creditos com ID 8 (compra) ou 9 (conversão). O corpo declara @Txt varchar sem comprimento explícito; não normalizar/traduzir esse detalhe sem validar o comportamento do SQL Server legado.

No formulário recuperado, sp_Creditos aparece como literal no vetor de descritores/propriedades de Proc_15_48_4D7D70; isso não comprova objeto Command, coleção Parameters, binder ADO ou callsite de venda. Não foi localizado mapeamento VB6 independente para sp_BonusCompraConversao nem contrato COM/ADO suficiente para implementar adapters. Os corpos SQL e scripts de teste estão em work/full-schema-legacy-regressions-20261223, não nesta branch de documentação. Ver docs/audits/AUD-711-VENDA-CARTELAS-PREMIACAO-CONVERSAO-20261230.md.


## AUD-712/AUD-713 — correção de classificação sp_Creditos
A string sp_Creditos encontrada em frmSorteioRandomico.frm pertence ao vetor de descritores/propriedades construído por Proc_15_48_4D7D70; não comprova CommandType, CommandText, Parameters, CreateParameter ou Execute. A tabela de parâmetros/tipos/direções anteriormente atribuída a esse trecho foi retirada. O callsite VB6 de crédito/venda permanece não localizado. Ver AUD-713 e correção AUD-712.



## AUD-714 — binder ADO sp_Creditos
O Form_Load (VA 004B4F50) cria comando ADO no campo +0xA8, define CommandType=4 e CommandText=sp_Creditos e adiciona seis parâmetros nomeados (Cd_Jogador, Qt, Valor, ID, Obs, Cd_Usuario). As chamadas CreateParameter e seus VAs estão em AUD-714. O bloco VA 004D7D70 é distinto e contém a string dentro de vetor de descritores. Preparação confirmada; Execute/callsite posterior e valores finais não localizados. AUD-713 foi supersedida. Não adicionar integração funcional até completar o callgraph.

## AUD-715 — compra de cartelas e binder sp_EfetivaCompraCartelas
`qryBINGO.bas` recuperado contém `Proc_11_7_4A5D70`, binder ADO com cache global +0x40, CommandType 4, CommandText `sp_EfetivaCompraCartelas`, quatro parâmetros Input (Cd_Jogador Long, Qt Integer, Fl_VendaAntecipada Integer, Fl_ProcessandoPreReserva Integer) e Execute em 004A6655/004A6E5E. Dois callsites no formulário: `Proc_15_22_4BE0F0` em 004BE95A e `Proc_15_23_4BF5E0` em 004BF158. Valores de flags observados: primeira chamada -1/-1, segunda 0/-1, na ordem VendaAntecipada/ProcessandoPreReserva. Corpo SQL disponível apenas no snapshot de teste; não foi provada equivalência com origem. Nenhuma implementação funcional foi adicionada. Ver AUD-715.

## AUD-716/AUD-717 — inventário VA e referências internas
O índice `Sorteio/decompile/Sorteio.txt` contém 142 declarações `Address:`, todas correspondentes a cabeçalhos no `Sorteio/decompile/Sorteio.bas`. AUD-716 enumera as entradas integralmente e registra divergência de ordinal para VA `004A5D70` entre `Sorteio.txt` e `qryBINGO.bas`. AUD-717 enumera 24.110 rótulos `loc_` distintos (28.592 ocorrências) e 37 alvos `Proc_` distintos (898 ocorrências) no blob decompilado. Esses números são lexicais, não xrefs binárias completas: chamadas indiretas COM, callbacks/runtime e referências de dados podem não estar representados. Não inferir nome original de `UnknownEvent` nem alterar código funcional com base apenas no índice. Ver AUD-716 e AUD-717.

## AUD-718 — cross-reference de símbolos Proc
O cross-reference lexical de `Sorteio.bas` identificou 120 símbolos `Proc_` distintos, 1.032 ocorrências e 949 linhas de referência fora de declarações. AUD-718 relaciona linhas de declaração e referência; os números não são xrefs binárias e não cobrem chamadas COM indiretas/callbacks. O helper `Proc_004D89D0` tem muitas referências em caminhos de erro; isso não converte os argumentos de texto em execução SQL comprovada. Ver AUD-718.

## AUD-719 — slots e chamadas prioritárias para VA
O módulo estático `basMethodLinksRecuperados.bas` lista 49 mapeamentos slot→VA e seis mapeamentos de chamadas prioritárias→destino. Entre eles, slot 0x744→004B4F50, 0x768→004BE0F0 e 0x76C→004BF5E0. Isso associa slots a endereços, mas não prova dispatch COM efetivo em runtime. Ver AUD-719.

## AUD-720/AUD-721 — inventário VA dos módulos recuperados
Foram varridos os 25 arquivos de código recuperado em `decompiler/02_CODIGO_RECUPERADO`. Quatorze contêm rótulos `loc_` e/ou alvos `call` nos padrões pesquisados; 11 não contêm esses padrões. AUD-720 enumera `frmSorteioRandomico.frm`, `qryBINGO.bas` e `RotinasSQL.bas`; AUD-721 enumera os 11 módulos adicionais com rótulos. A cobertura é lexical, limitada a `loc_XXXXXXXX` e `call XXXXXXXXh`; não inclui xrefs indiretas, dados/ponteiros não rotulados ou relocations do PE.

## AUD-722 — catálogo consolidado de referências VA
AUD-722 consolida o núcleo de AUD-716 a AUD-721 em 98.314 VAs únicos e 98.669 associações de tipo; com 18 VAs novos de agenda em AUD-723, a união soma 98.332 VAs únicos. AUD-724 acrescenta 32 contextos de binder/lifecycle para VAs já presentes. O núcleo está em 20 partes CSV, com suplementos AUD-723/AUD-724. A cobertura permanece lexical/estática; xrefs PE, referências de dados/operandos, vtables COM, callbacks e dispatch dinâmico seguem pendentes. Ver `docs/audits/AUD-722-CATALOGO-CONSOLIDADO-REFERENCIAS-VA-20261230.md`.

## AUD-723 — thunks e callsites de agenda
AUD-723 documenta 18 VAs de thunks de acesso a campos, 16 callsites e cinco destinos distintos no módulo `basAgendaLinksRecuperados.bas`. São associações estáticas de layout/controle, não confirmação de dispatch COM nem xrefs binárias. A validação de ABI, layout e instruções permanece pendente. Ver `docs/audits/AUD-723-REFERENCIAS-VA-AGENDA-THUNKS-CALLSITES-20261230.md`.

## AUD-724 — contextos de binder ADO e lifecycle
AUD-724 relaciona 32 endereços VA usados em binders ADO, parâmetros, callsites de compra, Execute, retorno VARIANT e procedures de lifecycle. Todos já constam do núcleo VA; o suplemento agrega função específica e pendência por endereço. O Execute de `sp_Creditos` e os parâmetros finais permanecem sem callsite comprovado. Ver `docs/audits/AUD-724-VA-BINDERS-ADO-E-LIFECYCLE-20261230.csv`.

## AUD-725 — xrefs PE REL32 validadas
AUD-725 cataloga 1.543 arestas REL32 em 142 procedimentos (1.054 `call`, 489 `jmp`). Todas as origens foram encontradas nos mapas PE, os opcodes E8/E9 e os destinos recalculados coincidiram, e todas as origens ficaram dentro dos intervalos declarados. O catálogo binário é parcial: não cobre indiretas/vtables, callbacks, referências de dados nem todo o PE. Ver `docs/audits/AUD-725-XREF-REL32-PE-20261230.md` e `AUD-725-XREF-REL32-PE-1543.csv`.

## AUD-726 — MethodLinks de dez formulários
AUD-726 documenta 122 entradas MethodLinks: 104 saltos nativos e 18 thunks de campo, em dez formulários/objetos. Os 104 destinos coincidem com entradas conhecidas; 57 nomes divergem do inventário e permanecem sem renomeação especulativa. Ver `docs/audits/AUD-726-FORM-METHODLINKS-PE-122-20261230.md`.

## AUD-727 — callsites COM por vtable
AUD-727 registra 502 callsites COM indiretos, todos localizados como instruções `call` nos mapas PE e dentro dos intervalos de procedimento. Dois IID/interface continuam não resolvidos; assinatura e dispatch runtime permanecem pendentes. Ver `docs/audits/AUD-727-COM-VTABLE-CALLSITES-20261230.md`.

## AUD-728 — accessors de controles
AUD-728 cataloga 306 callsites de acesso a controles, todos validados como `call` nos mapas PE e dentro dos intervalos de procedimento. 305 usam evidência `arg8_pattern`; um é `offset_only_candidate`. Identidade final de receiver, IID/slot e semântica permanecem pendentes. Ver `docs/audits/AUD-728-ACCESSOR-CALLSITES-20261230.md`.

## AUD-729 — chamadas indiretas ME/slot
AUD-729 documenta 61 chamadas `FF /2` por receiver+slot, com bytes exatos, opcode, displacement, intervalo do procedimento e destino MethodLink validados em 61/61. São 61 callsites adicionais em relação a AUD-727/AUD-728. O receiver efetivo e o dispatch runtime continuam pendentes. Ver `docs/audits/AUD-729-ME-SLOT-INDIRECT-CALLS-20261230.md`.

## AUD-730 — candidatos de literais/DSX e assinaturas externas
AUD-730 registra 40 DWORDs sem def-use, 34 candidatos DSX sem callsite comprovado e 21 assinaturas de runtime em imagem separada. Nenhum DWORD/DSX foi promovido a xref confirmado; os VAs do runtime não são VAs de `Sorteio.exe`. Ver `docs/audits/AUD-730-VA-CANDIDATES-AND-RUNTIME-SIGNATURES-20261230.md`.

## AUD-731 — callsites ADO com slot físico
AUD-731 cataloga 113 calls ADO, todos confirmados como `call FF /2`, slot físico correspondente ao contrato e dentro do intervalo do procedimento. A assinatura de typelib não prova a disposição física dos argumentos nem a semântica do retorno/defaults/out parameters. Ver `docs/audits/AUD-731-ADO-VTABLE-CALLSITES-20261230.md`.

## AUD-889 - static audit of reconstruction/sorteio_vb6

Static inspection on 2027-01-01 found a gap between the tracked minimal shell and the recovered, untracked forms. The local `frmSorteioRandomico.frm` has 9 procedures and 43 `Begin` blocks; two external candidates have 49 procedures, 72 `Begin` blocks, and an associated FRX. Their 49 procedure names match the `Sorteio.bas` object. The full `Nova pasta` candidate was byte-validated against five identical `Sorteio.exe` copies: 40,998/40,998 instruction byte sequences match PE32 ImageBase 0x00400000, SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3. The 29 FRX OleObjectBlob offsets also resolve to 29 contiguous records with the observed LB 09 00 header and payload-length framing; all boundaries reach the next offset or EOF. AUD-728 independently lists 193 accessors for this form: 34 distinct control candidates, all 34 present with exact designer type in the full candidate; 10 are absent from the local designer. No recovered file was copied or staged. `.frm` files containing `loc_*` labels and opcode bytes remain disassembly artifacts, not compilable VB6 source. `Project1.vbp` has unresolved external paths and must not be conflated with the minimal `SorteioReconstrucao.vbp` or external `Project.vbp`. See `docs/audits/AUD-889-SORTEIO-VB6-TREE-STATIC-TRACE-20270101.md` for hashes, inventory, and next steps.

The same byte comparison covers all five external full forms: 65,245/65,245 instruction byte sequences match the PE. The five local forms contain 29,388/29,388 matching instruction rows but only 104 designer `Begin` blocks versus 166 in the external candidates; the local set is short 40 procedures in `frmSorteioRandomico` and 62 designer blocks across all five forms. AUD-728 independently confirms 59/59 exact control-name/type matches for its two covered forms (`frmProgramacao` and `frmSorteioRandomico`), while 18 accessor candidates are absent from the local designers. FRX variants differ in offsets/counts and are not interchangeable without payload-level reconciliation.

Project reconciliation: the external `Project.vbp` has 18 file entries present, but its `Sub Main` entrypoint is absent from the recovered source set, three BAS modules are empty, and eight OCX Object entries use zero CLSIDs. Local `Project1.vbp` has three unresolved form paths and ten ActiveX dependencies. Keep both separate from the tracked minimal `SorteioReconstrucao.vbp`; do not promote either recovered VBP as a compilable canonical project.

Coverage ratios are artifact coverage only, not VB6 source recovery: local files contain 49/89 procedure headers (55.06%), 48/89 complete procedure bodies (53.93%), 29,388/65,245 instruction rows (45.04%), and 104/166 designer `Begin` blocks (62.65%) relative to the five external full candidates. For `frmSorteioRandomico`, 9/49 headers exist (18.37%), but only 8/49 bodies are complete (16.33%); `Form_Load` is partial at 661/2,022 instruction rows. The missing 35,857 rows comprise 34,496 rows in 40 absent procedures plus 1,361 rows at the end of `Form_Load`. The per-procedure matrix is `docs/audits/AUD-889-FRMSORTEIORANDOMICO-PROCEDURE-COVERAGE.csv`. All instruction rows present locally match the PE bytes; missing procedures and controls remain unrecovered in this local tree.

The 49 `frmSorteioRandomico` native MethodLinks targets in AUD-726 all match the 49 full-candidate procedure entry VAs (`target_entry_match=SIM`, `anchored_base`). Only 9/49 manifest names are exact; 40/49 are divergent aliases and are not approved renames. AUD-728 contributes 193 accessor callsites across 27 procedures; the per-procedure CSV now includes MethodLinks aliases/status and accessor counts/control candidates. Highest accessor counts among absent procedures are LimpaTela candidate (27), IniciaRodada (25), SortearBola (18), FinalizarRodada (14), and CancelarRodada (11).

## AUD-890 ? Persist?ncia FRX de frmSorteioRandomico (2027-01-01)

`docs/audits/AUD-890-FRX-PERSISTED-BLOB-ANALYSIS-20270101.md` e `AUD-890-FRX-PERSISTED-BLOB-INVENTORY.csv` avan?am a an?lise dos 29 `OleObjectBlob` do candidato externo. Os 29 offsets e framing de AUD-889 foram confirmados; os payloads foram associados a controles e classificados (17 `Threed.SSPanel`, 8 `Threed.SSCommand`, 1 `Threed.SSCheck`, 1 `Cartela15.ctrlCartela15`, 1 `SSDataWidgets_B_OLEDB.SSOleDBCombo`, 1 `Painel.ctrlPainel`).

Foram decodificadas dez propriedades de `Bilhete` (extents e oito cores) e duas propriedades de extens?o de `Painel`; as dimens?es HIMETRIC conferem com as dimens?es twips do designer. Foram identificadas 12 estruturas DIB em sete bot?es `Threed.SSCommand` e strings de campos/colunas no blob de `cboProgramacao`. A an?lise ? parcial: o formato completo de persist?ncia `Threed`, a sem?ntica dos DIBs e o esquema integral do combo permanecem em aberto. Nenhum OCX foi carregado e nenhum arquivo FRM/FRX n?o rastreado foi modificado.

## AUD-891 - Reconciliacao dos designers (2027-01-01)

`docs/audits/AUD-891-DESIGNER-RECONCILIATION-20270101.md` e `AUD-891-DESIGNER-MISSING-CONTROLS-20270101.csv` documentam a comparacao dos cinco formularios. Os candidatos externos somam 166 blocos `Begin`, contra 104 nos arquivos locais; 62 controles estao ausentes localmente e nenhum controle local e exclusivo. Os nomes/classes dos controles locais correspondem a subconjuntos dos candidatos externos.

Os dois candidatos externos de `frmSorteioRandomico` possuem blocos de designer de 970 linhas identicos apos retirar comentarios `Offset: HEX` e espacos finais; ambos contem os mesmos 72 controles, 756 atribuicoes de propriedade e FRX de 14.949 bytes com SHA-256 `5fbe2ea18aff813ec24045970e10d1a621479fcd2ad5fd5ea593e4944226c239`. A igualdade entre candidatos externos nao prova que sejam intercambiaveis com o designer local. Variantes permanecem separadas; nenhuma FRM/FRX foi importada ou sobrescrita.

## AUD-892 - Crosswalk controles ausentes e accessors (2027-01-01)

`docs/audits/AUD-892-MISSING-CONTROLS-ACCESSOR-CROSSWALK-20270101.md` e CSV correlacionam os 62 controles ausentes localmente com AUD-728. Dezoito controles (8 de `frmProgramacao`, 10 de `frmSorteioRandomico`) possuem 81 accessor callsites com classe correspondente; os outros 44 nao tem callsite correspondente nesse inventario, o que nao prova ausencia de uso. Os 81 callsites sao evidencias estaticas; dispatch COM/runtime e semantica completa ainda nao foram provados. Os 18 controles tambem foram ancorados em um unico offset de campo do formulario cada; `Bilhete=+0x39C` e `Painel=+0x3D0` coincidem com os getters internos documentados. Esses offsets nao sao slots de vtable COM.

## AUD-893 - Reconciliacao dos calls indiretos ME (2027-01-01)

`docs/audits/AUD-893-ME-METHODLINK-RECONCILIATION-20270101.md` e CSV reconciliam 61/61 chamadas indiretas ME com exatamente um `native_jmp` MethodLink por formulario e alvo VA. Os 61 slots coincidem com `slot_candidate`; os cinco marcadores de validacao do AUD-729 estao `SIM` em todas as linhas. O conjunto cobre 30 pares formulario/alvo e 34 pares formulario/procedimento chamador. Isto e evidencia estatica, nao prova de receiver efetivo, ABI completa, dispatch runtime ou nome VB6 original para aliases divergentes.

## AUD-894 - Expansao cross-scope do IID customizado (2027-01-01)

`docs/audits/AUD-894-CUSTOM-IID-CALLSITE-EXPANSION-20270101.md` amplia o rastreamento do IID `0104BAD2-9AB4-4207-9093-899F473E8B02`: alem dos dois calls de `frmSorteioRandomico.Form_Load` em AUD-727, foi confirmado um terceiro call em `Rotinas.Proc_14_13_4ACC40`, VA `004ADA39`, slot `+0x2B0`. Esse terceiro call esta fora dos grupos de escopo declarados pelo AUD-727, portanto a auditoria original permanece intacta. Os tres opcodes e caminhos de `__vbaHresultCheckObj` foram validados contra os bytes do PE. O terceiro receiver foi rastreado ate o global `0x004DC0FC`, inicializado condicionalmente por `MSVBVM60.__vbaNew2` com descritor `0x004151B0`. A atribuicao inicial de AUD-243 a `Cartela15.ctrlCartela15` foi corrigida pela AUD-999: o uso do mesmo global nos slots `+0x2B0` (`Show`) e `+0x714` (`AtuInfoRodada`) identifica funcionalmente a instancia global como `frmSorteioRandomico`; a identidade privada do IID customizado e o ABI exato permanecem sem resolucao. A TypeLib do OCX foi reextraida estaticamente: LIBID `50867B00-BB69-11D0-A8FF-00A0C9110059`, IID publico `_ctrlCartela15` `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E`, CLSID `A727D19C-D32F-49BD-B7AB-F66430D7DAFA` e IID de eventos `E4049465-83C2-45B3-B5D5-6C440FDBBD6A`; nenhum coincide com `0104BAD2-9AB4-4207-9093-899F473E8B02`. A interface/semantica dos slots continuam nao resolvidas.


## AUD-895 — busca cross-corpus do IID e slots COM (2027-01-01)

`docs/audits/AUD-895-IID-CROSSCORPUS-TYPELIB-20270101.md` e CSV registram a varredura estática de 17 registros TypeLib, 682 TypeInfos e 5.522 membros. O IID `0104BAD2-9AB4-4207-9093-899F473E8B02` e o GUID compartilhado `C90D13F8-7C32-477B-ACD8-5B2267E3C423` não aparecem nas identidades TypeLib examinadas; não há membro público declarado no offset `+0x2B0`. Os offsets `+0x50`/`+0x54` ocorrem em interfaces não relacionadas e não identificam o contrato. O offset `+0x7B4` coincide com `_ctrlCartela15.CorTitulo` PROPERTYPUT na TypeLib pública, mas AUD-381 usa receiver `arg_8` do formulário; a coincidência não autoriza mapear o callsite a esse membro. IID, receiver e ABI permanecem não resolvidos; nenhuma interface foi sintetizada.


## AUD-896 — correção de receiver dos dois callsites atribuídos a Bilhete (2027-01-01)

A revisão de receiver dos calls `004BDD1D` (`Proc_15_21_4BCDF0` / MethodLinks `LimpaTela`) e `004D3C87` (`Proc_15_41_4D38A0` / MethodLinks `MostraBilheteMaisAvancado`) concluiu que ambos usam `arg_8`, o receiver de instância (`Me`) dos procedimentos da classe/formulário `frmSorteioRandomico`, ancorados ao `objectinfo_va=004151B0`. O padrão `arg8_pattern` do AUD-728 não demonstra receiver de controle filho. Os dois opcodes `call [vtable+0x39C]` permanecem válidos, mas sua atribuição a `Bilhete` é retirada. O retorno passa por `__vbaObjSet` e `__vbaLateIdCall`; método/interface continuam sem nome semântico confirmado. AUD-892 foi corrigido: 17 controles / 79 calls, com `frmSorteioRandomico` em 9 / 48; a linha `Bilhete` permanece no inventário com zero callsites confirmados e sem `form_field_offset` inferido de `0x39C`. Ver `docs/audits/AUD-896-RECEIVER-CORRECTION-BILHETE-20270101.md` e CSV.

**Ressalva adicional AUD-896:** `arg_8` identifica o receiver direto da inst?ncia que cont?m o procedimento, mas o objeto retornado pelo m?todo `+0x39C` segue sem identidade ap?s late binding; ele ainda pode ser um controle filho, inclusive `Bilhete`. A corre??o remove apenas a atribui??o direta n?o provada e n?o exclui a possibilidade de acesso indireto. A atribui??o nominal exclusiva de `004151B0` segue limitada por AUD-258/AUD-259.

**Cross-check DISPIDs AUD-896:** `0x60030009` e `0x6003000D`, passados aos dois calls `+0x39C`, coincidem exatamente com `_ctrlCartela15.Inicializa` (offset TypeLib `0x07A4`) e `_ctrlCartela15.NumerosCartela` (`0x07AC`). Isso eleva a hip?tese de retorno `ctrlCartela15` a forte correla??o est?tica, mas n?o prova que o objeto retornado seja o controle nomeado `Bilhete`; manter os dois calls fora da contagem confirmada at? resolver o objeto de retorno.

## AUD-897 — correlacao indireta do controle Bilhete (2027-01-01)

`docs/audits/AUD-897-BILHETE-INDIRECT-RETURN-CORRELATION-20270101.md` e CSV reavaliam os calls `004BDD1D` e `004D3C87`. O designer externo completo declara explicitamente `Bilhete` como `Cartela15.ctrlCartela15` (FRX offset `0x0066`); o inventario late-bound V2 correlaciona os DISPIDs `0x60030009` e `0x6003000D` com `_ctrlCartela15.Inicializa` e `_ctrlCartela15.NumerosCartela`, e a TypeLib confirma os dois membros. Em conjunto, isso sustenta forte correlacao de que o objeto retornado pelo getter `+0x39C` seja `Bilhete`, mas o receiver direto dos calls continua sendo `frmSorteioRandomico.Me`; a identidade do ponteiro retornado ainda nao foi provada por fluxo de dados/implementacao. Os dois calls permanecem fora da contagem de accessors diretos confirmados de AUD-892. Nenhum FRM/FRX foi modificado.

## AUD-898 — validacao cruzada dos slots candidatos de getter (2027-01-01)

`docs/audits/AUD-898-OBJECTINFO-CONTROL-GETTER-SLOT-CORRELATION-20270101.md` e CSV correlacionam 61/61 chamadas `direct_me_control_shape` com correspondencia unica no inventario ControlInfo dos formularios `frmProgramacao` e `frmSorteioRandomico`; 24 calls de `frmConfigGeralRodada`/`frmSelecConfig` nao possuem cobertura ControlInfo nesse join e nao sao divergencias. Importante: `getter_slot` e calculado pelo gerador como candidato `0x2F8 + 4*control_id`, nao e campo bruto nem prova independente de getter efetivo; o proprio script declara `actual_getter_receiver_proven=False`. Para `Bilhete`, `control_id=41` implica slot candidato `0x39C`; as chamadas `004BDD1D` e `004D3C87` coincidem com esse slot e com o tipo `Cartela15.ctrlCartela15`. A conclusao e forte identificacao estrutural por indice, ainda sem prova absoluta do ponteiro em runtime. AUD-892 permanece inalterada (17 controles / 79 calls diretos confirmados); os dois calls sao indiretos via getter candidato e nao incrementam essa contagem.

## AUD-899 - LimpaTela control mapping (2027-01-01)

`docs/audits/AUD-899-LIMPA-TELA-CONTROL-SLOT-MAPPING-20270101.md` and CSV identify the 15 direct getters whose returned Labels receive empty Caption. AUD-901 expands this: `lblBolasRecentes` (+330) has four items obtained by `Item(index)` (+40), indices 1..4, each receiving empty `_Label.put_Caption` (+54), for 19 Caption setters total. `imgBolaSorteada` (+328) receives `Picture = Nothing` through `_Image.putref_Picture` (+5C). `Painel` (+3D0) receives three color setters and `ZeraPainel`; getter +39C remains strongly correlated with `Bilhete`, without final proof of returned pointer identity. Scope correction: `pnlTela` (+398), `cboProgramacao` (+3A0), and `chkEnviarEmail` (+3AC) exist in ControlInfo but are not referenced in the LimpaTela body. Getter slots remain ControlInfo-derived candidates, not independently observed raw fields.

## AUD-900 - VB6._Label slot semantics (corrected by AUD-901)

The initial AUD-900 revision assigned incorrect names to slots +6C/+7C/+8C/+EC. The actual `VB6.OLB` TypeLib order establishes `+0x54=put_Caption`, `+0x6C=put_ForeColor`, `+0x7C=put_Top`, `+0x8C=put_Height`, and `+0xEC=put_Alignment`. AUD-901 records the correction and the AUD-900 MD/CSV files have been updated. Do not use the secondary slot table that listed `put_Left`/`put_Width`/`put_Enabled`/`put_DragMode`.

## AUD-901 - TypeLib correction and LimpaTela expansion (2027-01-01)

`docs/audits/AUD-901-LIMPA-TELA-TYPELIB-CORRECTION-20270101.md` and CSV reconcile 12 `_Label` calls with the official `VB6.OLB` interface order, correcting seven callsites in Form_Load/IniciaRodada and the five calls in LimpaTela. The audit also identifies `imgBolaSorteada` (+328) as `_Image` (IID `33AD4F91-6699-11CF-B70C-00AA0060D393`) and call +5C as `putref_Picture`, with `Nothing` typed as `IPictureDisp` (IID `7BF80981-BF32-101A-8BBB-00AA00300CAB`). It confirms four items in the `lblBolasRecentes` array are cleared by empty Caption; the collection IID at `00418AE4` is null, so the collection interface name remains unresolved. No original VB6 source was fabricated or modified.


## AUD-902 - IniciaRodada Label layout branch (2027-01-01)

`docs/audits/AUD-902-INICIARODADA-LABEL-LAYOUT-BRANCH-20270101.md` e CSV documentam a condicao nativa `Len(lblTipoRodada.Caption) > 20`: o getter candidato +394 e resolvido por ControlInfo para `lblTipoRodada` (ID 39), e a chamada `_Label.get_Caption` (+50) mede o BSTR. Se maior que 20, o procedimento define `Top=0` e `Height=400.0`; caso contrario, define `Top=105.0` e `Height=195.0`. Os membros COM foram corrigidos pela TypeLib `VB6.OLB` em AUD-901. Os valores sao mantidos como Single/DWORD bruto; nenhuma unidade visual e inferida. Os nomes de controle dependem do getter candidato ControlInfo, e `Proc_15_19_4BA3C0` permanece como identificador nativo, sem promover o alias `IniciaRodada` a nome original confirmado.


## AUD-903 - SortearBola image, panel, recent-ball, and Cartela flow (2027-01-01)

`docs/audits/AUD-903-SORTEARBOLA-IMAGE-CARTELA-UI-FLOW-20270101.md` e CSV conectam o consumidor `Proc_15_38_4D0750` ao desenho da bola e ao controle Bilhete. O contador `Me+9C` incrementa e bloqueia valores >=91; a matriz `Me+90` alimenta `StrZero` (largura 2) e grava `NBolaAtual` em `Me+A0`. O objeto global `004DC16C`, criado no Form_Load com ObjectInfo `0040CF40`, e `frmImgBola`; seu designer tem 90 `VB.Image imgBola` com indices unicos 1..90 e 90 offsets FRX. `SortearBola` seleciona a imagem pelo numero, converte para `IPictureDisp` e define `imgBolaSorteada.Picture`. O IID de item +40 permanece nulo, mas o caminho e sustentado pelo designer, indice, cast e setter.

O metodo `Painel.Bola` e confirmado por DISPID `0x60030005` e TypeLib (`Integer`, `Boolean=True`). `lblBolasRecentes` mantem uma janela de quatro bolas. A saida ADO `Cartela` e passada pelo slot de formulario `+0x7B4` para `Proc_15_41_4D38A0`; MethodLinks oferece o alias candidato `MostraBilheteMaisAvancado`, sem certificar nome original. O corpo de destino analisa a string e chama `NumerosCartela` (`0x6003000D`) no getter candidato `+0x39C`, fortemente correlacionado a `Bilhete`, com assinatura TypeLib compativel. O slot +7B4 nao e o membro `_ctrlCartela15.CorTitulo` de mesmo offset numerico: seu receiver e o formulario. `IID/ABI`, identidade runtime do ponteiro e nome original seguem pendentes. `DescJogada`, `lblStatus`, `VB6._Label.Refresh` (+1C8), `lblQtArmado` (+310; Caption + Refresh) e o ramo `FimRodada` estao documentados no relatorio. Nenhum FRM/FRX foi alterado ou mesclado.


## AUD-904 - FinalizarRodada ADO, pause, and next-round scheduling (2027-01-01)

`docs/audits/AUD-904-FINALIZARRODADA-ADO-PAUSE-SCHEDULE-FLOW-20270101.md` / CSV document the `FimRodada` dispatch (`+0x7B0` -> `Proc_15_40_4D1D50`), final-state UI, `sp_FinalizaRodada(ID_Rodada)` binder, `Recordset15` winner query, per-winner `Jogador.Premios` update, optional `Rodada_EmailGanhador` queue, pause lookup/message, and conditional `Dt_Servidor` -> `VerHorarioSorteio` -> `IniciaRodada` path. The body of the server-side procedure, SMTP delivery, transaction/idempotence, `cmdCancelar` form-accessor selector `0x8001000D` remains unresolved; `Me+0x6C` is identified as `Fl_Pausa` by the `cmdPause_Click` handler store at `004B21B5`. `lblQtArmado` (+310, ControlInfo ID 6) is now also named in AUD-903.


## AUD-905 - CancelarRodada Label/Timer/SSCommand crosswalk (2027-01-01)

`docs/audits/AUD-905-CANCELARRODADA-LABEL-TIMER-CONTROL-SLOT-CROSSWALK-20270101.md` / CSV resolve os membros `_Label` usados por `Proc_15_18_4B0730` no controle `lblRodada` e o setter `tmrSorteio.Enabled=False`. O caminho confirmado chama `sp_InterrompeRodada` via `004AA570` (AUD-652), n?o `sp_CancelaRodada`; `ProximaProgramacao` ? chamado por slot `+0x7C8`/target `004D6DA0`. Os form-accessor selector `0x8001000D` dos cinco `Threed.SSCommand` permanecem sem nome de propriedade.


## AUD-906 - ProximaProgramacao / SSOleDBCombo TypeLib crosswalk (2027-01-01)

`docs/audits/AUD-906-PROXIMAPROGRAMACAO-SSOLEDBCOMBO-DISPID-TYPELIB-CROSSWALK-20270101.md` / CSV confirmam no `_DSSDBCombo` os DISPIDs `DataSourceList` `0x3F1`, `Bookmark` `0x09`, `Value` `0x2E` e `Text` `0xFFFFFDFB`, e correlacionam-nos aos callsites de `Proc_15_46_4D6DA0`. O texto do combo ? convertido para Date e armazenado em `Me+0x44`; `lblProxSorteio` exibe `Pr?x dd/mm - hh:mm:ss`. A corre??o de tamanho do OCX tamb?m foi registrada em AUD-781.


## AUD-907 - SSOleDBCombo late-bound DISPID crosswalk (2027-01-01)

`docs/audits/AUD-907-SSOLEDBCOMBO-LATEBOUND-form-accessor selector-CROSSWALK-ALL-FORMS-20270101.md` / CSV cruzam 27 chamadas tardias com a TypeLib `_DSSDBCombo`: 24 membros confirmados (`DataSourceList`, `Bookmark`, `Value`, `Text`, `DroppedDown`) e tr?s seletores de accessor `0x8001000D` ainda sem propriedade identificada. O crosswalk cobre `cboTipoRodada`, `cboTipoSerie` e `cboProgramacao`; a associa??o do receiver permanece est?tica, n?o runtime.


## AUD-908 - Cartela15 MethodLinks/COM offset disambiguation (2027-01-01)

`docs/audits/AUD-908-CARTELA15-FORM-METHODLINK-COM-VTABLE-OFFSET-DISAMBIGUATION-20270101.md` / CSV separam o MethodLinks `+0x7A4` (target `004CFD50`) do vtable `_ctrlCartela15.Inicializa` `+0x7A4` (DISPID `0x60030009`). Os dois dispatch calls Cartela15 observados usam DISPIDs `0x60030009` e `0x6003000D` nos VAs `004BDD1D` e `004D3C87`; o getter `+0x39C` retorna objeto fortemente correlacionado a `Bilhete`, mas sem prova de ponteiro runtime. O IID custom `0104BAD2...` permanece separado.


## AUD-909 - VerRodadaJogoValido / StatusRodada ADO flow (2027-01-01)

`docs/audits/AUD-909-VERRODADAJOGOVALIDO-STATUSRODADA-ADO-BOOLEAN-FLOW-20270101.md` / CSV documentam `Proc_15_37_4CFD50`: consulta `Rodadas.StatusRodada` por `ID_Rodada`, grava `Me+0x7C` e devolve Variant Boolean True somente para status 10 ou 11; fora desse intervalo, beep duplo e MsgBox de rodada n?o iniciada/terminada. Confirma que o MethodLinks `+0x7A4` ? ADO/status e n?o `_ctrlCartela15`.


## AUD-910 - ctrlPainel TypeLib crosswalk (2027-01-01)

`docs/audits/AUD-910-CTRLPAINEL-TYPELIB-LIMPA-TELA-SORTEARBOLA-CROSSWALK-20270101.md` / CSV confirmam `_ctrlPainel`: `CorSorteada`, `CorUltimaSorteada`, `CorNaoSorteada`, `Bola` e `ZeraPainel`. Os callsites de `LimpaTela` e `SortearBola` ficam associados a `Painel` (ID54, `+0x3D0`), n?o a `Bilhete`/Cartela15. O relat?rio tamb?m registra o LIBID compartilhado, IIDs distintos e a colis?o num?rica de offsets.


## AUD-911 - Cartela15 TypeLib callsite coverage (2027-01-01)

`docs/audits/AUD-911-CARTELA15-TYPELIB-MEMBER-CALLSITE-COVERAGE-20270101.md` / CSV cruzam os 20 membros da TypeLib `_ctrlCartela15` com os callsites encontrados: somente `Inicializa` (`004BDD1D`, argc 0; seis opcionais omitidos) e `NumerosCartela` (`004D3C87`, argc 3) t?m chamadas diretas no corpus de forms/m?dulos examinado. `TrocaCores`, `Sorteado` e propriedades de cor n?o t?m callsite literal nesse corpus. DISPIDs `0x68030000..02` aparecem em `Painel`, com interface distinta.


## AUD-912 - 0x8001000D form-accessor selector (2027-01-01)

`docs/audits/AUD-912-8001000D-FORM-ACCESSOR-SELECTOR-CLASSIFICATION-20270101.md` / CSV corrigem a interpreta??o do imediato `0x8001000D`: ele ? passado ao accessor do formul?rio antes de `__vbaObjSet`/`__vbaLateIdSt`, n?o um form-accessor selector direto da propriedade tardia. S?o 54 ocorr?ncias em seis tipos de controle; nenhum TypeLib examinado cont?m membro com esse ID. O nome da propriedade continua sem resolu??o. AUD-904, AUD-905 e AUD-907 foram corrigidas.


## AUD-913 - ProxSorteio / sp_NovaRodada gate (2027-01-01)

`docs/audits/AUD-913-PROXSORTEIO-SP-NOVARODADA-GATE-20270101.md` / CSV resolvem o slot `+0x7C0` de `IniciaRodada`: alvo `004D5EC0`, alias candidato `ProxSorteio`, retorno I2 Boolean por ByRef, verdadeiro quando `Trim(Me+0x44)` compara igual a `Empty`. `arg_C==0` e retorno n?o zero conduzem ao binder `qryBINGO.Proc_11_1_4A11E0`, que monta `sp_NovaRodada` com `Cd_Rodada` (adInteger/VT_I2 de `Me+0x64`) e `Dt_IniSorteio` (adDBTimeStamp/VT_DATE de `Me+0x44`). O corpo SQL n?o foi recuperado nem executado.


## AUD-914 - sp_FinalizaRodada parameter ABI (2027-01-01)

`docs/audits/AUD-914-SP-FINALIZARRODADA-ADO-PARAMETER-ABI-20270101.md` / CSV completam o contrato cliente: chamada `004D1F3F` passa apenas `Me+0x70`; binder VA `004A3EE0` configura `sp_FinalizaRodada` com `ID_Rodada` input `adInteger` (3), size 4, valor `VT_I4`. O Command e o par?metro s?o reutilizados via caches globais. T-SQL, transa??o e efeitos de servidor permanecem n?o recuperados.


## AUD-915 - sp_SORTEIO ADO contract (2027-01-01)

`docs/audits/AUD-915-SP-SORTEIO-ADO-PARAMETER-ABI-20270101.md` / CSV documentam a chamada de `Proc_15_38_4D0750` para `qryBINGO.Proc_11_0_49EF10` (`sp_SORTEIO`) com tr?s par?metros ADO de entrada e quatro de sa?da. Os quatro resultados s?o extra?dos da cole??o `Parameters`, n?o de campos de Recordset no binder. O corpo T-SQL e os efeitos no banco permanecem n?o recuperados.


## AUD-916 - SortearBola Cartela-to-Bilhete dataflow (2027-01-01)

`docs/audits/AUD-916-SORTEARBOLA-CARTELA-TO-CARTELA15-DATAFLOW-20270101.md` / CSV conectam a sa?da `sp_SORTEIO.Cartela` a `SortearBola.var_24`, ao slot `+0x7B4` / `Proc_15_41_4D38A0` e ? chamada `Bilhete.NumerosCartela` (`0x6003000D`). A identidade de Bilhete continua estrutural; o alias MostraBilheteMaisAvancado permanece candidato.


## AUD-917 - SortearBola output presentation / FimRodada (2027-01-01)

`docs/audits/AUD-917-SORTEARBOLA-OUTPUT-PRESENTATION-FIMRODADA-20270101.md` / CSV mapeiam `Cd_Jogada` e `Qt_JogadoresParaBater` aos labels, e o ramo `FimRodada`: zero reativa `tmrSorteio`; n?o zero chama `Proc_15_40_4D1D50` (`FinalizarRodada`, alias candidato), que desativa o timer e usa o binder `sp_FinalizaRodada` (AUD-914).


## AUD-918 - CancelarRodada / sp_InterrompeRodada (2027-01-01)

`docs/audits/AUD-918-CANCELARRODADA-SP-INTERROMPERODADA-ADO-ABI-20270101.md` / CSV revalidam o binder diretamente: `Proc_15_18_4B0730` passa `Me+0x70` ao `qryBINGO.Proc_11_12_4AA570`; `sp_InterrompeRodada` recebe `ID_Rodada` adInteger/Input/size 4/VT_I4. O timer ? desativado no ramo de interrup??o. T-SQL e demais membros COM permanecem n?o resolvidos.


### AUD-918 callsite refinement - ProximaProgramacao

No fluxo de `CancelarRodada`, slot `+0x7C8` em `004B0D86` aponta para `Proc_15_46_4D6DA0` / alias candidato `ProximaProgramacao` (AUD-906), imediatamente antes de `sp_InterrompeRodada` em `004B0D9A`. `004A3230` continua sem classifica??o.


## AUD-919 - CancelarRodada Programacao update (2027-01-01)

`docs/audits/AUD-919-CANCELARRODADA-PROGRAMACAO-SITUACAO-UPDATE-20270101.md` / CSV documentam `UPDATE Programacao SET Situacao = ? WHERE Data = ?` antes de `ProximaProgramacao` e `sp_InterrompeRodada`: `Situacao=6` (`adTinyInt`) e Date (`adDate`). ? SQL textual; o nome `sp_AtualizaSituacaoProgramacao` aparece apenas no contexto de erro. Sem?ntica do status 6 n?o comprovada.


## AUD-920 - sp_AtuTempoRodada / sp_RestartaVendaRodada (2027-01-01)

`docs/audits/AUD-920-SP-ATUTEMPORODADA-RESTARTAVENDARODADA-ADO-ABI-20270101.md` / CSV mapeiam os dois binders a `ID_Rodada` adInteger/Input/size 4/VT_I4: timer event -> `sp_AtuTempoRodada`; `IniciaRodada` condicional (`arg_C != 0`) -> `sp_RestartaVendaRodada`, seguido por `ProximaProgramacao`. T-SQL e efeitos de servidor permanecem desconhecidos.


## AUD-921 - tmrIniSorteio_Timer schedule transitions (2027-01-01)

`docs/audits/AUD-921-TMRINISORTEIO-TIMER-COUNTDOWN-SCHEDULE-STATE-20270101.md` / CSV mapeiam o countdown, ramo de sorteio n?o realizado (`Rodadas.Fl_Interrompida=-1`, `Programacao.Situacao=2`, `ProximaProgramacao`) e ramo de contagem regressiva (`Situacao=3`, `tmrSorteio.Enabled=True`, `sp_AtuTempoRodada`). Sem?ntica de 2/3 permanece aberta.


### AUD-921 Qt gate refinement

O ramo de tempo devido l? `rsQtJogadorRodada.Qt` (`Count(Distinct Cd_Jogador)`). `Qt>=2` -> `Situacao=3` e `tmrSorteio.Enabled=True`; `Qt<2` -> `AtuInfoRodada`, mensagem de n?o realizado, `Fl_Interrompida=-1`, `Situacao=2` e `ProximaProgramacao`. `DateDiff>=1` -> countdown + `sp_AtuTempoRodada`.


## AUD-922 - AtuInfoRodada / VerValoresVenda (2027-01-01)

`docs/audits/AUD-922-ATUINFO-VERVALORESVENDA-RECORDSET-UI-MAP-20270101.md` / CSV registram o mapeamento de `ID_Rodada`, `Cd_Rodada`, `TipoRodada` e dez campos de venda/contagem para labels do formul?rio, incluindo formata??o monet?ria `R$ ` / `#0.00`. `VerValoresVenda` permanece alias candidato por diverg?ncia no MethodLinks, apoiado pelos BSTRs de contexto.


## AUD-923 - global Recordset pointer 004DC064 (2027-01-01)

`docs/audits/AUD-923-GLOBAL-RECORDSET-004DC064-CROSS-FORM-REUSE-20270101.md` / CSV registram o uso do mesmo ponteiro global em `Form_Activate`, `AchaJogoRodadaAtual`, `AtuInfoRodada` e `VerValoresVenda`. `rsqryCartelasRodada` ? apenas associa??o candidata; base de objeto e sem?ntica do descriptor permanecem sem prova.


## AUD-924 - StatusRodada source resolved (2027-01-01)

Em `AchaJogoRodadaAtual`, `StatusRodada` do `UPDATE Rodadas` vem de `Recordset.Fields.Item("Cd_Jogada").Value` (`Recordset15.get_Fields +0x54`, `Fields15.get_Item +0x28`, `Field20.get_Value +0x34`), convertido por `__vbaI2Var`. Significado de neg?cio do valor e origem exata do Recordset permanecem pendentes.


## AUD-925 - AchaJogoRodadaAtual field/UI flow (2027-01-01)

`Cd_Jogada` ? lido por `Field20.get_Value`, alimenta `StatusRodada`, ? comparado com `255` e armazenado em `Me+0x7C`. `Descricao` passa por coer??o Variant/dispatch e `Left(10)` antes de `lblStatus.Caption`. A rotina combina `Recordset15.get_BOF` e `get_EOF`; identidade dos objetos e significado dos DISPIDs tardios permanecem abertos.


## AUD-926 - AchaJogoRodadaAtual DataEnvironment command map (2027-01-01)

DISPIDs late-bound `0x583` e `0x4E1` mapeados por AUD-274 para `rsqryBuscaJogoRodada` e `rsqryBuscaCadJogada`. DSX confirma SQL/param names (`ID_Rodada` e `pCd_Jogada`). A identidade dos comandos est? resolvida; a liga??o dos par?metros aos valores da rotina continua pendente.


## AUD-927 - par?metro ID_Rodada de qryBuscaJogoRodada (2027-01-01)

`AchaJogoRodadaAtual(pID_Rodada)` prepara `arg_C` como Variant I4 e chama DataEnvironment DISPID `0x4D6` imediatamente antes de obter `rsqryBuscaJogoRodada` (`0x583`). DSX confirma que a consulta tem um ?nico par?metro `ID_Rodada`. Correla??o estrutural forte; nome/sem?ntica COM do membro `0x4D6` ainda n?o provados. O handoff de `pCd_Jogada` para `rsqryBuscaCadJogada` continua aberto.


## AUD-928 - handoffs de par?metros DataEnvironment (2027-01-01)

Correla??es fortes entre DISPIDs e par?metros DSX em `AchaJogoRodadaAtual`: `0x4D6` recebe `pID_Rodada` para `qryBuscaJogoRodada.ID_Rodada`; `0x4F1` recebe `pID_Rodada` + `Cd_Jogada` para `qryAtuJogoRodadaAtual`; `0x4DC` recebe `Cd_Jogada` para `qryBuscaCadJogada.pCd_Jogada`. Os nomes COM dos tr?s membros ainda n?o foram decodificados. O update est?tico n?o prova sucesso/commit.


## AUD-929 - IniciaRodada / sp_NovaRodada (2027-01-01)

`IniciaRodada` l? `ID_Programacao`, `Cd_Rodada` e `Dt` do objeto em `Me+0x68`, armazenando-os em `Me+0x5C`, `Me+0x64` e `Me+0x44`. Chama `sp_NovaRodada` com `Cd_Rodada` e `Dt_IniSorteio`, consulta `rsInfoRodadaAtual`/?ltima `Rodadas`, e atualiza `Me+0x70` (`ID_Rodada`), `Me+0x3C` (`Dt_IniRodada`), `Me+0x74` (`Cd_Rodada`) e `Me+0x78` (`TipoRodada`). Se `arg_C` I2 ? n?o zero, chama `sp_RestartaVendaRodada`; depois atualiza `Programacao.Situacao=1` para `Data=Me+0x44`. AUD-929 registra as ressalvas de par?metros/commit e UI.


## AUD-930 - chkEnviarEmail TypeLib (2027-01-01)

`chkEnviarEmail` (ControlInfo ID45 / `Threed.SSCheck`) getter `+0x3AC` e DISPID `0x2F` no callsite `004D29C1` correspondem a `ISSCheck.Value` na TypeLib est?tica de `ssa3d30.ocx` (IID `065E6FE0-1BF9-11D2-BAE8-00104B9E0792`). O resultado ? convertido para I4 e testado como zero/n?o-zero antes de enfileirar `ID_Rodada` em `Rodada_EmailGanhador`. O enum tem s?mbolos unchecked/checked/grayed, mas valores num?ricos n?o foram recuperados. `cmdCancelar` selector `0x8001000D` permanece n?o resolvido.


## AUD-931 - candidato T-SQL cross-branch para sp_SORTEIO (2027-01-01)

Encontrados corpos candidatos de `sp_SORTEIO` e `sp_SORTEIO_Ganhadores` na branch `decompiler`. Os 41 nomes de procedures e as 37 assinaturas parametrizadas coincidem com o cat?logo `dbBingo_Origem_2004`; os par?metros das duas SPs coincidem integralmente. Contudo, os arquivos usam `USE [dbBingo]`, sem proveni?ncia de DBID, enquanto o cat?logo de origem marca os corpos como truncados. `FimRodada=-1` no candidato significa pr?mio detectado sem pr?xima jogada; h? poss?vel conflito entre `Fl_Jogou=-1` gravado no pr?ximo jogo e o filtro DSX `Fl_Jogou=0`. Usar como hip?tese, n?o como corpo original certificado.


## AUD-932 - CancelarRodada versus sp_CancelaRodada (2027-01-01)

O m?todo nativo `Proc_15_18_4B0730` (alias `CancelarRodada`) chama `sp_InterrompeRodada(ID_Rodada)`, n?o `sp_CancelaRodada`. O SQL candidato de `sp_InterrompeRodada` marca StatusRodada=255, Fl_Interrompida=-1, Dt_FimRodada, desabilita pr?-venda e marca jogos como jogados exceto Cd_Jogada=255. `sp_CancelaRodada` ? distinto: quatro par?metros, StatusRodada=254 e INSERT em Rodadas_Canceladas. Corpos candidatos v?m da branch `decompiler`; a identidade DB ainda n?o ? certificada.


## AUD-933 - candidato T-SQL sp_FinalizaRodada (2027-01-01)

O binder cliente tem um par?metro `ID_Rodada` (AUD-914), igual ? assinatura do cat?logo. O corpo candidato da branch `decompiler` marca `Rodada_Jogadas.Fl_Jogou=-1` exceto `Cd_Jogada=255`, define `Rodadas.Dt_FimRodada=GETDATE()` e `Programacao.Situacao=4` (coment?rio: programa??o efetuada). O corpo no cat?logo de origem est? truncado e o arquivo usa `dbBingo`, n?o comprovadamente `dbBingo_Origem_2004`; sem?ntica permanece candidata.


## AUD-934 - ControlInfo sem getter callsite (2027-01-01)

`pnlTela` (ID40 / getter derivado `+0x398`) e `cboProgramacao` (ID42 / `+0x3A0`) n?o t?m ocorr?ncias desses acessors no listing completo de `frmSorteioRandomico`. Permanecem apenas no invent?rio ControlInfo/designer; n?o inferir membros nem declarar n?o-uso runtime.


## AUD-935 - cboProgramacao TypeLib/callsites (2027-01-01)

`cboProgramacao` (ControlInfo ID42, getter `+0x3A0`) tem 17 callsites em sete procedimentos. TypeLib `ssdw3bo.ocx` confirma `_DSSDBCombo`: `DataSourceList` DISPID `0x3F1`, `Bookmark` `0x09`, `Value` `0x2E`, `DroppedDown` `0x0F`. Cinco chamadas em `004B3CA5`, `004B3D48`, `004B179B`, `004B1849` e `004D74B8` usam `Text` (DISPID `0xFFFFFDFB` / -517), conforme AUD-907 e AUD-906; a leitura `-5` da primeira vers?o da AUD-935 foi erro de transcri??o, corrigido pela AUD-936. O seletor `0x8001000D` em `004BBFAE` permanece seletor de form accessor sem membro identificado. `pnlTela` ID40/+0x398 n?o tem getter callsite no listing completo (AUD-934).


## AUD-936 - corrigir seletores Text de cboProgramacao (2027-01-01)

AUD-907 registra os cinco callsites `004B3CA5`, `004B3D48`, `004B179B`, `004B1849` e `004D74B8` com DISPID `0xFFFFFDFB` (-517), membro `Text`, retorno BSTR e TypeLib confirmada; AUD-906 detalha `004D74B8`. A primeira vers?o da AUD-935 transcreveu incorretamente o valor como -5. AUD-935 CSV/MD e state map foram corrigidos. `0x8001000D` em `004BBFAE` permanece seletor de form accessor sem membro identificado. Documenta??o apenas; nenhum bin?rio ou fonte VB6 alterado.


## AUD-937 - cboProgramacao.Text como data/hora (2027-01-01)

O fluxo nativo confirma usos dos cinco getters `Text` identificados em AUD-936: `004B3CA5` faz Trim e valida texto n?o vazio; `004B3D48`, `004B179B`, `004B1849` e `004D74B8` passam o BSTR a `__vbaDateStr`, comparando ou armazenando o resultado em `Me+0x44`. O detalhe de `004D74B8` j? consta na AUD-906. Interpreta??o como data/hora selecionada ? sustentada pela convers?o e pelo campo de estado; sem teste de parsing regional ou captura de ponteiro COM.


## AUD-938 - reconcilia??o Fl_Jogou cliente/DSX versus SP candidato (2027-01-01)

A DSX serializada cont?m `qryBuscaJogoRodada` (`0x4D6`/recordset `0x583`) com `Fl_Jogou=0` e `qryAtuJogoRodadaAtual` (`0x4F1`) que grava `Fl_Jogou=-1` para ID_Rodada/Cd_Jogada; o callsite nativo `004CEBB6` passa esses dois valores. O SQL candidato `sp_SORTEIO_Ganhadores` na branch `decompiler` tamb?m marca `-1` a pr?xima jogada selecionada. Se pareado com este cliente, pode antecipar a marca??o e fazer a consulta subsequente filtrar essa linha. A discrep?ncia permanece condicional: `USE [dbBingo]` e proveni?ncia da branch n?o certificam identidade com `dbBingo_Origem_2004`; sem corpo original implantado e pareamento de vers?es n?o h? bug confirmado. Nenhum SQL executado.


## AUD-939 - amplia??o da busca TypeLib para 0x8001000D (2027-01-01)

Busca bytes-only em 9 TypeLibs MSFT (421 TypeInfos, 1.778 fun??es, 2.127 vari?veis) n?o encontrou DISPID exato `0x8001000D`. `ISSBase.Enabled` e `_DSSDBCombo.Enabled` s?o `0xFFFFFDFE` (-514); `_DSSDBCombo.Text` ? `0xFFFFFDFB` (-517). `gtdate32.ocx` cont?m TypeLib SLTG ainda n?o decodificada e foi preservada como pend?ncia. O selector continua sem propriedade nomeada; ver AUD-939.


### AUD-939 - fechamento da lacuna SLTG gtdate32 (CI run 53202241212)

A TypeLib SLTG de `gtdate32.ocx` foi decodificada com `winedump-stable` no workflow `VB6 TypeLib parser validation`, conclus?o `success`: 39 TypeInfos, exit code 0, stderr vazio. Os 89 registros textuais `memid` n?o cont?m `0x8001000D`; a busca no payload pelos bytes DWORD little-endian `0D 00 01 80` tamb?m retornou zero ocorr?ncias. O recurso extra?do e o dump completo est?o no artifact `18425783060` (SHA-256 `debcd9de4ac67d77684638cef83ed2691b98e9c38f88a017b0e7fcf598e12b18`). A pend?ncia SLTG da primeira vers?o da AUD-939 foi encerrada para esta verifica??o; a sem?ntica interna do form-accessor selector continua n?o identificada.


## AUD-940 - candidato sem?ntico Enabled para 0x8001000D (2027-01-01)

Os 54 callsites do selector foram associados ao tipo Variant usado por `__vbaLateIdSt`: 36 `VT_BOOL` (0x000B) e 18 `VT_BYREF|VT_BOOL` (0x400B). As seis fam?lias de controles (SSCommand, SSOleDBCombo, TDBDate, TDBTime, TDBNumber e TDBGrid) exp?em `Enabled`; as interfaces mapeadas usam DISPID `0xFFFFFDFE` (-514), inclusive `ISSBase.Enabled`. O procedimento `Proc_10_17_49E0A0` (alias candidato `Habilitar`) aplica o mesmo argumento Boolean a 22 controles, com quatro invers?es `NOT arg_C` e 18 usos ByRef. `Enabled` passa a ser o candidato sem?ntico mais forte, mas n?o confirmado: `0x8001000D` continua sendo argumento do form accessor, e a tradu??o interna para o DISPID -514 n?o foi demonstrada. Ver AUD-940; manter o selector e o estado n?o resolvido nos ledgers.


### AUD-940 - valida??o automatizada e CI (2027-01-01)

O novo validador `tools/vb6_form_accessor_selector_audit.py` foi integrado ao workflow; 3 testes focados e a su?te completa `tools/tests` (179 testes) passaram. GitHub Actions run `53203160683` (run #361) concluiu `success`; o passo AUD-940 confirmou 54 callsites, 36 `VT_BOOL`, 18 `VT_BYREF|VT_BOOL` e seis interfaces `Enabled`, sobre 1.918 + 5.522 linhas de invent?rio TypeLib. Artefato `18426362597` preserva o relat?rio JSON. O resultado permanece `Enabled` como candidato forte, n?o confirmado.

## AUD-941 - DataEnvironment DSX e lacuna do startup (2027-01-01)

Static inspection of Project.vbp, envJogoBingo.dsr and envJogoBingo.dsx identified 34 DataEnvironment commands (26 queries, 8 stored-procedure calls). AUD-955 extracts 34/34 CommDispId/RsDispId pairs; 11 command IDs and 8 positive Recordset IDs have native callsites, while 23 command IDs remain unmatched. Project.vbp declares Startup="Sub Main", but no Sub Main body appears in recovered listings. basCONST.bas, basSORTEIO.bas and Rotinas.bas are 0-byte files in this external copy. envJogoBingo.dsr contains Proc_1_0_47ACD0 and Proc_1_1_47B890. The DSX client commands qryBuscaJogoRodada and qryAtuJogoRodadaAtual show Fl_Jogou=0 and Fl_Jogou=-1 respectively; the server-side SQL candidate remains uncertified. No database or COM component was executed. See AUD-941 and AUD-955.

## AUD-942 - cruzamento de nomes DSX com callsites nativos (2027-01-01)

The literal search found sp_NovaRodada and sp_AtuInfoRodada_Config in qryBINGO.bas. AUD-954 reclassifies them as CommandText values on dynamic ADODB.Command objects, not DataEnvironment.Commands lookups. AUD-955 extracted all 34 numeric ID pairs; 11 CommDispIds have native callsites and 23 remain unmatched. See AUD-942/AUD-954/AUD-955.

## AUD-943 - DataEnvironment command-object setup (2027-01-01)

`docs/audits/AUD-943-DATAENVIRONMENT-COMMAND-OBJECT-SETUP-20270101.md` registra os callsites 004A13E1/004A4A6D (+0x30), +0x4C, +0x48 e +0x28. Correcao AUD-954: sao operacoes ADODB.Command/Parameter, nao receiver DataEnvironment. +0x30 CommandText put; +0x4C Parameters getter; +0x48 CreateParameter candidato; +0x28 setter no Parameter retornado (Value candidato, nao confirmado).

## AUD-944 - DataEnvironment vtable-slot census (2027-01-01)

Census estático de `qryBINGO.bas`, deduplicado por endereço `loc_`: `+0x28` 54 callsites em 17 procedures; `+0x30` 49 em 16; `+0x48` 27 em 15; `+0x4C` 68 em 17. Os offsets aparecem em um grupo amplo de procedures e não apenas nos dois exemplos de AUD-943. A contagem depende do listing e da deduplicação por endereço; o arquivo contém trechos repetidos/sobrepostos. Não atribuir nomes de métodos nem semântica de execução sem interface/implementação autoritativa. Ver `docs/audits/AUD-944-DATAENVIRONMENT-VTABLE-SLOT-CENSUS-20270101.md` e CSV.


## AUD-945 - cruzamento ADO Command/Parameters com vtables (2027-01-01)

A analise estatica de MSADO20/MSADO21 mapeou os contratos ADO; os IIDs do executavel e os 19 callsites Command.Execute foram identificados estaticamente em AUD-948. Sucesso e efeito em runtime nao foram provados.


## AUD-946 - census de parâmetros ADO e reconciliação DSX (2027-01-01)

O cruzamento das 27 VAs distintas de CreateParameter com MSADO20 DataTypeEnum e ParameterDirectionEnum recuperou nomes, tipos, direcoes e tamanhos. A AUD-949 mapeou os 15 comandos dinamicos e comparou DSX: sp_NovaRodada tem dois placeholders, mas o primeiro rotulo serializado e Dt_IniRodada versus Cd_Rodada no ADO/candidate; sp_AtuInfoRodada_Config tem retorno + um placeholder no texto DSX, enquanto a metadata serializada lista tres nomes e o binder nativo cria tres InputOutput. A associacao DSX permanece pendente. Ver AUD-946 e AUD-949.


## AUD-947 - TypeLib MS Data Environment / MSderun e envJogoBingo.dsr (2027-01-01)

O `MSDERUN.DLL` referenciado no Project.vbp existe localmente (136.192 bytes; SHA-256 `b49a5bdd1fd88de34d807d68a8e18068ef906844d925d3a486f5bea4a031ee84`) e contém TypeLib MSFT GUID `3d5c6bf0-69a3-11d0-b393-00a0c9055d8e`, com 7 TypeInfos. A interface `_HDataEnvironment` IID `c0e45033-5775-11d0-b388-00a0c9055d8e` declara Connections em `+0x04` e Commands em `+0x08`; os callsites do receiver raiz `arg_8` em `envJogoBingo.dsr` (0047AD22 e 0047B875) coincidem. O mesmo DSR mostra uma cadeia contextual ADO: `_ADO.Properties` +0x1C, `Properties.Item` +0x28, `Property.Value` put +0x20 e `_Connection15.Open` +0x50. O call +0x44 em 0047B787 foi excluído da associação ADO porque o receiver foi reassinalado via `rtcErrObj`. A TypeLib MSderun não expõe TypeInfos completos DECommand/DEParameter; o contrato completo desses objetos continua em aberto. Ver `docs/audits/AUD-947-MSDERUN-DATAENVIRONMENT-TYPELIB-CROSSWALK-20270101.md/.csv`. Nenhum binário, DSR/DSX ou componente foi alterado.

## AUD-948 - crosswalk COM por IID e execução ADO (2027-01-01)

A análise de Sorteio.exe identificou o CLSID ADODB.Command 00000507 em VA 0041C3C0 e o IID _Command15 00000508 em 0041C3F0; o descritor passado a __vbaNew em 0041C3E0 é usado em 15 VAs distintas. O cruzamento de __vbaHresultCheckObj com MSADO20/MSADO21 e MSVBVM60 mapeou slots por IID, inclusive 19 chamadas Command.Execute (+0x44/_Command15), 27 CreateParameter, 27 Append, 34 Parameters.Item, 27 Parameter.Value put e 7 Value get. O mesmo +0x44 também corresponde a _ErrObject.Raise em 21 VAs; +0x1C corresponde a _ErrObject.Number em 21 VAs. Foram mapeadas chamadas de Recordset, Fields, Field e Connection. CommandType: 8 adCmdStoredProc e 7 adCmdText. Ver docs/audits/AUD-948-ADO-IID-VTABLE-EXECUTION-CROSSWALK-20270101.md/.csv. A AUD-947 foi corrigida: +0x04/+0x08 no receiver arg_8 não foram atribuídos a getters DataEnvironment; são calls base compatíveis com AddRef/Release. As 23 pendências DSX continuam abertas até provar vínculo com as instâncias ADO dinâmicas.


## AUD-949 - inventário dos comandos ADO dinâmicos e reconciliação DSX (2027-01-01)

Foram mapeadas 15 configuracoes explicitas de CommandText em qryBINGO.bas (8 stored procedures, 7 SQL textuais, 27 parametros). CMD-01/sp_SORTEIO usa slot global 004DC138 com teste de Nothing para inicializacao/reutilizacao; var_D0 e var_D4 sao aliases em caminhos mutuamente exclusivos. Ver AUD-949 e AUD-951. O mapa dos 15 slots globais esta em AUD-952.


## AUD-950 - crosswalk das assinaturas ADO com SQL candidates (2027-01-01)

A branch origin/decompiler contém oito scripts SQL candidatos correspondentes aos oito stored procedures dinâmicos do binder ADO. A comparação encontrou cinco assinaturas essencialmente exatas, duas compatíveis por ordinal/conversão e uma parcial (sp_SORTEIO: @Cancelar vs Fl_Cancelar e smallint vs adInteger para FimRodada). sp_AtuInfoRodada_Config candidato declara três OUTPUT, compatíveis com os três InputOutput nativos; o texto DSX tem retorno + um placeholder, mas os metadados serializados listam três nomes, exigindo decodificação. sp_SORTEIO candidate inclui INSERT INTO BolasRodada, mas os scripts foram adicionados em um único commit de upload e o catálogo SQL Server da cópia MDF/LDF reportou zero módulos; portanto todos permanecem CANDIDATE_ONLY, não SQL original certificado. Nenhum script foi copiado/mesclado da branch decompiler. Ver docs/audits/AUD-950-ADO-SQL-CANDIDATE-SIGNATURE-CROSSWALK-20270101.md/.csv.

## AUD-951 - caminho ADO alternativo de sp_SORTEIO e ganhadores candidate (2027-01-01)

Proc_11_0 testa o slot global 004DC138 contra Nothing em 0049EF75; o resultado zero desvia para reutilizacao em 0049FD0D. O outro caminho cria Command em 0049EF8D, grava no slot em 0049EFAB, configura sp_SORTEIO em 0049F10C e executa em 0049FC95. O caminho de reutilizacao carrega o slot para var_D4 em 0049FD14 e executa em 004A08EB. O JMP 0049FD08 torna os caminhos alternativos, nao sequenciais. Ver AUD-951.
O SQL candidate sp_SORTEIO_Ganhadores marca a proxima jogada Fl_Jogou=-1 apos transicao de vitoria; o binder cliente qryAtuJogoRodadaAtual marca a Cd_Jogada fornecida. As atualizacoes podem ser complementares. A suspeita AUD-938 permanece aberta, nao confirmada como defeito. Ver AUD-951.

## AUD-952 - mapa dos slots globais de ADODB.Command (2027-01-01)

O listing Sorteio.bas associa os 15 CommandText setters de AUD-949 a 15 slots na base global 004DC138: +0x00, +0x08, +0x2C, +0x34, +0x38, +0x3C, +0x40, +0x50, +0x58, +0x60, +0x68, +0x6C, +0x70, +0x74 e +0x78. CMD-01/sp_SORTEIO ocupa +0x00; CMD-02/sp_NovaRodada ocupa +0x08. Guards __vbaObjIs contra Nothing no mesmo slot foram confirmados para CMD-01, CMD-02, CMD-04, CMD-05, CMD-06, CMD-07, CMD-11, CMD-12, CMD-13 e CMD-14. Para CMD-03, CMD-08, CMD-09, CMD-10 e CMD-15 os guards observados usam slots adjacentes distintos. Ver AUD-952.

## AUD-953 - fluxo raw do selector 0x8001000D (2027-01-01)

As listagens raw confirmam o fluxo selector -> accessor do formulario -> __vbaObjSet -> __vbaLateIdSt em dois exemplos: frmProgramacao.txtDataInicio (push 0049E132, accessor 0049E140/+0x34C, ObjSet 0049E14B, LateIdSt 0049E152) e frmSorteioRandomico.cboProgramacao (push 004BBFA0, accessor 004BBFAE/+0x3A0, ObjSet 004BBFB9, LateIdSt 004BBFC0). Ambos usam VT_BOOL. O selector e consumido pelo accessor e nao aparece como DISPID direto para __vbaLateIdSt. Enabled continua candidato forte, nao confirmado, pois a traducao interna para DISPID -514 e a implementacao do wrapper nao foram recuperadas. Ver AUD-912, AUD-940 e AUD-953.

## AUD-954 - TypeLib DataEnvironment e reclassificacao ADO (2027-01-01)

Registry confirms designer CLSID C0E45035 -> MSDE.DLL 6.01.9782 at C:\Program Files (x86)\Common Files\DESIGNER\MSDE.DLL and runtime CLSID 3D5C6BF2 -> MSDERUN.DLL 6.00.8804 at D:\Aplicativos\Sorteio_Runtime_20261229\MSDERUN.DLL. Registered TypeLib LIBIDs are C0E45030 and 3D5C6BF0. The registered MSDE TypeLib has 11 TypeInfos; its anonymous entry declares 1 function/40 variables with a null member-block pointer and is preserved as unresolved. The 10 named MSDE TypeInfos and 6 named MSDERUN TypeInfos have identical member maps versus the legacy MSDE copy (107 members total). Parser handles the anonymous entry; tools tests: 180 passed. See AUD-954 REGISTERED/LEGACY inventories and member-comparison CSV.

## AUD-955 - DSX CommDispId/RsDispId e callsites nativos (2027-01-01)

O binario envJogoBingo.dsx fornece 34 pares CommDispId/RsDispId; 11 CommDispIds e 8 RsDispIds positivos tem callsites nativos, 23 comandos permanecem sem callsite. AUD-956 confirma o blob DSX byte a byte com a branch decompiler e os 34 offsets de nomes (34/34); a branch tambem fornece 79 registros de parametros com 79 offsets unicos e zero divergencias de releitura, sem validacao runtime/provider. Ver AUD-955 e AUD-956. A valida??o direta de Sorteio.exe confirmou os mesmos 32 callsites (11 Comm + 21 Rs) no padr?o push-immediate + helper late-bound, sem matches adicionais. A busca de operandos imediatos dos 34 IDs pendentes encontrou somente dois falsos positivos (retf 0x4F7 e ljmp selector 0x4D5), sem helper late-bound; os outros 32 nao aparecem como operandos imediatos decodificados.

## AUD-954 parser/provenance correction (2027-01-01)

The initial MSDE TypeLib inventory used an unregistered 6.00.3005 copy. The active registered designer is MSDE.DLL 6.01.9782; its MSFT TypeLib has one anonymous TypeInfo with a null member-block pointer. `tools/vb6_typelib_inventory.py` now records that entry without dereferencing the MSFT header and successfully parses the 10 named interfaces. Registered and legacy named member maps compare identical. Registered runtime is MSDERUN.DLL 6.00.8804 and matches the project copy. The registered CLSIDs are C0E45035 (designer) and 3D5C6BF2 (runtime).

## AUD-956 - reconciliacao entre branches DSX/ADO (2027-01-01)

A branch `decompiler` commit b1dcefca3f9e28227c91d5b49edd0e5bcad50248 contem o mesmo DSX binario que o arquivo local (Git blob cb29b8f2043ce0500117d80394c4c1df02243f5a); 34/34 offsets iniciais de nomes conferem. A branch fornece 79 registros de parametros em 22 grupos, 79 offsets unicos e zero divergencias de releitura, mas sem validacao runtime/provider. O binder ADO candidate possui 16 ramos VA (12 com arrays de parametros, quatro sem) e diverge do DSX em sp_NovaRodada, sp_AtuInfoRodada_Config, sp_VenderCartelasPreVenda e qryVerStatusRodada; qryAtuStatusRodada tem SQL correspondente, mas tipos candidatos divergentes. O DSR tem instrucoes equivalentes apos normalizacao, mas nao e byte-identico. Ver docs/audits/AUD-956-CROSS-BRANCH-DSX-PARAMETER-AND-ADO-BINDER-RECONCILIATION-20270101.md e os artefatos AUD-956 associados. A busca por 47 VAs de nomes PE encontrou referencias de codigo para apenas dois comandos (sp_NovaRodada e sp_AtuInfoRodada_Config), quatro usos no total, todos no caminho de CommandText ADO; os outros 32 nomes nao tiveram referencia direta no corpus. O binder candidate tem 16 ramos VA (12 com parametros, quatro sem); cinco tem relacao direta por nome/texto com os 34 comandos DSX e 11 nao tem correspondencia direta. Ver AUD-956-ADO-BINDER-TO-DSX-COMMAND-CROSSWALK-20270101.csv. A matriz de cobertura classifica 11 comandos com Comm callsite (oito tambem com Rs, tres Comm-only), dois com literais ADO dinamicos, tres com relacao de binder sem Comm e 18 sem referencia direta no corpus; ver AUD-956-DSX-COMMAND-COVERAGE-MATRIX-20270101.csv.
AUD-958 confirma a TypeLib ADO 6.1 do host, os IIDs ADO legados referenciados no PE e o mapa receiver-aware: Command.ActiveConnection +0x28, Parameters.Append +0x28, Parameter.Value get +0x28/put +0x2C, Command.Execute +0x44. Os fluxos sp_NovaRodada e sp_AtuInfoRodada_Config foram rastreados ate Execute; 50 callsites estao no CSV AUD-958; nao inferir que todos os slots de mesmo offset tenham o mesmo membro.
AUD-957 associa 32 callsites DSX (11 CommDispId, 21 RsDispId) a seis procedimentos; AchaJogoRodadaAtual concentra 18. O CSV guarda os headers/VA do listing e nao prova fluxo runtime.
AUD-959 aprofunda AchaJogoRodadaAtual: ordem DSX qryBuscaJogoRodada -> qryAtuJogoRodadaAtual -> qryBuscaCadJogada; argumentos ID_Rodada/Cd_Jogada; 39 vtable calls, 27 slots ADO resolvidos via Recordset15/Fields15/Field20 e 4 slots VB6._Label.Caption resolvidos; 6 chamadas auxiliares/Err ainda sem membro.
AUD-960 liga AchaJogoRodadaAtual a Proc_15_36_4CDC20 (004CDE96), chamado unicamente no listing por tmrIniSorteio_Timer via Proc_15_35_4CD2C0; o contexto inclui SQL textual Fl_Interrompida=-1. O retorno e invertido/normalizado, mas a condicao de ramo seguinte nao foi provada. Ver docs/audits/AUD-960-ACHAJOGORODADA-CALLER-CHAIN-AND-BOOLEAN-CONSUMPTION-20270102.md.
AUD-961 aprofunda Proc_15_37_4CFD50 chamado em 004CDF31: query textual SELECT StatusRodada FROM Rodadas WHERE ID_Rodada=..., campo StatusRodada, mensagem de estado e referencia VerRodadaJogoValido; 12 chamadas vtable permanecem sem IID/membro individual. Ver docs/audits/AUD-961-PROC-15-37-STATUSRODADA-STATIC-FLOW-20270102.md.


## AUD-959–AUD-962 — fluxo AchaJogoRodadaAtual e validação StatusRodada

- AUD-959 mapeia 39 chamadas vtable no corpo de `AchaJogoRodadaAtual` (VA `004CE2B0`), distinguindo Recordset15, Fields15, Field20 e VB6._Label por IID. A função retorna Boolean Variant; campos `Cd_Jogada` e `Descricao` foram identificados, mas quatro chamadas auxiliares/Err e dois slots candidatos IUnknown permanecem sem nome.
- AUD-960 rastreia a cadeia lexical `tmrIniSorteio_Timer` → `Proc_15_36_4CDC20` → `AchaJogoRodadaAtual`; o retorno é envolvido por `Not`/ `CBool`, mas o teste que precede `Proc_15_37_4CFD50` é sobre `var_2C`. Não foi provado que o Boolean da função controle diretamente esse ramo.
- AUD-961 confirma no listing a montagem textual de `SELECT StatusRodada FROM Rodadas WHERE ID_Rodada = ...`, o campo `StatusRodada` e a mensagem `Rodada não Iniciada ou Terminada !!!`. O argumento concatenado é `arg_C`; o significado do argumento `eax+70h` do chamador e os valores de estado permanecem abertos.
- AUD-962 confirma que `0041A6EC` é alvo recorrente de `__vbaNew` no listing, mas não identifica classe/ProgID/IID. A string `VerRodadaJogoValido` ocorre uma vez como texto de contexto, sem chamada direta comprovada ou definição localizada. Não atribuir semântica a offsets vtable sem IID receptor.
- Artefatos: `docs/audits/AUD-959-ACHAJOGORODADA-ADO-RECORDSET-FLOW-20270101.md`, `AUD-960-ACHAJOGORODADA-CALLER-CHAIN-AND-BOOLEAN-CONSUMPTION-20270102.md`, `AUD-961-PROC-15-37-STATUSRODADA-STATIC-FLOW-20270102.md` e `AUD-962-PROC-15-37-OBJECT-AND-VALIDATION-TRACE-20270102.md`.
- Nenhum SQL foi executado, nenhuma base foi aberta e nenhum código funcional do shell foi alterado. O shell permanece documental/parcial e sem equivalência VB6 original demonstrada.

## AUD-963 — identidade do Recordset, def-use Boolean e StatusRodada (2027-01-02)

A leitura dos bytes do PE resolve `0041A6EC`: seu descritor aponta para `0041A6DC`, cujo GUID é CLSID `{00000535-0000-0010-8000-00AA006D2EA4}`; o registro do host associa-o a `ADODB.Recordset` / ProgID `ADODB.Recordset.6.0`. O receptor criado em `Proc_15_37_4CFD50` usa IID `{0000050E-0000-0010-8000-00AA006D2EA4}` (`Recordset15_Deprecated`) nos checks de HRESULT. Os 12 callsites foram resolvidos receiver-aware: oito Recordset15, um Fields15, um Field20 e dois `_ErrObject` (`Number` e `Raise`). Ver AUD-963 CSV.

AUD-963 corrige o def-use de AUD-960: `var_BC`, derivado de `Not` sobre o Variant retornado pelo slot `+0x710` e normalizado por `__vbaBoolVarNull`, é a condição testada em `004CDF04`/`004CDF06`. Quando `var_BC==0`, o código copia `arg_8+0x70` para `var_B4` e chama o método de formulário `+0x7A4` em `004CDF31`; quando diferente de zero, pula essa chamada. `var_2C` é objeto local usado depois em outro slot `+0x7C`, não o predicado do ramo.

Em `Proc_15_37_4CFD50`, `[arg_8+0x7C]` é comparado com 10 e 11: valores fora do intervalo inclusivo `10..11` produzem dois beeps, MsgBox `Rodada não Iniciada ou Terminada !!!` / `INFORMAR BOLA SORTEADA` e Boolean false; 10 ou 11 preservam Boolean true. Isso prova o predicado client-side, não a semântica de negócio dos códigos.

Dos 34 comandos DSX, 11 têm callsite Comm, 2 têm literais ADO dinâmicos, 3 têm relação de binder sem Comm callsite e 18 não têm referência direta no corpus pesquisado. Os 23 fora da primeira classe permanecem em categorias distintas, não são comandos provadamente sem uso. Os cinco supostos DISPID -5 de `cboProgramacao` são `0xFFFFFDFB` (-517), TypeLib-confirmed `_DSSDBCombo.Text` BSTR; somente `0x8001000D` permanece selector de accessor de formulário sem membro traduzido.

AUD-963 supersede a incerteza de identidade em AUD-962 e a afirmação sobre `var_2C` em AUD-960. Nenhum runtime/SQL/COM activation foi executado. Ver `docs/audits/AUD-963-PROC-15-37-RECORDSET-DEFUSE-DSX-RECONCILIATION-20270102.md` e `AUD-963-PROC-15-37-VTABLE-CALLS-20270102.csv`.

## AUD-964 — priorização dos 23 CommDispIds DSX pendentes (2027-01-02)

O cruzamento dos 23 comandos DSX sem Comm callsite com os 79 registros de parâmetros extraídos da cópia byte-idêntica na branch `decompiler` encontrou 17 comandos com parâmetros e seis sem registros associados; o inventário completo contém 79 registros em 22 grupos. Os maiores grupos pendentes são `qryAtuConfigRodada` (13), `qryAtuConfigGeralRodada` (11), `qryAtuConfigRodadRES` (10) e `qryAtuConfigGeralPreVenda` (9). `Param1`–`Param10` e outros campos permanecem candidatos estáticos, sem contrato runtime. Os 23 continuam divididos em dois nomes de CommandText ADO dinâmico, três relações de binder sem Comm callsite e 18 sem referência direta no corpus; nenhum deve ser classificado como inutilizado. Ver `docs/audits/AUD-964-DSX-PENDING-COMMAND-PARAMETER-PRIORITY-20270102.md/.csv`.

## AUD-965 — crosswalk ordinal SQL/parameters dos quatro comandos DSX de configuração (2027-01-02)

O exame da branch `origin/decompiler` identificou SQL embutido e sequência de placeholders para `qryAtuConfigRodadRES` (10), `qryAtuConfigGeralPreVenda` (9), `qryAtuConfigGeralRodada` (11) e `qryAtuConfigRodada` (13); as contagens coincidem exatamente com os registros serializados de parâmetros. Em `qryAtuConfigGeralRodada` e `qryAtuConfigRodada`, os nomes semânticos preservados coincidem com a ordem das colunas SQL. Nos outros dois comandos, `ParamN` continua opaco: o ordinal pode ser relacionado à coluna SQL, mas não equivale à recuperação do nome original do parâmetro. Os tipos/tamanhos continuam metadados candidatos. `DSX_INDIRETAS_BINDERS.csv` não lista callsite para esses quatro CommDispIds; permanecem `pending_designer_call`/sem callsite corroborado. Não altera a classificação de uso runtime de AUD-964. Ver `docs/audits/AUD-965-DSX-CONFIGURATION-SQL-ORDINAL-CROSSWALK-20270102.md/.csv`.

## AUD-966 — separação entre `cmdAtualizar` e comandos DSX (2027-01-02)

O handler `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` constrói dinamicamente UPDATE de 13 atribuições em `Rodada_Config` e o entrega a `ADODB.Connection.Execute` em `0047CC08` (slot `Connection15 +0x40`). `qryAtuConfigGeralRodada` (`0x4E8`) é outro comando DSX, com 11 parâmetros e mesma tabela/11 colunas sobrepostas, mas sem callsite nativo corroborado. Não equiparar a sobreposição a uma chamada desse Command: o caminho conhecido do handler é SQL dinâmico por Connection.Execute. `qryAtuConfigRodada` (`0x556`) e `qryAtuConfigRodadRES` (`0x46D`) atualizam `Rodadas` com predicado `ID_Rodada`; `qryAtuConfigGeralPreVenda` (`0x4E6`) atualiza `PreVenda_Config`. Permanecem sem callsite confirmado. Escopo de linhas do UPDATE dinâmico permanece aberto por ausência de WHERE literal. Ver AUD-966.

## AUD-967 — triagem nativa dos quatro comandos DSX de configuração (2027-01-02)

Os quatro comandos `0x46D`, `0x4E6`, `0x4E8` e `0x556` são P3 na matriz de 23 pendentes, sem Recordset/ControlInfo/descritor de receiver; todos permanecem `pending_designer_call`. O scan DWORD mostra somente metadados DSX para `0x46D`, `0x4E6`, `0x4E8` e `0x556`, mais dois candidatos: `004D2425` é um Jcc rel32 cujo displacement numérico coincide com `0x4E8` (falso positivo, destino `004D2911`); `00419CBC` para `0x556` continua contexto de dados não resolvido, sem callsite demonstrado. A prioridade de trabalho passa a ser a correlação dos 11 P1 receiver descriptors e os três P2 binders, sem promover os quatro P3 por coincidência numérica/textual. Ver AUD-967.

## AUD-968 — reclassificação dos descritores P1 do DataEnvironment (2027-01-02)

Os 11 itens P1 da matriz de prioridade são descritores/metadata EVENT_SINK dos Recordsets associados ao DataEnvironment, não receivers Command15 nem prova de execução DSX. Os 11 descritores compartilham owner `0040EDDC` e sete thunks EVENT_SINK; seus ControlInfoEventTable têm `count=0` e `no_local_event_entries`, e `DE_DESCRIPTOR_XREF_FULL` registra `metadata_verified_no_execution_site`. A prioridade deve ser entendida como `P1_recordset_descriptor_metadata`: rastrear os objetos Recordset pelos offsets `+0x44..+0x74`, sem inferir callsite de Command. O DataEnvironment em si tem um evento declarado separado (`0040F3B0`, count 1), não transferível aos Recordsets. Ver AUD-968.

## AUD-969 — caller DSX de leitura em `frmConfigGeralRodada.Form_Activate` (2027-01-02)

`Form_Activate` (`0047D770`) recupera `rsqryCadConfigGeralRodada` pelo DISPID `0x558` em `0047D883`, consulta `Recordset15.State` (`+0xDC`) em `0047D8C7`, fecha condicionalmente (`+0x80`) em `0047D92D` e invoca `qryCadConfigGeralRodada` pelo DISPID `0x4AC` em `0047D9BA`. O DSX confirma `SELECT * FROM Rodada_Config`, zero placeholders, Recordset offset `+0x48`. Não confundir com `qryAtuConfigGeralRodada` (`0x4E8`, UPDATE de 11 parâmetros sem caller) nem com `cmdAtualizar` (UPDATE dinâmico de 13 campos por `Connection.Execute`, AUD-966). Ver AUD-969.

## AUD-970 — ObjectInfo nativo e def-use de `cmdAtualizar` (2027-01-02)

A ObjectTable do PE aponta o descritor `frmConfigGeralRodada` em `00417DD4` para ObjectInfo `0040F88C`. O OptionalObjectInfo inline informa 37 ControlInfo records em `0040F90C` (stride `0x28`): 36 controles e sentinela Form. A auditoria preserva os DWORDs brutos, nomes, ControlIDs e getter slots `0x2F8+4*ControlID`. O cruzamento fecha os getters dos 13 campos de `cmdAtualizar`: seis valores monetários, quantidade máxima, tipo de série, quantidade por jogador, `Fl_ValorPremioFixo` derivado do resultado late-bound de `cboTipoRodada` (membro não identificado), `TipoRodada` do mesmo combo, `Fl_HabilitarPreVenda` de `chkHabilitarPreVenda` e `Dt_ProxTurno` composto de controles de data/hora. O imediato `0x2E` no combo e `0x2F` no checkbox não foram promovidos a DISPIDs/membros; a semântica do temporário `0x8003` e o ramo `rtcImmediateIf` seguem pendentes (AUD-468/AUD-971). Ver AUD-970 e CSVs nativos.

## AUD-971 — errata de membros late-bound em `cmdAtualizar` (2027-01-02)

A AUD-970 fecha os receptores de controle (`cboTipoRodada` em `+0x37C`, `chkHabilitarPreVenda` em `+0x380`), mas os imediatos `0x2E` e `0x2F` passados aos helpers não foram demonstrados como DISPIDs nem nomes de propriedades. A AUD-468 já estabelece que o resultado late-bound de `cboTipoRodada` passa por `__vbaVarCmpEq` contra temporário `0x8003` e `rtcImmediateIf`, mantendo desconhecidos o significado do temporário, o ramo e a semântica de negócio. `Fl_ValorPremioFixo` permanece derivado desse resultado; `TipoRodada` recebe o Variant do mesmo controle; `Fl_HabilitarPreVenda` vem do checkbox e passa por `__vbaI4Var`. Não transferir `_DSSDBCombo.Value` ou `ISSCheck.Value` de outros controles. Ver AUD-971.

## AUD-972 — crosswalk dos três P2 com binders ADO manuais (2027-01-02)

Foram correlacionados quatro callsites CALL rel32 para três binders manuais: `IniciaRodada` → `004A11E0` (`sp_NovaRodada`), `AchaJogoRodadaAtual` → `004A9530` (SQL UPDATE de StatusRodada), e `ProxSorteio`/`ProximaProgramacao` → `004A4860` (`sp_AtuInfoRodada_Config`). Os contratos não são intercambiáveis com os metadados DSX: `sp_NovaRodada` tem dois parâmetros manuais versus três DSX; `qryAtuStatusRodada` tem SQL/nome/ordem equivalentes, mas dois tipos ADO divergentes; `sp_AtuInfoRodada_Config` tem três parâmetros InputOutput manuais versus ReturnValue+Dt no DSX. P2 deve significar binder manual correlacionado, não invocação do Command designer confirmada. Ver AUD-972 e CSVs.

## AUD-973 — cinco comandos P3 DSX residuais (2027-01-02)

Foram triados `sp_BolaSorteada` (`0x3F9`), `qryInserirGanhadorRodada` (`0x4E4`), `sp_VenderCartelasPreVenda` (`0x510`), `qryExcluirJogadorPreVenda` (`0x513`) e `sp_Chat` (`0x560`). Os cinco têm `recordset_id=FFFFFFFF`, nenhum descriptor/ControlInfo, zero raw immediate push hits e classificação textual sem callsite designer verificado. O binder manual `004A5D70` usa CommandText `sp_EfetivaCompraCartelas` com quatro parâmetros; o DSX `sp_VenderCartelasPreVenda` aponta para `dbo.sp_CompraCartelas` com ReturnValue + dois parâmetros. Relação contextual, não contrato equivalente. Com AUD-967, os nove P3 estão cobertos; permanecem 18 comandos sem referência direta no corpus. Ver AUD-973 e CSVs.

## AUD-974 — `qryVerStatusRodada` e binder manual `VerStatusRodada` (2027-01-02)

`cmdVerVenda_UnknownEvent_9` (`004B4AA0`) chama `004A7BA0` em `004B4B1E`. O binder usa CommandType Text e SQL `Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada, getDate() as Dt`, com parâmetro `ID_Rodada` ADO type 3/Input/size 4; o DSX `qryVerStatusRodada` (`0x478`) tem `pID_Rodada` com mesmo direction/type/size e SQL interno equivalente, mas sem a coluna `getDate()`. O binder mantém Command/Recordset próprios em `004DC138+0x58/+0x5C`; o Recordset designer `rsqryVerStatusRodada` está em DataEnvironment `+0x70` e não tem callsite corroborado. Retorna StatusRodada Long (Null→-1) e escreve `Dt` por referência em `004DC284`. Relação manual ADO correlacionada, não chamada designer confirmada. Ver AUD-974.

## AUD-975 — matriz dos 18 comandos DSX sem referência direta (2027-01-02)

Após separar os cinco comandos com relações manuais ADO/CommandText (AUD-972/AUD-974 e relação contextual AUD-973), permanecem 18 sem callsite direto corroborado. São 10 P1 recordset descriptor metadata e 8 P3 sem descriptor; 12 têm parâmetros e 6 não; operações: 9 SELECT, 4 UPDATE, 1 INSERT, 1 DELETE e 3 SPs com efeito servidor desconhecido. Prioridade: localizar caller do DELETE `qryExcluirJogadorPreVenda` (`Cd_PreVenda=0`), depois INSERT e quatro UPDATEs de configuração, depois SPs e SELECTs. Ver AUD-975 e CSV.

## AUD-976 — execução manual do SQL qryExcluirJogadorPreVenda (2027-01-02)

ProcessaPreReserva (004BE3DE) executa o SQL Delete From PreVenda Where Cd_PreVenda = 0: string em 004BF256, Connection15.Execute +0x40 em 004BF26A. O receiver var_D8 deriva do global 004DC0A8, descriptor 00419654, CLSID ADODB.Connection {00000514-0000-0010-8000-00AA006D2EA4}. O mesmo SQL consta no DSX qryExcluirJogadorPreVenda (0x513, zero parâmetros), mas o caminho nativo é Connection.Execute manual, não CommDispId/Command designer. Ocorre após o loop de processamento PreVenda e após o binder separado 004A5D70 (sp_EfetivaCompraCartelas). Assim, este comando sai da classe sem referência direta e passa a manual_connection_execute_exact_sql_match; permanece sem callsite designer confirmado. Ver AUD-976.

## AUD-977 — contagem atual dos pendentes DSX (2027-01-02)

AUD-976 move `qryExcluirJogadorPreVenda` para `manual_connection_execute_exact_sql_match`: ProcessaPreReserva executa o mesmo DELETE por Connection15.Execute em 004BF26A. Assim, a matriz AUD-975 de 18 sem relação fica supersedida: restam 17 sem relação de execução corroborada (10 P1 descriptor metadata, 7 P3 sem descriptor; 12 com parâmetros, 5 sem; 9 SELECT, 4 UPDATE, 1 INSERT, 3 SP). Seis comandos pendentes têm correlações manuais de forças diferentes; nenhuma equivale automaticamente a invocação direta de Command designer. Ver AUD-976/AUD-977.

## AUD-978 — qryAtuConfigGeralRodada e cmdAtualizar (2027-01-02)

O handler cmdAtualizar_UnknownEvent_9 (0047BCB0) monta UPDATE Rodada_Config e executa Connection15.Execute +0x40 em 0047CC08. As 11 colunas/ordinais do DSX qryAtuConfigGeralRodada (0x4E8) coincidem com as primeiras 11 atribuições; o SQL manual acrescenta Fl_HabilitarPreVenda e Dt_ProxTurno. O receiver var_14C vem do global 004DC0A8, descriptor 00419654, CLSID ADODB.Connection. Classificação: manual_connection_execute_column_superset_match, sem CommDispId callsite confirmado. AUD-977 fica supersedida por AUD-979 (16 restantes sem relação). Ver AUD-978.

## AUD-979 — contagem atualizada dos pendentes DSX (2027-01-02)

AUD-978 move qryAtuConfigGeralRodada (0x4E8) para manual_connection_execute_column_superset_match: cmdAtualizar (0047BCB0) executa UPDATE Rodada_Config por Connection15.Execute em 0047CC08; 11 colunas/ordem DSX coincidem e o SQL manual acrescenta Fl_HabilitarPreVenda e Dt_ProxTurno. A matriz AUD-977 fica supersedida: restam 16 sem relação manual corroborada (10 P1 descriptor metadata, 6 P3 sem descriptor; 11 com parâmetros, 5 sem; 9 SELECT, 3 UPDATE, 1 INSERT, 3 SP). Sete relações manuais/candidatas foram documentadas, nenhuma equivale automaticamente a invocação designer. Ver AUD-978/AUD-979.

## AUD-980 — sp_SORTEIO versus sp_BolaSorteada / qryInserirGanhadorRodada (2027-01-02)

O binder manual sp_SORTEIO (0049EF10) é chamado em 004D13CF a partir do procedimento 004D0750. Seus três primeiros inputs (ID_Rodada, BolaSorteada, Fl_Cancelar) coincidem por ordem/tipo/direction com os inputs do DSX sp_BolaSorteada, mas CommandText/nome diferem, não há ReturnValue DSX equivalente e o binder acrescenta quatro outputs. É vizinho funcional possível, não equivalência provada. qryInserirGanhadorRodada permanece sem caller/binder; a listagem cliente lê GanhadoresRodada em 004D217A e atualiza Jogador.Premios em 004D2586, sem INSERT cliente demonstrado. Não muda os 16 restantes (AUD-979). Ver AUD-980.


## AUD-945 ? cadeia ADO Connection/Recordset/Fields (2027-01-02)

O descritor 00419654 resolve para ADODB.Connection (CLSID 00000514, IID _Connection_Deprecated); o global 004DC0A8 inicia nulo e ? criado por __vbaNew2. Proc_15_37_4CFD50 cria Recordset, configura client-side/keyset/batch-optimistic, consulta StatusRodada por ID_Rodada, abre com opcionais ausentes e desconecta ActiveConnection. Fields.Item("StatusRodada").Value ? convertido para Long e gravado em Me+0x7C. Ver AUD-945.

## AUD-946 ? caller ABI e membros ID_Rodada/StatusRodada (2027-01-02)

Proc_15_36_4CDC20 carrega Me+0x70, copia para local e passa por refer?ncia em 004CDF31 (slot 0x7A4) a Proc_15_37_4CFD50. O callee usa o valor em WHERE ID_Rodada; Me+0x70 ? ID_Rodada. O valor de Fields.Item("StatusRodada").Value ? gravado em Me+0x7C; membro semanticamente identificado como StatusRodada. O retorno ? VARIANT/VT_BOOL; valores aceitos s?o 10 e 11. Fora do intervalo h? dois Beeps e MsgBox "Rodada n?o Iniciada ou Terminada !!!", t?tulo "INFORMAR BOLA SORTEADA". Ver AUD-946.

## AUD-947 ? TypeLib VBA6 e relan?amento de erro (2027-01-02)

O IID A4C466B8-499F-101B-BB78-00AA00383CBB resolve no registro e na TypeLib VBA6 6.0 para _ErrObject. O call 004D059B/slot 0x1C ? Err.Number; 004D0605/slot 0x44 ? Err.Raise com Number recuperado e Source/Description/HelpFile/HelpContext ausentes. Dos 12 calls de Proc_15_37, um ? ADO exato, dois s?o runtime VB6 e nove seguem sem classifica??o. Ver AUD-947.

## AUD-948 ? rastreamento de reconstruction/sorteio_vb6 (2027-01-02)

Foram inventariados 17 artefatos de formul?rio/projeto/documenta??o. Project1.vbp referencia seis formul?rios locais, tr?s formul?rios externos ausentes e dez controles OCX; SorteioReconstrucao.vbp referencia frmMain.frm e cSorteioRandomicoState.cls, sem depend?ncias locais ausentes. Os .frm/.frx s?o preservados como material parcial/decompilado; Project1.vbw ? estado local do IDE e n?o ? versionado. Nenhuma compila??o VB6 ou registro de ActiveX foi executado. Ver AUD-948.


## AUD-945 - ADO Connection/Recordset/Fields (2027-01-02)

Descriptor 00419654 resolves to ADODB.Connection (CLSID 00000514, IID _Connection_Deprecated); global 004DC0A8 starts null and is created through __vbaNew2. Proc_15_37_4CFD50 creates a Recordset, configures client-side/keyset/batch-optimistic cursor settings, queries StatusRodada by ID_Rodada, opens with optional arguments missing and disconnects ActiveConnection. Fields.Item("StatusRodada").Value is converted to Long and stored at Me+0x7C. See AUD-945.

## AUD-946 - caller ABI and ID_Rodada/StatusRodada members (2027-01-02)

Proc_15_36_4CDC20 loads Me+0x70, copies it to a local and passes it ByRef at 004CDF31 (vtable slot 0x7A4) to Proc_15_37_4CFD50. The callee uses the value in WHERE ID_Rodada; Me+0x70 is ID_Rodada. The StatusRodada field value is stored at Me+0x7C. The return is VARIANT/VT_BOOL; valid status values are 10 and 11. Other values cause two Beeps and a MsgBox. See AUD-946.

## AUD-947 - VBA6 TypeLib and Err rethrow (2027-01-02)

IID A4C466B8-499F-101B-BB78-00AA00383CBB resolves through the registry and VBA6 TypeLib 6.0 to _ErrObject. Call 004D059B/slot 0x1C is Err.Number; 004D0605/slot 0x44 is Err.Raise with the retrieved Number and Source/Description/HelpFile/HelpContext omitted. At the time of AUD-947, nine calls remained unclassified; AUD-949 later resolves all nine. The current consolidated map is 12/12: eight Recordset15, Fields15.Item, Field20.Value, _ErrObject.Number and _ErrObject.Raise. See AUD-947 and AUD-949.

## AUD-948 - reconstruction/sorteio_vb6 tracking (2027-01-02)

17 form/project/documentation artifacts were inventoried. Project1.vbp references six local forms, three missing external forms and ten OCX controls; SorteioReconstrucao.vbp references frmMain.frm and cSorteioRandomicoState.cls with no missing local dependencies. The .frm/.frx files are preserved as partial/decompiled material; Project1.vbw is IDE-local state and is not versioned. No VB6 compile or ActiveX registration was performed. See AUD-948.


## AUD-949 - complete Proc_15_37 callsite map (2027-01-02)

The complete native vtable inventory is 12/12 classified. Eight calls map to Recordset15 methods on the constructed object at [EBP-0xE4]; the Fields15.Item call maps through the collection at [EBP-0xD4]; Field20.Value maps through the returned Field at [EBP-0xDC]; two calls map to _ErrObject.Number and _ErrObject.Raise. No callsite remains unclassified. Only Recordset15.Open has an exact VA join in the 113-row ADO catalog; all other ADO methods are mapped through receiver provenance and TypeLib vtable contracts. See AUD-949.


## AUD-950 - ADO enum argument validation (2027-01-02)

The x86 msado15.dll TypeLib 6.1 constants were extracted with pythoncom.LoadTypeLib and ITypeInfo.GetVarDesc. Native values confirm CursorLocation=3, CursorType=1, LockType=4, and Recordset.Open enum arguments -1/-1/-1. These map to adUseClient, adOpenKeyset, adLockBatchOptimistic, adOpenUnspecified, adLockUnspecified and adCmdUnspecified. adUseClientBatch also equals 3 but is marked VARFLAG_FRESTRICTED; the native value alone cannot distinguish the source token. AUD-950 reconciles all 12 argument forms and produces the integrated semantic source overlay.


## AUD-951 - shared global ADO connection lifecycle (2027-01-02)

The PE contains 60 exact lazy-constructor sequences for global slot 004DC0A8, mapped to 38 procedures by the nearest preceding procedure-index address. IAT 0040129C resolves to __vbaNew2; descriptor 00419654 is ADODB.Connection. Connection15 IID 00000515 confirms Provider put (0x84), ConnectionString put (0x24), Open (0x50) and State get (0x88). Provider BSTR is SQLOLEDB; ConnectionString loads the global StrConexao pointer at 004DC0AC. The settings helper uses GetSetting/SaveSetting and a reversible XOR/hex transform for credential values; no values were decoded or recorded. The DataEnvironment-owned Connection.Open at 0047B5A6 is a separate connection path. See AUD-951.

AUD-955 (2027-01-02): Native PE32 disassembly traces the CommandText push source for all 17 global Connection15.Execute callsites. Producer classes: 11 global BSTR pointer slot 004DC094, 4 VB helper returns, 1 static BSTR literal, 1 EBP frame slot. Thirteen callsites show the four-push ABI sequence; four show only a single push in the local window and retain an argument-layout caveat. Full dynamic SQL strings remain unproven. See docs/audits/AUD-955-CONNECTION15-EXECUTE-COMMANDTEXT-DEFUSE-20270102.md.

AUD-956 (2027-01-02): For the 11 Execute calls whose CommandText pointer is loaded from global slot 004DC094, native PE32 def-use confirms the final write is MSVBVM60 __vbaStrMove in all 11; the immediate source helper is __vbaStrCat in 10 and __vbaStrVarMove in 1. This proves the last global BSTR writer, not the complete dynamic SQL expression. See docs/audits/AUD-956-GLOBAL-BSTR-COMMANDTEXT-FINAL-WRITER-20270102.md.

AUD-957 (2027-01-02): In all 10 StrCat-backed global Execute builders, native code loads Me+0x70, converts the integer with __vbaStrI4, moves the BSTR to a local slot, and consumes it in __vbaStrCat. Adjacent SQL fragments indicate ID_Rodada as a strong semantic candidate, pending independent field-layout confirmation. See docs/audits/AUD-957-ME-FIELD70-COMMANDTEXT-20270102.md.

AUD-958 (2027-01-02): The 0047CC08 CommandText path is traced through two __vbaVarCat stages (three Variant frame inputs in each stage), __vbaStrVarMove, and final __vbaStrMove to global BSTR slot 004DC094. This is the distinct Variant-based builder path; its complete Variant values and SQL concatenation order remain unresolved. See docs/audits/AUD-958-VARIANT-CONCAT-COMMANDTEXT-20270102.md.

AUD-959 (2027-01-02): A 49-entry native method-thunk table includes the nine Execute-builder methods and known frmSorteioRandomico methods that use Me+0x70 in ID_Rodada context. However the builder thunks adjust this by 0xffff, while the known form anchors use 0xff/0xcb. Thus ID_Rodada remains a strong candidate, not a confirmed field name, until the adjusted object/subobject layout is resolved. See docs/audits/AUD-959-FRMSORTEIORANDOMICO-FIELD70-IDENTITY-20270102.md.

AUD-960 (2027-01-02): The 53-entry native method-pointer table at 00415D00 contains all nine Execute-builder methods and two known frmSorteioRandomico methods. The known methods tie Me+0x70 to ID_Rodada; the builder methods are direct-JMP entries in the same table. The field is now confirmed as ID_Rodada for these builders. See docs/audits/AUD-960-FRMSORTEIORANDOMICO-VTABLE-FIELD70-20270102.md.

AUD-963 (2027-01-02) closes the earlier AUD-962 identity gap: descriptor 0041A6EC resolves to CLSID 00000535-0000-0010-8000-00AA006D2EA4 / ADODB.Recordset, with active IID 0000050E-0000-0010-8000-00AA006D2EA4 (Recordset15). The constructed instance at frame slot -0xE4 is the receiver for Recordset15.Open at 004D0108. The 12 native calls in Proc_15_37 are receiver-aware classified: 8 Recordset15, 1 Fields15, 1 Field20, and 2 _ErrObject. See docs/audits/AUD-963-PROC-15-37-RECORDSET-DEFUSE-DSX-RECONCILIATION-20270102.md.

## AUD-981 — candidatos SQL da branch `decompiler` (2027-01-02)

Os scripts versionados `dbo.sp_BolaSorteada`, `dbo.sp_Provaveis` e `dbo.sp_Chat` foram cruzados com os targets/assinaturas DSX. As entradas são compatíveis em 3/3, 2/2 e 1/1, respectivamente; `sp_ProvaveisCartelas_OLD` aponta explicitamente para `dbo.sp_Provaveis`. Os arquivos foram adicionados por upload na branch histórica `decompiler`; a proveniência do export/servidor não foi demonstrada. Correspondência de assinatura não prova execução nem corpo implantado. Ver AUD-981.

## AUD-982 — GanhadoresRodada: vizinhança server-side, não chamada DSX (2027-01-02)

O comando DSX `qryInserirGanhadorRodada` (`0x4E4`) continua sem callsite/binder manual comprovado. Um caminho manual diferente chama `sp_SORTEIO` no binder `0049EF10` a partir de `Proc_15_38_4D0750` (`004D13CF`). O snapshot SQL local candidato `schema_Procedures_dbBingo.sql` contém `sp_SORTEIO` chamando `sp_SORTEIO_Ganhadores`; esta última possui três INSERTs em `GanhadoresRodada`, cada um com cinco colunas incluindo `Vl_Premio` e valores selecionados de `Cartelas`. É uma explicação server-side plausível para o fluxo de ganhadores, não equivalência com o DSX de quatro placeholders. O arquivo local não é rastreado e sua cadeia de custódia/versão implantada não está provada. Nenhum SQL foi executado. Ver AUD-982.

## AUD-983 — operandos nativos de concatenação CommandText (2027-01-02)

O novo audit decodifica dez literais BSTR e valida os `__vbaStrCat` de todos os dez Execute builders: oito anexos de `Where Id_Rodada = ` seguido do `__vbaStrI4(Me+0x70)` e dois templates completos em Proc_15_35. Os templates recuperados são `INSERT INTO Rodada_Jogadas ... SELECT ...` com o ID_Rodada repetido e `UPDATE Rodada_Config ... WHERE Rodadas.ID_Rodada = <ID_Rodada>`. Os oito UPDATEs anteriores ainda têm prefixos/valores financeiros dinâmicos não integralmente reconstruídos. O script, teste, JSON/CSV e gate do workflow estão em AUD-983.

## AUD-984 — dois templates UPDATE Rodadas (2027-01-02)

Os oito builders Proc_15_27..Proc_15_34 foram separados por prova nativa em quatro UPDATEs de sete campos (Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_IR, Vl_Meta, Vl_Clube, Vl_ReceitaBruta) e quatro UPDATEs de três campos (Vl_Linha, Vl_Bingo, Vl_Acumulado). Os 40 valores passam por __vbaStrCy e rtcReplace com literais de vírgula/ponto; os pares Currency EBP-relativos são registrados, mas suas origens de negócio permanecem abertas. Todos terminam com ID_Rodada via Me+0x70. Ver AUD-984.

AUD-984 addendum: a leitura dos blocos de procedimento recupera os oito rótulos lexicais CalcValoresPadraoOLD/ComIR/SemIR e CalcValoresPremioGarantido/ComIR/SemIR, todos em frmSorteioRandomico. AUD-656 já correlacionava Proc_15_29 e Proc_15_33 com ramos distintos de Proc_15_24. Esses nomes são contexto lexical, não prova isolada de fórmula ou regra de negócio.

AUD-984 callsite addendum: the source census finds four direct named callsites total: two to Proc_15_29 and two to Proc_15_33, all inside Proc_15_24_4C1220. No direct named caller was found for Proc_15_27, 15_28, 15_30, 15_31, 15_32 or 15_34. This does not prove dead code; indirect/COM/external dispatch remains outside the direct-name search.

## AUD-985 - formulas Currency dos helpers ativos (2027-01-02)

AUD-985 liga os coeficientes IEEE-754 e os slots Currency aos dois helpers diretamente chamados pelo dispatcher. Proc_15_29 usa Vl_ArrecRodada; Proc_15_33 usa a subconsulta Qt_Cartelas*Vl_Cartela, aplica max(current, candidate) a Vl_Bingo/Vl_Linha e soma o incremento ao Vl_Acumulado. Os coeficientes e arredondamento runtime estao documentados sem executar SQL.

## AUD-986 - tabela de ponteiros dos builders Rodadas (2027-01-02)

Os oito builders Proc_15_27..Proc_15_34 estao registrados em slots consecutivos 31..38 da tabela de ponteiros de metodo (vtable-like) 00415D00 associada a frmSorteioRandomico. Os ponteiros da tabela apontam para os JMP stubs em 00417BEF..00417C4A e para os corpos 004C1B80..004CBB30. Os prefixos SUB [ESP+4],0xFFFF anteriores nao pertencem ao entrypoint apontado. Registro virtual nao prova invocacao runtime.

## AUD-987 - SQL BSTR dos helpers ativos (2027-01-02)

AUD-987 reconcilia templates, formulas Currency, ID_Rodada em Me+0x70, __vbaStrI4, __vbaStrCy/rtcReplace, stores finais e Connection15.Execute para Proc_15_29 e Proc_15_33. O resultado e uma expressao simbolica de concatenacao, sem valores de runtime e sem executar SQL.

## AUD-988 - matriz completa dos builders Rodadas (2027-01-02)

AUD-988 mapeia 56 FMUL, 40 conversoes Currency->BSTR, oito CyAdd e oito conjuntos de slots para os oito builders. Os quatro caminhos garantidos aplicam pisos a Vl_Bingo e Vl_Linha; os quatro padrao leem Vl_ArrecRodada/Vl_Acumulado. Todos estao registrados na tabela de ponteiros, mas apenas Proc_15_29 e Proc_15_33 tem chamadas diretas nomeadas identificadas.

## AUD-989 - TipoRodada e dispatch financeiro (2027-01-02)

AUD-989 confirma TipoRodada em Me+0x78, o mapeamento numerico 0..4 e a selecao em Proc_15_24: 2 -> Proc_15_29; 3/4 -> Proc_15_33. A listagem BAS diverge dos immediates nativos e nao deve determinar esses limites. Me+0x7C continua StatusRodada, membro distinto.

## AUD-990 - varredura de referencias de dispatch (2027-01-02)

AUD-990 encontrou somente quatro calls indiretas nos offsets previstos para os oito builders: dois para Proc_15_29 e dois para Proc_15_33. Os seis outros slots previstos nao apresentaram referencias call/jmp na secao .text nem callers nomeados BAS. A previsao de offsets e ancorada em dois pontos; ausencia de referencia nao prova impossibilidade de invocacao.

## AUD-991 - expressao SQL simbolica completa (2027-01-02)

AUD-991 fecha oito strings simbolicas UPDATE Rodadas, quatro com sete campos e quatro com tres. Integra AUD-984/AUD-988/AUD-983 e faz cross-check exato dos dois caminhos selecionados (AUD-987). Valores runtime e efeitos no banco permanecem desconhecidos; nenhum SQL foi executado.

## AUD-992 - ausencia de call rel32 aos builders (2027-01-02)

AUD-992 nao encontrou E8 rel32 para prefixos, dispatch entries ou corpos dos oito builders. Isso reforca que os dois caminhos conhecidos sao dispatch indireto; nao prova inalcancabilidade dos outros seis, pois outros mecanismos de chamada nao estao excluidos.


## Correcao AUD-990 (2027-01-02)

A relacao aritmetica entre indices da tabela AUD-986 e offsets 0x784/0x794 de Proc_15_24 nao e um crosswalk valido. Somente os dois offsets observados estao ancorados; os outros seis slots sao desconhecidos. Nao classificar os seis builders como sem referencias ou inalcancaveis. Ver a versao corrigida de AUD-990 e a qualificacao em AUD-992.

## AUD-994 - contexto modVBGuard dos oito builders (2027-01-02)

AUD-994 correlaciona os oito literais CalcValores... com uma chamada nativa por procedimento ao helper modVBGuard, em blocos de excecao precedidos pelo salto do fluxo normal. Sao metadados de contexto de erro, nao prova de invocacao dinamica por nome. Os slots dos seis metodos permanecem desconhecidos.

## AUD-995 - contrato DDL de dbo.Rodadas (2027-01-02)

AUD-995 reconcilia os oito SQLs simbolicos com o DDL dbBingo: 40 atribuicoes money, ID_Rodada int IDENTITY/PK, TipoRodada tinyint default 0 e TP_FLAG base smallint. Fonte original SHA-256 coincide com o manifesto dbBingo. O snapshot nao e prova do schema live e nao houve conexao/execucao SQL.

## AUD-996 - proveniencia das consultas Recordset (2027-01-02)

AUD-996 fecha os BSTRs e os callsites Source/Open dos oito builders. Vl_ArrecRodada e alias calculado de Qt_Cartelas*Vl_Cartela em Rodadas; os acumulados e pisos vem de Rodada_Config. A coluna fisica Rodadas.Vl_Acumulado nao e a origem de A/AL. O schema nao garante linha unica nem valores nao-NULL na configuracao.

## AUD-997 - escritor de Rodada_Config.Vl_Acumulado (2027-01-02)

AUD-997 confirma o UPDATE Rodadas.Vl_Acumulado -> Rodada_Config.Vl_Acumulado em Proc_15_35, condicionado a TipoRodada 2 ou 3, com ID_Rodada em Me+0x70. TipoRodada 4 nao percorre este writer. A tabela de configuracao nao tem PK/UNIQUE e o UPDATE nao restringe a linha alvo de configuracao.

## AUD-998 - escritores/consumidores da configuração (2027-01-02)

AUD-998 integra a tela de configuração, sete procedures SQL e AUD-996/AUD-997. A tabela Rodada_Config é tratada como singleton pela aplicação, mas não tem PK/UNIQUE e os escritores não filtram linha; os consumidores leem sem TOP/WHERE. O mecanismo de seed inicial não foi localizado. A procedure sp_AtuConfigRodadaEmVenda lê Vl_Acumulado, mas não o grava na rodada existente.

### AUD-1000 - Rodada_Config native UPDATE and post-Execute form refresh (2027-01-02)

AUD-1000 liga a montagem SQL de `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` ao efeito ADO: o BSTR final e gravado no global `004DC094` por `__vbaStrMove` em `0047CB21` e empilhado em `0047CBF8`; a conexao global `004DC0A8` executa `Connection15.Execute` no slot `+0x40`, callsite `0047CC08`. O comando atualiza 13 campos de `Rodada_Config` sem WHERE. O call posterior `0047CF81` no global `004DC0FC` e `AtuInfoRodada` (+0x714) do formulario `frmSorteioRandomico`, para refresh de interface. AUD-1000 corrige o wrapper errado registrado na versao inicial da AUD-998; o JSON/gerador/testes e o workflow agora distinguem explicitamente `connection_execute` e `post_execute_form_refresh`. Nenhum SQL foi executado.
