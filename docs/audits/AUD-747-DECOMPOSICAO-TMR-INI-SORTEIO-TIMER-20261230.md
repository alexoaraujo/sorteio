# AUD-747 — Decomposição estática de tmrIniSorteio_Timer (004B8C80) — 2026-12-30

## Fontes

- Listagem histórica `decompiler/vb decompiler/HISTORICO/2026-12-14_BASE/frmSorteioRandomico.frm`, blob `2a5d3f2183335b2e868dbc63e033f01f26912c0a`.
- Mapa PE `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_B_3.txt`, blob `ec905886b8b8951aca4445e024cb22a4c7c2519c`.
- Metadados de formulário em `basMetadadosFormularioRecuperado.bas`, blob `7178529177ab098f57756755e7c1086d8c6d51d7`.
- Procedimento: `Private Sub tmrIniSorteio_Timer() '4B8C80`, linhas 1700–1993 da listagem histórica.
- Intervalo PE textual: entrada `004B8C80`, retorno `004B9E09`; 1.116 linhas de instruções/labels no bloco do mapa.

O mapa PE é uma transcrição textual com ressalva de que spans entre labels não foram independentemente decodificados. O intervalo não substitui validação independente dos bytes.

## Estado e campos correlacionados

A rotina consulta:
- `Me+36h`: `Fl_RodadaEmAndamento`, campo Boolean no catálogo de metadados.
- `Me+3Ah`: `Fl_PrimeiraRodada`, campo Boolean no catálogo de metadados.

O primeiro guard em `004B8D7D` desvia para saída se `Me+36h = 0`. O teste de `Me+3Ah` em `004B8FBE` seleciona um dos ramos temporais. A correlação dos offsets com nomes é apoiada pelo catálogo estático, não por observação dinâmica.

## Sequência de blocos observada

| Bloco | VAs principais | Evidência literal | Interpretação limitada |
|---|---|---|---|
| Inicialização | `004B8CA9–004B8D64` | Estado local, `On Error Resume Next`, desabilita `tmrIniSorteio` | Preparação e desligamento inicial do timer |
| Guard de estado | `004B8D6D–004B8D84` | Testa `Me+36h` | Só prossegue quando `Fl_RodadaEmAndamento` está ativo |
| Cálculo temporal | `004B8D84–004B8F89` | `DateDiff`, divisão por 60, resto, chamadas `Proc_004ADD10` | Deriva componentes de tempo; tipos/locale dependem do runtime |
| Ramo de primeira rodada | `004B8FA8–004B9069` | Testa retorno temporal e `Me+3Ah`; `DateAdd`; atualiza `Me.Caption` | Atualiza data/hora exibida; não atribuir significado a cada Variant sem validação |
| Preparação e atualização | `004B90AA–004B91FC` | Acesso `Forms`, `Me.SaveProp`, compara retorno | Há operação tardia de objeto/propiedade; contrato COM não resolvido |
| Aviso de sorteio não realizado | `004B9202–004B9378` | `AtuInfoRodada`, strings “O sorteio previsto para” e “não foi realizado.”, chamada `Unknown_VTable_Call[ecx+54h]` | Constrói/encaminha aviso; slot +54h permanece sem receptor/método confirmado |
| Retomada do timer e atualização de estado | `004B93A8–004B95C1` | `tmrIniSorteio.Enabled = True`; prepara SQL `UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada =`; `Unknown_VTable_Call[ecx+40h]`; chamadas a procedimentos locais | O texto SQL é evidência de preparação. O slot +40h não está identificado; não afirmar execução/persistência confirmada |
| Ramo alternativo | `004B95C6–004B9941` | Desabilita timer; `AutoSize`; chama procedimentos 4CD2C0, 4D64C0, 4CDC20; habilita `tmrSorteio`; string “Rodada Nº”; slot +54h | Caminho alternativo de interface/rodada; chamadas e efeitos precisam ser correlacionados individualmente |
| Ramo de previsão não realizada | `004B9946–004B9B6B` | “Rodada Nº”, “não foi realizado.”, “p/o início do sorteio”; slot +54h; `Proc_004AB930`; reabilita `tmrIniSorteio` | Caminho de aviso e retorno ao timer; método do slot não resolvido |
| Tratamento de erro e saída | `004B9B6B–004B9E09` | Strings de contexto; chama `Proc_004D89D0`; cleanup e epílogo | Usa o helper compartilhado de `modVBGuard.bas`; não confundir com lógica principal |

## Referências e chamadas não resolvidas

| VA | Referência | Situação |
|---|---|---|
| `004B9337` | `Unknown_VTable_Call[ecx+54h]` | IID, receptor, DISPID e semântica não confirmados |
| `004B94CE` | `Unknown_VTable_Call[ecx+40h]` | IID, receptor, DISPID e semântica não confirmados |
| `004B98DB` | `Unknown_VTable_Call[eax+54h]` | Mesmo slot +54h, receptor ainda não confirmado |
| `004B9A5E` | `Unknown_VTable_Call[edx+54h]` | Mesmo slot +54h, receptor ainda não confirmado |
| `004B9B9B` | `Proc_004D89D0` | Helper comum de diagnóstico/erro; módulo `modVBGuard.bas` |
| `004B956D` | `Proc_15_46_4D6DA0` | Chamada local; correlacionar separadamente |
| `004B959A` | `Proc_15_19_4BA3C0` | Chamada local; correlacionar separadamente |
| `004B95BB` | `Proc_15_22_4BE0F0` | Chamada local; correlacionar separadamente |
| `004B9786` | `Proc_15_35_4CD2C0` | Chamada local; correlacionar separadamente |
| `004B979C` | `Proc_15_45_4D64C0` | Chamada local; correlacionar separadamente |
| `004B97B2` | `Proc_15_36_4CDC20` | Chamada local; correlacionar separadamente |



### Slots locais correlacionados ao callgraph

O arquivo `DE_CALL_GRAPH.csv` contém seis arestas `me_slot` originadas em `004B8C80`. Os callsites, destinos e deslocamentos são:

| Callsite | Destino | Slot | Bytes | Base | Confiança |
|---|---|---:|---|---|---|
| `004B956D` | `004D6DA0` | `+7C8h` | `FF91C8070000` | `anchored_base` | Endereço/slot correlacionados |
| `004B959A` | `004BA3C0` | `+75Ch` | `FF905C070000` | `anchored_base` | Endereço/slot correlacionados |
| `004B95BB` | `004BE0F0` | `+768h` | `FF9168070000` | `anchored_base` | Endereço/slot correlacionados |
| `004B9786` | `004CD2C0` | `+79Ch` | `FF909C070000` | `anchored_base` | Endereço/slot correlacionados |
| `004B979C` | `004D64C0` | `+7C4h` | `FF90C4070000` | `anchored_base` | Endereço/slot correlacionados |
| `004B97B2` | `004CDC20` | `+7A0h` | `FF90A0070000` | `anchored_base` | Endereço/slot correlacionados |

A correlação confirma a estrutura de chamada indireta e os destinos do grafo. Não resolve nome de interface, identidade do receptor ou semântica de negócio do slot.

Os quatro outros callsites destacados na listagem também foram verificados no mapa PE B_3:
- `004B9337`: bytes `FF5154`, chamada por `[ecx+54h]`.
- `004B94CE`: bytes `FF5140`, chamada por `[ecx+40h]`.
- `004B98DB`: bytes `FF5054`, chamada por `[eax+54h]`.
- `004B9A5E`: bytes `FF5254`, chamada por `[edx+54h]`.

Esses quatro sites não aparecem como arestas no CSV `DE_CALL_GRAPH.csv` inspecionado. Permanecem como chamadas indiretas verificadas no mapa, mas sem destino VA resolvido no callgraph. Não os completar por analogia com os seis slots `Me+...`.

## Contratos que podem ser afirmados

1. O timer desabilita a si próprio no início do procedimento.
2. O ramo principal é condicionado por `Me+36h`, identificado estaticamente como `Fl_RodadaEmAndamento`.
3. A rotina calcula diferenças de data/hora e deriva minutos/segundos por divisão e resto.
4. A rotina atualiza `Me.Caption` e controla `tmrIniSorteio` e `tmrSorteio` em ramos distintos.
5. Há texto SQL para atualizar `Rodadas.Fl_Interrompida`, seguido de chamada indireta em slot +40h. O efeito persistente não está confirmado.
6. Os avisos de UI são encaminhados por slot +54h, ainda sem receptor/contrato identificado.
7. O erro/cleanup é associado a `Proc_004D89D0`.

## Não afirmar ainda

- Que o slot +40h é `Connection.Execute` ou que o SQL foi executado.
- Que o slot +54h é `MsgBox`, `Label.Caption`, `StatusBar` ou outro método específico.
- Que `Me.SaveProp` representa persistência de banco.
- Que `Var_Ret_5` tem significado de negócio sem reconciliar a origem de `DateDiff` e os tipos Variant.
- Que os nomes `Proc_15_*` correspondem a procedimentos funcionais com base apenas nos nomes.
- Que o comportamento visual, de timers ou de persistência é equivalente em runtime.

## Próxima etapa

1. Correlacionar os callsites `004B9337`, `004B94CE`, `004B98DB` e `004B9A5E` com `DE_CALL_GRAPH.csv`, MethodLinks, interfaces e callsite bytes.
2. Reconciliar `004B949B` e `004B94CE` com a auditoria SQL existente; manter como caminho de escrita potencial, sem executar.
3. Decompor cada procedimento local chamado pelo timer (6 endereços listados) e registrar pré/pós-condições.
4. Reproduzir a lógica de tempo em helper offline somente após validar coerção Variant/Date, locale e ordem exata das operações.
5. Não ligar o evento real nem executar o aplicativo.

## Salvaguardas

Análise estática exclusivamente. Nenhum EXE/DLL/OCX/typelib/COM foi carregado; nenhum banco foi acessado; nenhum SQL foi executado. Os slots +40h e +54h permanecem não resolvidos.
