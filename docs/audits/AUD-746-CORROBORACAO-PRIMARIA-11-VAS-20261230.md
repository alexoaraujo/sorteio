# AUD-746 — Corroboração primária dos 11 VAs sem menção no BAS — 2026-12-30

## Resultado

Os 11 endereços anteriormente classificados como `VA_SOURCE_TEXT_MISSING` foram localizados nos mapas PE textuais. Para os quatro eventos de `frmProgramacao` e para `tmrIniSorteio_Timer`, também foi localizada a assinatura correspondente em export de listagem/decompilação. Para os cinco procedimentos antigos, foi localizado o bloco nativo e a listagem histórica mostra apenas um wrapper de tratamento de erro/saída, sem corpo funcional recuperado. Para `004D89D0`, foi localizado o módulo de origem `modVBGuard.bas` e a rotina completa de listagem.

Isto fecha a lacuna de rastreabilidade primária dos 11 endereços, mas não converte automaticamente os cinco wrappers em rotinas funcionais reconstruídas, nem prova equivalência dinâmica.

## Fontes e integridade

| Fonte | SHA/blob |
|---|---|
| `frmProgramacao.frm` export recuperado | `42e535ab11414f132102f91edf6b1a81dade9f61` |
| `frmSorteioRandomico.frm` histórico 2026-12-14 | `2a5d3f2183335b2e868dbc63e033f01f26912c0a` |
| `modVBGuard.bas` export recuperado | `1499290c8f23caf28a52dd247a9e64f4748b3ef7` |
| `PE_MAP_A_3.txt` | `9ba3bf684baa6ad6703d36af49556887785a3179` |
| `PE_MAP_B_3.txt` | `ec905886b8b8951aca4445e024cb22a4c7c2519c` |
| `PE_MAP_B_5.txt` | `6d7b4564bf2d0ff002317b9df77df5282c92d33d` |

Os mapas PE trazem a ressalva textual: `VA HEX source-line mnemonic; ? = first byte only. Inter-label spans, NOT independent decoding.` Portanto, os intervalos abaixo são intervalos documentados pelos rótulos e sequência textual do mapa; não são uma re-desmontagem independente dos bytes.

## Tabela de reconciliação

| VA inicial | Nome do mapa / assinatura recuperada | Fonte primária | Último endereço de retorno | Evidência adicional | Classificação atual |
|---|---|---|---|---|---|
| `00494DD0` | `cmdProcessar_UnknownEvent_9` | `frmProgramacao.frm`, linha 1220; PE A_3 | `00496847` | Literal único `cmdProcessar_Click` no bloco | Entrada e corpo listados; nome do evento candidato |
| `004975C0` | `Form_Load` | `frmProgramacao.frm`, linha 4217; PE A_3 | `00499864` | Literal único `Form_Load` no bloco | Entrada e corpo listados; assinatura inequívoca |
| `0049A3F0` | `grd_UnknownEvent_14` | `frmProgramacao.frm`, linha 7529; PE A_3 | `0049A82D` | Literal único `grd_HeadClick` no bloco | Entrada e corpo listados; nome do evento candidato |
| `004913F0` | `cmdAtualizar_UnknownEvent_9` | `frmProgramacao.frm`, linha 9261; PE A_3 | `00493D5D` | Literal único `cmdAtualizar_Click` no bloco | Entrada e corpo listados; nome do evento candidato |
| `004B8C80` | `tmrIniSorteio_Timer` | FRM histórico, linha 1700; PE B_3 | `004B9E09` | Assinatura direta; corpo listado até End Sub | Entrada e corpo listados |
| `004C1600` | `Proc_15_25_4C1600` | FRM histórico, linha 6310 aprox.; PE B_3 | `004C18B8` | String `CalcValoresTeste`; wrapper On Error/Exit Sub | Bloco nativo localizado; sem lógica de negócio recuperada |
| `004C18C0` | `Proc_15_26_4C18C0` | FRM histórico, linha 6370 aprox.; PE B_3 | `004C1B78` | String `CalcValoresEspecial`; wrapper On Error/Exit Sub | Bloco nativo localizado; sem lógica de negócio recuperada |
| `004D1A90` | `Proc_15_39_4D1A90` | FRM histórico, linha 10003 aprox.; PE B_5 | `004D1D48` | String `SortearBolaOLD`; wrapper On Error/Exit Sub | Bloco nativo localizado; sem lógica de negócio recuperada |
| `004D3F70` | `Proc_15_42_4D3F70` | FRM histórico, linha 10579 aprox.; PE B_5 | `004D4228` | String `MostraCartelaMaisAvancadaOLD`; wrapper On Error/Exit Sub | Bloco nativo localizado; sem lógica de negócio recuperada |
| `004D7AB0` | `Proc_15_47_4D7AB0` | FRM histórico, linha 11299 aprox.; PE B_5 | `004D7D68` | String `CodigoAntigo`; wrapper On Error/Exit Sub | Bloco nativo localizado; sem lógica de negócio recuperada |
| `004D89D0` | `Proc_16_0_4D89D0` | `modVBGuard.bas`, linha 3; PE B_5 | `004D9570` | Rotina de 757 linhas de listagem; callers em frmProgramacao e frmSorteioRandomico | Entrada e corpo de rotina comum listados |

*Os números de linha aproximados nas listagens históricas são identificadores de localização; o endereço VA e o rótulo PE são a chave de correlação.*

## Eventos de frmProgramacao: nome candidato não é dispatch confirmado

O export de `frmProgramacao.frm` contém uma assinatura de procedimento para cada um dos quatro VAs. Dentro de cada bloco há exatamente um literal de evento compatível:
- `cmdProcessar_Click`
- `Form_Load`
- `grd_HeadClick`
- `cmdAtualizar_Click`

Os nomes de assinatura ainda contêm `UnknownEvent` em três casos. Os literais únicos corroboram os nomes candidatos, mas não provam como o runtime associa o MethodLink, nem substituem o nome original do manifesto.

## Timer tmrIniSorteio_Timer

O FRM histórico contém o bloco completo `Private Sub tmrIniSorteio_Timer() '4B8C80`, encerrado por `End Sub`. A listagem mostra, entre outros elementos:
- desabilitação do próprio timer em `004B8D23`;
- atualização de `Me.Caption` em `004B9069`;
- reabilitação do timer em `004B93E0` e `004B9B21`;
- habilitação de `tmrSorteio` em `004B97F0`;
- chamadas indiretas em slots ainda não semanticamente resolvidos.

A rotina tem corpo significativo e não deve ser substituída por um helper simplificado sem reconciliar todos os slots, ramos e efeitos. Próxima tarefa: decompor o timer em blocos de fluxo e contratos de slot, preservando os slots desconhecidos como desconhecidos.

## Cinco procedimentos OLD: bloco compilado não equivale a corpo funcional

Os cinco blocos PE possuem prólogo, quadro de exceção e epílogo. A listagem histórica mostra o padrão:
- inicialização de estado de erro;
- `On Error Resume Next`;
- salto direto para o caminho de saída/cleanup;
- bloco de tratamento de erro com referência a `Proc_004D89D0`;
- `Exit Sub`.

As strings com os nomes antigos aparecem no caminho de diagnóstico, mas não demonstram que o procedimento contenha a antiga implementação. Não há instruções de domínio recuperadas entre a entrada e a saída normal. Assim, os cinco casos devem permanecer como `NATIVE_WRAPPER_ONLY` / `NO_FUNCTIONAL_BODY`. Não gerar pseudocódigo de cálculo, sorteio ou UI com base apenas no nome.

## Proc_16_0_4D89D0 / modVBGuard

O mapa PE B_5 identifica explicitamente `modVBGuard.bas Proc_16_0_4D89D0`. O arquivo `decompiler/02_CODIGO_RECUPERADO/modVBGuard.bas` contém a assinatura e listagem integral de 757 linhas até `004D9570`. Isso explica as numerosas chamadas vistas em frmProgramacao e frmSorteioRandomico: são referências a um helper compartilhado, não evidência de que o VA seja uma rotina de formulário. O BAS adaptador `basVBGuardRecuperado.bas` é apenas um recorte de contratos e não substitui essa listagem.

## Estado consolidado dos 11 casos

| Estado | Quantidade |
|---|---:|
| Entrada + bloco de procedimento listados, com corpo significativo disponível | 5 |
| Bloco nativo localizado, mas apenas wrapper/cleanup sem corpo funcional | 5 |
| Rotina comum VBGuard localizada em módulo dedicado, listagem integral | 1 |
| Sem evidência primária de VA | 0 |

A contagem de cinco corpos significativos inclui os quatro procedimentos de frmProgramacao e o timer. A qualidade semântica de cada corpo ainda precisa de revisão por blocos; a listagem não confirma runtime nem equivalência visual/ADO.

## Próximas tarefas

1. Decompor os quatro procedimentos de frmProgramacao em blocos de fluxo, cruzando cada chamada indireta com callgraph/MethodLinks e mantendo os três nomes UnknownEvent como candidatos.
2. Decompor `tmrIniSorteio_Timer` em sequência de estado, timers e slots; nenhum slot sem receptor identificado deve ser nomeado por inferência.
3. Registrar os cinco OLD como wrapper-only no inventário, sem implementar corpos artificiais.
4. Correlacionar `Proc_16_0_4D89D0` com seus callsites e módulo `modVBGuard`; manter sua semântica de erro/diagnóstico separada dos adapters de formulário.
5. Para qualquer equivalência, continuar exigindo evidência estática de operações/ordem/tipos; confirmação dinâmica permanece não realizada.

## Salvaguardas

Análise estática somente. Nenhum EXE, DLL, OCX, typelib, COM ou aplicação foi carregado/executado; nenhum SQL ou banco foi acessado. Nenhum arquivo original foi modificado. Os nomes de evento continuam como candidatos, e as rotinas OLD sem corpo funcional continuam pendentes de implementação (ou de prova de que eram intencionalmente vazias).
