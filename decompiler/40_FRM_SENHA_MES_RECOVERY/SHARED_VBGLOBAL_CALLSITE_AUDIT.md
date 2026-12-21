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
| `+0x18` | `VB6.VBGlobal::get_Screen()` | mapa de vtable público para a mesma CLSID/IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`; quatro callsites com saída objeto | confirmado por correlação de vtable externa |

`+0x18 = get_Screen` está identificado por uma fonte independente que documenta a vtable de `MSVBVM60.CVBApplication` para a mesma identidade `VB6.VBGlobal`. A fonte lista `+0x14 = get_App` e `+0x18 = get_Screen`. A identificação é corroborativa e externa; o artefato local ainda não contém a TypeLib VB6.OLB nem o IDL correspondente.

## Callsite matrix

| Procedimento | VA(s) de invocação | Slot | Classificação |
|---|---|---:|---|
| `frmSenhaMes.cmdOK_Click` | `0049044C` | `+0x10` | Unload; o callsite passa o Form |
| `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` | `0047D4C1` | `+0x10` | Unload slot; argumento é encaminhado por locais |
| `frmProgramacao.cmdFechar_UnknownEvent_9` | `00494B21` | `+0x10` | Unload slot; argumento é encaminhado por locais |
| `frmSorteioRandomico.Form_Load` | `004B50A4`, `004B519B`, `004B5292` | `+0x14` | App/get_App, três callsites |
| `frmSorteioRandomico.Form_Unload` | `004B7211`, `004B72F1` | `+0x10` | Unload slot, dois callsites |
| `frmSorteioRandomico.FinalizarVenda` | `004CD36B`, `004CD902` (checagens HRESULT: `004CD37F`, `004CD916`) | `+0x18` | `get_Screen`, dois callsites |
| `frmSorteioRandomico.IniciarJogo` | `004CDCCB`, `004CDF97` (checagens HRESULT: `004CDCDF`, `004CDFAB`) | `+0x18` | `get_Screen`, dois callsites |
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
- Os procedimentos `FinalizarVenda` e `IniciarJogo` usam `VBGlobal.get_Screen()` no slot `+0x18`; cada resultado é seguido por chamada de slot `+0x7C`.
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

Em todos os quatro blocos, a sequência prepara o endereço da variável de saída, carrega a referência da global, empilha o receptor e executa `CALL [vtable+0x18]`. Não há argumento explícito de entrada além do próprio receptor; o ponteiro de saída é passado antes dele. O HRESULT é verificado com o IID descriptor em `00419C7C` (`VB6.VBGlobal`).

A saída é então tratada como objeto COM retornado por `get_Screen`. A chamada subsequente usa o slot `+0x7C` desse objeto e verifica o HRESULT com o IID descriptor em `0041E08C` (endereço de dados; o GUID armazenado nesse endereço ainda não foi lido neste pacote). Os argumentos imediatos observados nessa segunda chamada são:

| Procedimento | CALL subsequente no objeto retornado | Argumento imediato |
|---|---:|---:|
| `FinalizarVenda` | `004CD3C6` | `0x0B` |
| `FinalizarVenda` | `004CD95D` | `0x00` |
| `IniciarJogo` | `004CDD26` | `0x0B` |
| `IniciarJogo` | `004CDFF2` | `0x00` |

**Classificação permitida:** VBGlobal+0x18 é get_Screen(), uma chamada sem argumento explícito de entrada que produz uma referência de objeto. Essa identificação é corroborada pela tabela de vtable pública de MSVBVM60.CVBApplication, que lista +0x18 = get_Screen para a mesma CLSID/IID FCFB3D22-A0FA-1068-A738-08002B3371B5. O objeto retornado é usado imediatamente por uma chamada de slot +0x7C, com IID descriptor no endereço 0041E08C.

Os operandos 0x0B e 0x00 na chamada seguinte coincidem com os valores VB6 vbHourglass (11) e vbDefault (0). Como Screen.MousePointer é a propriedade global de cursor que usa precisamente esses estados, a sequência é fortemente compatível com Screen.MousePointer = vbHourglass seguida de Screen.MousePointer = vbDefault. A documentação VB6 confirma o uso de Screen.MousePointer para alternar entre hourglass e default; a documentação técnica também descreve que a propriedade é um override de cursor para a aplicação. Ainda falta mapear nominalmente o slot +0x7C da interface Screen e ler o GUID no endereço 0041E08C; portanto, put_MousePointer é uma correlação de alta confiança, não uma identificação direta de TypeLib no executável.

Fontes externas de corroboracão:
- David Zimmer, VB App object: a vtable de CVBApplication lista +0x14 = get_App e +0x18 = get_Screen para CLSID/IID VBGlobal: https://sandsprite.com/blogs/index.php?pid=498&uid=7&year=all
- Microsoft, Upgrading Visual Basic 6.0 Applications to Visual Basic .NET and Visual Basic 2005, seção Upgrading the Screen Object: exemplos Screen.MousePointer = vbHourglass e Screen.MousePointer = vbDefault: https://people.cs.nycu.edu.tw/~iflin/VB.pdf#page=249
- Referência da classe Screen: MousePointer é override de cursor da aplicação; vbDefault restaura o comportamento normal: https://doc.twinbasic.vb6.pro/en/official/Reference/VB/Screen/
- DevX, Track MousePointer Changes: documenta vbHourglass = 11 e vbDefault = 0: https://www.devx.com/tip-bank/track-mousepointer-changes/

Não inferir finalidade adicional para FinalizarVenda/IniciarJogo além desse provável gerenciamento do cursor. O nome get_Screen está identificado; a chamada +0x7C permanece aguardando confirmação nominal no contrato de _Screen.


## Fechamento do contrato `_Screen+0x7C` — readback 21/12/2026

O readback Ghidra do workflow [50710451078](https://github.com/alexoaraujo/sorteio/actions/runs/50710451078), commit de análise `3524627065c4c8e1a80131d49efd8a78bbd9b2f9`, exportou 32 bytes a partir de `0041E08C`. Os primeiros 16 bytes são:

`41 4F AD 33 99 66 CF 11 B7 0C 00 AA 00 60 D3 93`

Interpretados como GUID COM little-endian, resultam em **IID `33AD4F41-6699-11CF-B70C-00AA0060D393`**.

A IDL pública extraída da TypeLib VB6 identifica esse IID como interface **`_Screen : IDispatch`**. O mesmo bloco declara a coclasse `Screen` com interface default `_Screen`, e descreve a interface como responsável por manipular formulários e controlar o ponteiro do mouse. Na ordem de métodos, após os sete slots base de IUnknown/IDispatch, a interface apresenta `Missing7` a `Missing19`, `Height` no slot 20, `Missing21`, `FontCount` no 22, `Missing23`, `Fonts` no 24, `Missing25`, `ActiveForm` no 26, `Missing27`, `ActiveControl` no 28, `Missing29`, `MousePointer` propget no 30 e `MousePointer` propput no **slot 31**. Como 31 × 4 = `0x7C`, o endereço de vtable usado nos quatro callsites corresponde exatamente a **`_Screen::put_MousePointer(short)`**.

Isso fecha a associação de interface e membro por duas evidências independentes:
1. O PE fornece o IID no descritor usado pela verificação HRESULT em `0041E08C`.
2. A IDL de VB6.Olb associa esse IID a `_Screen` e lista `MousePointer([in] short)` como o slot 31 / `+0x7C`.

Com os operandos imediatos locais já registrados, a interpretação agora é **confirmada pelo contrato**: os quatro callsites fazem `Screen.MousePointer = 11` e `Screen.MousePointer = 0`, correspondentes a `vbHourglass` e `vbDefault`. A IDL confirma o tipo de argumento como `short`; a enumeração dos valores 11 e 0 é corroborada pela documentação VB6 já citada acima.

Fonte IDL pública usada para o contrato `_Screen`: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a (TypeLib resource ID 3 de MSVBVM60.DLL; trecho `_Screen`, IID `33AD4F41-6699-11CF-B70C-00AA0060D393`, linhas 9554–9594 no readback web). É uma extração pública de TypeLib, não um arquivo de TypeLib extraído do executável Sorteio. A correspondência de IID é, contudo, diretamente comprovada pelos bytes do PE.

**Status atualizado:** `VBGlobal+0x18 = get_Screen()` e `_Screen+0x7C = put_MousePointer(short)` confirmados. A correlação de cursor de espera/restauração deixa de ser apenas hipótese de alta confiança.
