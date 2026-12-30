# AUD-468 — Desmontagem nativa e fluxo VARIANT de Fl_ValorPremioFixo

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `1e85e6d0fcc4ca65fe6ec6b7ad575906adaeb490`

## 1. Objetivo

Prosseguir a AUD-465/466/467 com desmontagem nativa do trecho `0047C600–0047C7E0`, verificando a proveniência do valor que é concatenado após o literal `Fl_ValorPremioFixo =` e evitando inferência de nomes de membros COM.

## 2. Integridade do executável e ferramenta

Executável consultado: `C:\Loto\Sorteio.exe`.

SHA-256 obtido nesta sessão:
`73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`

O hash coincide com o executável versionado e com a referência documentada na AUD-464. Nenhuma execução do binário ocorreu.

Desmontagem produzida com radare2 `6.2.6`, commit `06a7c9d35468676cc3fe6ea299885cf53aa8ad9b`, em modo de análise estática. O aviso da ferramenta informa que as relocations não foram aplicadas; as chamadas importadas foram resolvidas pelo nome da importação no disassembly apresentado. O projeto Ghidra preexistente foi consultado apenas como evidência de inventário: `ghidra_function_inventory.csv` contém a função `FUN_0047bcb0`, namespace `Global`, tamanho de corpo 5250 bytes. A tentativa de executar novo script headless não iniciou porque `java`/ `JAVA_HOME` não estão disponíveis no PATH desta sessão; nenhum resultado foi atribuído a essa tentativa.

## 3. Sequência nativa confirmada

Trecho relevante do disassembly:

| VA | Instrução/efeito observado |
|---|---|
| `0047C61A` | `push 0` |
| `0047C61C` | `push 0x2e` |
| `0047C61E–0047C626` | carrega o ponteiro do objeto recebido em `[EBP+8]` e o coloca na pilha |
| `0047C627` | chamada indireta por `[EDX+0x37C]` |
| `0047C62D–0047C631` | passa o retorno para `__vbaObjSet` e armazena o objeto local |
| `0047C632` | chamada `__vbaObjSet` |
| `0047C638–0047C63C` | passa o objeto retornado e o endereço do VARIANT local `[EBP-0x4C]` |
| `0047C63D` | chamada `__vbaLateIdCallLd` |
| `0047C643` | ajusta a pilha |
| `0047C646–0047C64C` | carrega o acumulador global em `[0x4DC094]` e o literal em `0x419524` |
| `0047C651` | chamada `__vbaStrCat` |
| `0047C657` | grava o resultado temporário em `[EBP-0xA4]` |

O endereço `0x419524` é o literal UTF-16LE `Fl_ValorPremioFixo =`, conforme corrigido na AUD-464.

## 4. Fluxo de valor após a chamada late-bound

A desmontagem subsequente mostra:

1. O local `[EBP-0x4C]` é o destino passado a `__vbaLateIdCallLd` em `0047C63D`.
2. Em `0047C69D–0047C6AC`, esse local é comparado por `__vbaVarCmpEq` com outro temporário VARIANT cuja primeira DWORD é inicializada com `0x8003`.
3. O resultado da comparação é passado a `rtcImmediateIf` em `0047C6D3`.
4. Os temporários resultantes passam por `__vbaVarCat` em `0047C702` e `0047C717`.
5. `__vbaStrVarMove` em `0047C71E` converte/move o resultado para string; `__vbaStrMove` em `0047C72B` grava o acumulador em `0x4DC094`.

Assim, a evidência nativa fecha um caminho de proveniência parcial: o valor associado ao fragmento é obtido por uma chamada late-bound cujo resultado é armazenado no VARIANT local `[EBP-0x4C]`, passa por comparação condicional e concatenação VARIANT, e participa da atualização do acumulador string global `0x4DC094`. O literal de campo é concatenado ao acumulador no início do bloco; o conteúdo dinâmico é incorporado pelo fluxo VARIANT subsequente.

## 5. O que ainda não está provado

- O nome semântico do membro invocado pela chamada indireta em `[EDX+0x37C]` não está identificado.
- O valor imediato `0x2E` é passado como argumento dessa chamada, mas não há correlação independente suficiente para chamá-lo de índice de controle, DISPID ou ordinal de coleção.
- O significado do temporário `0x8003` e a semântica exata do ramo de `rtcImmediateIf` não são atribuídos nesta auditoria.
- Não foi identificado o controle visual, campo de configuração, origem persistida ou regra de negócio correspondente ao valor.
- O objeto receptor é o ponteiro recebido em `[EBP+8]`; não se atribui nome de interface ou classe COM ao slot `+0x37C`.

## 6. Decisão de reconstrução

A origem imediata agora está mais bem delimitada: é o resultado de uma chamada late-bound sobre um objeto obtido por chamada indireta no receptor da rotina, e não um literal numérico diretamente empurrado para `__vbaStrCat`. Contudo, ainda não há prova suficiente para identificar a propriedade/controle nem para determinar a regra de normalização do valor.

Nenhuma alteração funcional foi feita em VB6, C# ou Python. Não adicionar controle, propriedade, valor default, conversão ou regra de persistência até resolver o membro e sua origem.

## 7. Evidências locais e hashes

Arquivos de evidência estática produzidos no computador de auditoria:

| Arquivo | SHA-256 |
|---|---|
| `AUD_465_native_valueflow.txt` | `830F316D36604A0221EB2E5B9E351B3AFA5EABF1D577FB05843119F5439E3C84` |
| `AUD_465_native_tail.txt` | `F0F9D08176A18B9D182A4926E33EE7EEE40F56F19690A2E3840A4E983B87D62C` |
| `AUD_465_native_context.txt` | `2CC1C400D6D225B1559704E24B2D3EED3AD4E6D7961898674E945171CBFD5340` |
| `ghidra-scripts\ExportFlValorNative.java` | `6B83DBEC5D77E091A12BC7AB4664BEA437519EF18AB48FB86A491CD655C3C31D` |

O script Java foi criado para tentar extrair disassembly/decompilação do projeto Ghidra existente, mas não foi executado devido à ausência de Java no PATH. Os arquivos de evidência radare2 foram gerados diretamente do executável cujo hash está registrado acima.

## 8. Limites operacionais e validação

- `Sorteio.exe` não foi executado.
- Nenhuma DLL de runtime, OCX ou ActiveX foi carregada.
- Não houve alteração do Registry, conexão a banco/Neon ou execução de SQL/DML.
- Nova execução Ghidra headless: não concluída, devido à ausência de Java/JAVA_HOME no ambiente atual.
- Builds e testes VB6/C#/Python: não executados.
- Arquivos de código VB6/C#/Python alterados: nenhum.
- Somente este relatório foi criado no repositório, na branch de auditoria. `main` permaneceu fora do escopo.

## 9. Readback

Readback concluído após a criação; o conteúdo retornado corresponde ao relatório enviado. Blob SHA inicial: `1c19dce0c2776516b67a89e599b0b505abd071d4`. Commit SHA inicial: `f60d7ab454bc1234f5aa727ff052c075e64181a1`. Contagem de linhas no readback inicial: 96.
