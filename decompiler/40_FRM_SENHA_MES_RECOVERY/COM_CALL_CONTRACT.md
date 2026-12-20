# Contrato COM confirmado — frmSenhaMes

## Escopo

Este documento registra somente fronteiras estruturais observáveis na listagem estática. Não implementa nem descreve lógica de autenticação, geração, derivação ou validação de credenciais.

## Sequência estática em `cmdOK_Click`

Fonte: `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm`, entrada VA `004902C0`.

1. Obtém o objeto associado ao controle de senha por chamada indireta no objeto Form (slot `+0300h`).
2. Lê a propriedade do controle por chamada virtual no objeto do controle (slot `+00A0h`).
3. Transfere a BSTR retornada para a global `004DC180` via `__vbaStrMove`.
4. Verifica a global `004DCB20`; se nula, inicializa-a por `__vbaNew2`, passando o descritor em `00419C8C`.
5. Usa o objeto global como receptor de uma chamada virtual no deslocamento de vtable `+0010h`; prepara o objeto Form como argumento.
6. Segue para a saída comum/limpeza.

## Xref cruzado novo: objeto global compartilhado

A análise dos módulos de tratamento de erro encontrou a mesma combinação de global e descritor:

- `frmVBGuard.frm`, rotina `cmdEmail_Click` (entrada `004D9B60`): testa `004DCB20`, inicializa com `__vbaNew2(00419C8C)` e chama o objeto por deslocamento de vtable `+0014h`.
- `frmVBGuard.frm`, rotina `cmdAcao_Click` (entrada `004DA630`): volta a testar/inicializar a mesma global e usa o mesmo objeto.
- `modVBGuard.bas`, rotina `Proc_16_0_4D89D0`: usa `004DCB20` / `00419C8C`, chama o deslocamento `+0014h` e depois consulta propriedades do objeto retornado.
- `modVBGuard.bas`, rotina `Proc_16_2_4D96F0`: repete o padrão e chama novamente o deslocamento `+0014h`.

**Conclusão revisada:** `004DCB20` não é exclusivo de `frmSenhaMes`; é uma instância compartilhada. O IID `00419C7C` identifica a interface `VB6.VBGlobal`; `00419C8C` é o descritor `COMDEF` usado na inicialização, não um IID. A chamada `+0014h` de VBGuard é `VB6.VBGlobal.get_App`. A chamada `+0010h` de `cmdOK_Click`, que recebe `Me`, é fortemente compatível com `VB6.VBGlobal.Unload(Object)`, ainda sem confirmação direta da assinatura da TypeLib. Não há evidência de que essa chamada valide credenciais.

## O que está confirmado e o que não está

| Item | Estado | Evidência |
|---|---|---|
| Leitura de `txtSenha` | Confirmado | getter virtual do controle |
| Transferência para `004DC180` | Confirmado | `__vbaStrMove` no destino global |
| Global `004DCB20` | Confirmado | teste de nulo e inicialização em vários módulos |
| Descritor `00419C8C` | Confirmado como argumento de inicialização | mesmo endereço usado por Form e VBGuard |
| Reuso em VBGuard | Confirmado | `frmVBGuard.frm` e `modVBGuard.bas` |
| Chamadas vtable `+0010h` e `+0014h` | Confirmado | offsets distintos nos callsites |
| Interface COM / IID | `VB6.VBGlobal` / `FCFB3D22-A0FA-1068-A738-08002B3371B5` confirmado | `00419C7C` no HRESULT check de `+0014h` e `+0010h` |
| CLSID da instância | Não identificado | `00419C8C` é COMDEF, não CLSID nem IID |
| Nome e semântica dos métodos | Não identificados | slots sem contrato não dão nomes |
| Relação entre `004DC180` e o método chamado | Não demonstrada | xref de leitura/consumo não localizado |
| Resultado funcional | Não certificado | sem execução instrumentada autorizada |

## Estado da cobertura de reconstrução

O inventário `COBERTURA_ARQUIVOS.csv` registra `basSenhaMes.bas` com 7 procedimentos exportados, 7 caminhos sem tradução e 0% de cobertura traduzida; `frmSenhaMes.frm` registra 3 procedimentos, também sem tradução. Os arquivos exportados são listagens de assembly, não fontes VB6 recuperadas. O scaffold independente deste pacote é apenas mock e não altera esses indicadores de reconstrução.

## Próximas verificações estáticas seguras

- Resolver o descritor `00419C8C` em dados/RTTI/TypeInfo ou tabelas de classe, sem inferir identidade por coincidência de endereço.
- Inventariar leituras e escritas de `004DC180` em todos os módulos; não há xref de consumo confirmado até aqui.
- Obter typelib/registro COM correspondente, se já presente no conjunto autorizado de evidências; registrar CLSID/IID somente com correspondência verificável.
- Manter separadas as chamadas de vtable `+0010h` e `+0014h`.
- Se não houver TypeInfo/símbolos, conservar os nomes como `vtable+0x10 (unknown)` e `vtable+0x14 (unknown)`.

## Limites de segurança e reprodutibilidade

Não reconstruir a rotina de senha, não reproduzir constantes ou transformações de credenciais, não ler valores sensíveis do banco e não contornar controles de acesso. O scaffold permanece sem ADO, rede ou persistência. A validação estática não equivale a compilação VB6 nem a equivalência funcional.


## Inventário de TypeLibs e limite de atribuição

O inventário de decompiler/15_SORTEIO_EXE/04_TYPELIBS contém somente MSDERUN_TYPELIB_1_1033.tlb. O JSON de extração associado identifica a biblioteca MSDERUN, LIBID 3D5C6BF0-69A3-11D0-B393-00A0C9055D8E, versão 1.0. Não há correspondência demonstrada entre esse LIBID e o descritor 00419C8C usado na inicialização da global 004DCB20.

Os metadados DE_NEW2_INTERFACE_METADATA.json também não resolvem o objeto: referem-se ao objeto-info 0040EDDC e à instância global 004DC064, distintas de 004DCB20. Os mapas COM versionados não correlacionam os callsites 004902C0, 004D9B60, 004DA630, 004D89D0 e 004D96F0 a uma interface nomeada.

A interface VB6.VBGlobal e seu IID estão identificados; o CLSID concreto da instância não está resolvido. `+0014h` é `get_App`; `+0010h` é fortemente compatível com `Unload(Me)`, com confirmação direta da assinatura ainda pendente. A ausência da TypeLib completa de VBGlobal no diretório inspecionado não invalida a identificação da interface por IID/HRESULT.

## Revisão de identidade COM — VB6.VBGlobal

A revisão do inventário de COM e dos callsites originais refina a conclusão anterior:

- 00419C7C é o IID FCFB3D22-A0FA-1068-A738-08002B3371B5, identificado como VB6.VBGlobal.
- 00419C8C é o descritor COMDEF usado como argumento de __vbaNew2; não é IID.
- Em modVBGuard.Proc_16_0_4D89D0, a mesma instância global 004DCB20 é chamada no slot +0014h e o erro HRESULT é verificado contra 00419C7C. O inventário COM resolve VB6.VBGlobal +0x14 como get_App; a sequência posterior acessa membros de _App.
- Em frmSenhaMes.cmdOK_Click (004902C0), a mesma instância é chamada no slot +0010h, com o próprio Form (Me) preparado como argumento. O IID de verificação também é 00419C7C.

**Interpretação:** a interface receptora é VB6.VBGlobal, e não uma classe de autenticação desconhecida. O membro +0010h é fortemente compatível com Unload(Object): o slot fica entre Load (+000Ch) e get_App (+0014h), e o argumento observado é o Form. Como a TypeLib completa de VB6.VBGlobal não está versionada neste pacote, registrar Unload como identificação de alta confiança, ainda pendente de confirmação direta da assinatura.

Consequência para o fluxo: cmdOK_Click lê txtSenha.Text, move a BSTR para 004DC180 e em seguida chama o membro global compatível com Unload(Me). Isso **não demonstra validação de senha**. O consumidor estático da global foi localizado em basSenhaMes.Proc_8_2: a rotina recebe o endereço em 0048D7E2 e lê o conteúdo em 0048D9B3. A chamada +0014h em VBGuard é get_App e deve ser documentada separadamente da chamada +0010h do formulário.

A correção não altera o escopo de segurança: não reconstruir nem testar a lógica de senha, não consultar ULTIMO, e não inferir o conteúdo de 004DC180.

## Xref de dados de `004DC180` — consumidor estático localizado

A varredura dos mapas PE em `decompiler/vb decompiler/REFERENCIAS/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_2.txt` encontrou referências no mesmo fluxo:

- `frmSenhaMes.cmdOK_Click`, entrada `004902C0`, instrução `004903C2`: carrega o endereço global `004DC180` em `ECX` antes da chamada helper em `004903C7`. A análise de fluxo já registrada identifica essa etapa como transferência da BSTR obtida do controle.
- `basSenhaMes.Proc_8_2`, entrada `0048D730`, instrução `0048D7E2): carrega o endereço `004DC180` em `ECX) e chama helper em `0048D7E7`.
- Na mesma rotina, instrução `0048D9B3): lê o conteúdo apontado pela global (`mov EDX,[004DC180]`); em seguida prepara argumentos e chama o helper em `0048D9BE`.

**Conclusão limitada:** `Proc_8_2` é consumidor estático confirmado da global `004DC180`; não é mais correto dizer que nenhum consumidor foi localizado. O contrato desta auditoria termina na existência do fluxo UI → global → `Proc_8_2). Não se atribui semântica à chamada interna, não se reconstrói o processamento de credenciais e não se infere que a chamada COM `VBGlobal+0x10` realize validação. Não consultar `ULTIMO) nem reproduzir valores da BSTR.

O inventário de xrefs diretos REL32 não capturou essa relação porque a referência é um acesso absoluto a dado codificado no fluxo de instruções; por isso a confirmação veio da inspeção dos bytes/mapa PE, não de uma linha nos CSVs `XREF_REL32_A/B`.


## Revisão final do contrato VB6.VBGlobal — assinatura formal recuperada

A identificação do membro `vtable+0x10` deixou de ser hipótese. Duas fontes técnicas independentes convergem com o callsite do executável:

1. A listagem IDL publicada para a TypeLib VB6.OLB declara `interface VBGlobal : IUnknown`, IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`, com os métodos em ordem: `Load([in] IDispatch* object)`, `Unload([in] IDispatch* object)`, `App([out, retval] App**)`. Como IUnknown ocupa os três primeiros slots, os offsets x86 são respectivamente `+0x0C`, `+0x10` e `+0x14`. Fonte: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a (seção VB6.OLB / interface VBGlobal).
2. A análise publicada do objeto VB App mostra a vtable de `CVBApplication` com `+0x0C Load`, `+0x10 Unload`, `+0x14 get_App`, e os GUIDs FCFB3D23 (classe Global) e FCFB3D22 (interface VBGlobal). Fonte: https://sandsprite.com/blogs/index.php?pid=498&uid=7&year=all.

Isso coincide com o executável Sorteio: em `frmSenhaMes.cmdOK_Click` (VA `004902C0`), o receptor global é chamado em `vtable+0x10`, com o objeto Form preparado como argumento; a checagem de HRESULT usa o IID FCFB3D22. **Contrato atualizado: `VB6.VBGlobal::Unload([in] IDispatch* object)` — assinatura e slot confirmados por IDL externa e corroborados pelo layout de vtable.** A chamada observada é compatível com `Unload(Me)`; não é rotina de validação de senha.

O membro separado em `vtable+0x14` usado por VBGuard permanece `VB6.VBGlobal::App()` / `get_App`, com retorno `App**`. A chamada `+0x10` e a chamada `+0x14` não devem ser fundidas.

### Limite de atribuição do CLSID

A TypeLib identifica a coclasse `Global` com CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5`, cuja interface default é VBGlobal. A análise pública da vtable confirma a mesma dupla CLSID/IID. Entretanto, sem ler os ponteiros e GUIDs concretos referenciados pelo descritor `00419C8C` do executável Sorteio, não atribuir automaticamente esse CLSID à instância específica criada por `__vbaNew2`. O CLSID da coclasse VB6 Global está identificado; o vínculo binário exato do descritor do Sorteio ainda precisa de readback de dados.

Essa confirmação externa não modifica os fatos do fluxo de UI: `cmdOK_Click` obtém a BSTR do controle e transfere-a para `004DC180`, depois chama `VBGlobal.Unload(Me)`. O consumidor estático conhecido da global `004DC180` continua em `basSenhaMes.Proc_8_2`. Não se atribui semântica à BSTR nem ao procedimento consumidor.


## Confirmação local do CLSID/IID pelo descritor COMDEF

O readback estático Ghidra [50675145364](https://github.com/alexoaraujo/sorteio/actions/runs/50675145364), artefato ID `17385154878`, exportou 80 bytes em `00419C60–00419CAF`. Os DWORDs little-endian em `00419C8C`, `00419C90` e `00419C94` são, respectivamente, `2`, `00419C6C` e `00419C7C`. Os dados apontados são o CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` e o IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`. Portanto, o descritor COMDEF concreto do executável referencia a coclasse VB6 Global e a interface `VB6.VBGlobal`; a atribuição anteriormente pendente está confirmada por bytes do próprio PE.

Com a IDL/vtable já cruzada, `frmSenhaMes.cmdOK_Click` usa `VB6.VBGlobal::Unload([in] IDispatch* object)` no slot `+0x10`, passando `Me`. Em VBGuard, `+0x14` é `App()` / `get_App`. Isso é ciclo de vida/descarga do formulário, não validação de senha. A instância COM identificada não fornece evidência de equivalência funcional nem autoriza reconstruir rotinas de credenciais. O PE permaneceu íntegro (909.312 bytes; SHA-256 antes/depois `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`).


## Estado final do descritor e da chamada

O readback local do PE confirmou que o descritor COMDEF 00419C8C referencia CLSID FCFB3D23-A0FA-1068-A738-08002B3371B5 e IID FCFB3D22-A0FA-1068-A738-08002B3371B5. Portanto, a identidade concreta da coclasse VB6 Global / interface VB6.VBGlobal está confirmada. A assinatura do slot +0x10 é VB6.VBGlobal::Unload([in] IDispatch* object), com Me como argumento em frmSenhaMes.cmdOK_Click. O slot +0x14 observado em VBGuard é App()/get_App. As seções históricas que descrevem essa atribuição como pendente foram superadas por este readback; não devem ser usadas como estado atual.
