# Auditoria dos callsites da global VB6.VBGlobal

Data: 20/12/2026  
Branch: `recovery/frm-senha-mes-cross-audit`

## Escopo e método

Leitura estática das fontes exportadas em `decompiler/02_CODIGO_RECUPERADO`, com cruzamento dos endereços de procedimento do inventário Ghidra, das instruções que referenciam `004DCB20`, do descritor COMDEF `00419C8C` e da interface `VB6.VBGlobal`.

O padrão de inicialização observado em múltiplos procedimentos é:

1. testar `004DCB20` contra nulo;
2. quando nulo, passar `004DCB20` e o descritor `00419C8C` a `__vbaNew2`;
3. carregar a referência global;
4. invocar um membro da interface usando `00419C7C` como IID e verificar HRESULT por `__vbaHresultCheckObj`.

Isso comprova uso repetido da mesma identidade COM e não, por si só, finalidade funcional uniforme dos procedimentos.

## Mapa dos membros identificados

| Slot | Membro | Base da identificação | Estado |
|---|---|---|---|
| `+0x10` | `VB6.VBGlobal::Unload(IDispatch*)` | IDL/vtable VB6.OLB e callsites com IID `00419C7C` | confirmado |
| `+0x14` | `VB6.VBGlobal::App()` / `get_App` | IDL/vtable e callsites com IID `00419C7C` | confirmado |
| `+0x18` | não nomeado | callsites presentes, mas membro seguinte não foi validado | pendente |

Não extrapolar o nome de `+0x18` pela posição do slot. O membro precisa de confirmação por TypeLib/IDL/vtable compatível e/ou evidência independente.

## Callsite matrix

| Procedimento | VA(s) de invocação | Slot | Classificação |
|---|---|---:|---|
| `frmSenhaMes.cmdOK_Click` | `0049044C` | `+0x10` | Unload; o callsite passa o Form |
| `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` | `0047D4C1` | `+0x10` | Unload slot; argumento é encaminhado por locais |
| `frmProgramacao.cmdFechar_UnknownEvent_9` | `00494B21` | `+0x10` | Unload slot; argumento é encaminhado por locais |
| `frmSorteioRandomico.Form_Load` | `004B50A4`, `004B519B`, `004B5292` | `+0x14` | App/get_App, três callsites |
| `frmSorteioRandomico.Form_Unload` | `004B7211`, `004B72F1` | `+0x10` | Unload slot, dois callsites |
| `frmSorteioRandomico.FinalizarVenda` | `004CD36B`, `004CD902` (checagens HRESULT: `004CD37F`, `004CD916`) | `+0x18` | membro não identificado, dois callsites |
| `frmSorteioRandomico.IniciarJogo` | `004CDCCB`, `004CDF97` (checagens HRESULT: `004CDCDF`, `004CDFAB`) | `+0x18` | membro não identificado, dois callsites |
| `RotinasSQL.Proc_3_2` | `004841EE`, `004842E5`, `004843DC`, `004845DD`, `004846D4`, `004847CB` | `+0x14` | App/get_App, seis callsites |
| `modVBGuard.Proc_16_0_4D89D0` | `004D8B62` | `+0x14` | App/get_App |
| `modVBGuard.Proc_16_2_4D96F0` | `004D9790`, `004D9830` | `+0x14` | App/get_App, dois callsites |
| `frmVBGuard.cmdEmail_Click` | `004D9C78` | `+0x14` | App/get_App |
| `frmVBGuard.Proc_17_6_4DA2B0` | `004DA399` | `+0x14` | App/get_App |
| `frmVBGuard.cmdAcao_Click` | `004DA70B` | `+0x10` | Unload slot |
| `Rotinas.Proc_14_13_4ACC40` / `FUN_004ACC40` | — | — | referências à global; callsite de membro COM não classificado neste recorte |

A tabela é limitada aos callsites visíveis nas fontes e artefatos examinados. O último item não deve ser interpretado como ausência de chamadas COM no executável; apenas não foi classificado aqui.

### Evidência complementar de uso de App em Form_Load

No procedimento `frmSorteioRandomico.Form_Load`, os três callsites `+0x14` são seguidos pelo uso do objeto `VB6._App`: o mapa `COM_VTABLE_SLOT_MAP_FORM_FLOW.csv` resolve chamadas a `get_Major` em `004B50F0`, `get_Minor` em `004B51E7` e `get_Revision` em `004B52DE`, sob IID `33AD4F79-6699-11CF-B70C-00AA0060D393`. Isso corrobora que esses três callsites `VBGlobal.App()` obtêm o objeto Application para consulta de propriedades de versão. A conclusão é restrita a `Form_Load`; não transferir esse propósito aos demais callsites `+0x14` sem rastrear seus usos subsequentes.

## Conclusões permitidas

- `004DCB20` é a instância global da coclasse VB6 Global / interface `VB6.VBGlobal`, associada ao descritor `00419C8C`.
- O cluster contém operações de `Unload` e `App/get_App` em formulários e módulos distintos.
- Os procedimentos `FinalizarVenda` e `IniciarJogo` usam o slot `+0x18`; o nome/contrato desse membro permanece desconhecido.
- Referências à global, inicialização via `__vbaNew2` e chamadas de membros COM são classes distintas de evidência e devem permanecer separadas no grafo.
- O fato de um procedimento ter nome de evento ou rotina não demonstra a finalidade do membro COM invocado nem a finalidade geral do procedimento.

## Limites

- Não ler `_TabCod.ULTIMO`, valores de credenciais ou conteúdo sensível.
- Não executar o binário original nem alterar PE/DB.
- Não inferir lógica de autenticação, derivação ou conteúdo de globals.
- O relatório é estático; não prova comportamento em runtime, ordem global de inicialização, ownership ou efeitos externos.
- Os procedimentos marcados `parcial` ou `contrato_slot` mantêm seu status original.


## Evidência de instrução dos quatro callsites `VBGlobal+0x18`

Readback da exportação de `frmSorteioRandomico.frm` na branch desta auditoria. A distinção entre endereço de invocação e endereço da verificação HRESULT foi corrigida na matriz acima: os endereços `004CD37F`, `004CD916`, `004CDCDF` e `004CDFAB` são instruções `push 0x18` no bloco de tratamento do HRESULT, não os `CALL` do membro.

| Procedimento | CALL efetivo | Receptor | Saída | Verificação HRESULT |
|---|---:|---|---|---:|
| `FinalizarVenda` | `004CD36B` | global `004DCB20`, slot `+0x18` | `var_30` | `004CD37F` |
| `FinalizarVenda` | `004CD902` | global `004DCB20`, slot `+0x18` | `var_30` | `004CD916` |
| `IniciarJogo` | `004CDCCB` | global `004DCB20`, slot `+0x18` | `var_2C` | `004CDCDF` |
| `IniciarJogo` | `004CDF97` | global `004DCB20`, slot `+0x18` | `var_2C` | `004CDFAB` |

Em todos os quatro blocos, a sequência prepara o endereço da variável de saída, carrega a referência da global, empilha o receptor e executa `CALL [vtable+0x18]`. Não há argumento explícito de entrada além do próprio receptor; o ponteiro de saída é passado antes dele. O HRESULT é verificado com o IID `00419C7C` (`VB6.VBGlobal`).

A saída é então tratada como objeto COM. A chamada subsequente usa o slot `+0x7C` desse objeto e verifica o HRESULT com o IID `0041E08C`. Os argumentos imediatos observados nessa segunda chamada são:

| Procedimento | CALL subsequente no objeto retornado | Argumento imediato |
|---|---:|---:|
| `FinalizarVenda` | `004CD3C6` | `0x0B` |
| `FinalizarVenda` | `004CD95D` | `0x00` |
| `IniciarJogo` | `004CDD26` | `0x0B` |
| `IniciarJogo` | `004CDFF2` | `0x00` |

**Classificação permitida:** `VBGlobal+0x18` é, nesses quatro callsites, uma chamada sem argumento explícito de entrada que produz uma referência de objeto; o objeto retornado é usado imediatamente por uma chamada de slot `+0x7C`, com IID de verificação `0041E08C`. O membro `+0x7C` e o membro `VBGlobal+0x18` permanecem sem nome/contrato nominal confirmado neste pacote. Os valores `0x0B` e `0x00` são registrados como operandos observados, sem atribuição de significado.

Essa evidência não autoriza nomear `+0x18` como propriedade ou método específico, nem inferir o propósito de `FinalizarVenda`/ `IniciarJogo`. A identificação requer TypeInfo/IDL compatível com IID `FCFB3D22-A0FA-1068-A738-08002B3371B5` e com o IID `0041E08C`, ou outra evidência independente.
