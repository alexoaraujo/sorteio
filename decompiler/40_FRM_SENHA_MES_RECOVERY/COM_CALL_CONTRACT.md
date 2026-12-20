# Contrato COM confirmado — frmSenhaMes

## Estado vigente

Esta síntese substitui as hipóteses históricas e as ressalvas já superadas nas versões anteriores deste documento.

- A global `004DCB20` é compartilhada por `frmSenhaMes`, `frmVBGuard`, `modVBGuard` e outros módulos do executável.
- O descritor COMDEF em `00419C8C` referencia, por readback direto do PE, o CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` e o IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`.
- A identidade é a coclasse VB6 Global com a interface `VB6.VBGlobal`.
- O slot `+0x10` usado por `frmSenhaMes.cmdOK_Click` é `VB6.VBGlobal::Unload([in] IDispatch* object)`; o argumento observado é `Me`.
- O slot `+0x14` usado em VBGuard é `VB6.VBGlobal::App()` / `get_App`.
- `Unload(Me)` é operação de ciclo de vida do formulário; não é validação de senha.

## Evidência no executável

Fonte de callsite: `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm`, entrada VA `004902C0`.

1. O procedimento obtém o objeto associado ao controle de senha por chamada indireta no objeto Form (slot `+0300h`).
2. Lê a propriedade do controle por chamada virtual no objeto do controle (slot `+00A0h`).
3. Transfere a BSTR retornada para a global `004DC180` via `__vbaStrMove`.
4. Verifica a global `004DCB20`; se nula, inicializa-a por `__vbaNew2`, passando o descritor em `00419C8C`.
5. Usa o objeto global como receptor da chamada virtual em `+0010h), preparando o Form como argumento.
6. Segue para a saída comum/limpeza.

O readback Ghidra [50675145364](https://github.com/alexoaraujo/sorteio/actions/runs/50675145364), artefato `17385154878`, exportou os bytes de `00419C60–00419CAF`. No descritor `00419C8C`, os DWORDs little-endian em `00419C8C`, `00419C90` e `00419C94` são `2`, `00419C6C` e `00419C7C`. Os endereços apontados contêm, respectivamente, o CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` e o IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`.

## Contrato da interface

A IDL publicada da TypeLib VB6.OLB declara `VBGlobal : IUnknown`, IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`, com `Load(IDispatch*)`, `Unload(IDispatch*)` e `App(App**)`. Considerando os três slots de IUnknown, os offsets x86 são `+0x0C`, `+0x10` e `+0x14`. Uma fonte independente de layout de vtable corrobora a mesma ordem.

- IDL: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a
- Layout de vtable: https://sandsprite.com/blogs/index.php?pid=498&uid=7&year=all

O callsite do Sorteio, o IID usado na verificação de HRESULT e o descritor COMDEF local concordam com esse contrato. O vínculo CLSID/IID não depende apenas da coincidência de offsets ou das fontes externas: foi confirmado pelos bytes do próprio PE.

## Reuso da global COM

O mesmo endereço `004DCB20` e o descritor `00419C8C` aparecem também em:

- `frmVBGuard.cmdEmail_Click` (entrada `004D9B60`);
- `frmVBGuard.cmdAcao_Click` (entrada `004DA630`);
- `modVBGuard.Proc_16_0_4D89D0` (entrada `004D89D0`);
- `modVBGuard.Proc_16_2_4D96F0` (entrada `004D96F0`).

Nos callsites de VBGuard documentados, o slot `+0x14` corresponde a `App()/get_App`. A auditoria ampliada encontrou 115 referências de entrada à global em 14 funções. Referências de dados não equivalem a chamadas nem a 115 consumidores semanticamente distintos; o inventário completo por VA está em `CROSS_AUDIT_CHECKPOINT.md` e `REA_GHIDRA_READBACK_2026-12-20.md`.

## Fluxo de dados separado: global 004DC180

A análise estática confirmou que `frmSenhaMes.cmdOK_Click` transfere a BSTR obtida do controle para `004DC180`. `basSenhaMes.Proc_8_2` (entrada `0048D730`) referencia a global em `0048D7E2` e lê o conteúdo em `0048D9B3`. Isso confirma o consumidor estático, mas não atribui significado ao conteúdo nem à operação subsequente.

A chamada COM `VBGlobal.Unload(Me)` e o fluxo de dados por `004DC180` são fatos distintos. Não há evidência de que `Unload` valide credenciais.

## Estado da reconstrução e limites

O inventário `COBERTURA_ARQUIVOS.csv` registra os sete procedimentos de `basSenhaMes.bas` e os três procedimentos de `frmSenhaMes.frm` sem tradução (0%). Os arquivos exportados são listagens de assembly, não fontes VB6 recuperadas. O scaffold independente permanece mock-only.

Não reconstruir, derivar, testar ou validar lógica de credenciais; não consultar `_TabCod.ULTIMO`; não inferir conteúdo de `004DC180` nem de outras globals. A auditoria é estática: não houve execução do binário original. CI estática não equivale a compilação VB6 nem certifica equivalência funcional.
