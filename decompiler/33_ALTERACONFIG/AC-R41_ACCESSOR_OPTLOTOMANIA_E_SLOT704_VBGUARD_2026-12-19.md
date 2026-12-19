# AC-R41 — accessor optLotoMania, slot +0x704 de frmVBGuard e busca negativa integral

**Data:** 2026-12-19  
**Branch:** `decompiler`  
**Estado:** PARTIAL  
**Base:** AC-R40; PE `AlteraConfig.exe`, SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`  
**Preservação:** binários originais não alterados/executados; sem compilação e sem acesso ao Registro.

## 1. frmConfigura +0x300 — accessor de optLotoMania

A chamada `0x0040726B` em `cmdOk_Click` e a chamada `0x00408C04` em `RecuperaRegistro` usam o objeto frmConfigura para obter um objeto pelo slot `+0x300`. No primeiro caminho, o objeto retornado é consultado pelo slot `+0xE0`; o resultado é armazenado como Variant booleano e usado como condição de `rtcImmediateIf`.

O fluxo literal em `0x004072DF–0x0040734D` é inequívoco:
- ramo verdadeiro: string `LOTOMANIA`;
- ramo falso: string `LOTO`;
- a condição vem do getter `+0xE0` do objeto retornado por `frmConfigura+0x300`.

O formulário declara:
- `optLoto` com `Value = 255` (marcado por padrão);
- `optLotoMania` sem atribuição de Value, portanto falso por padrão.

Como o produto inicial e o ramo falso são `LOTO`, o objeto consultado pelo getter booleano é o OptionButton oposto ao marcado por padrão: **`optLotoMania`**. A tabela PE já havia confirmado que `optLoto` e `optLotoMania` são entradas distintas de OptionButton, e REV32-Y/Z fechou os respectivos thunks Click.

**Resultado:** `frmConfigura+0x300 → optLotoMania` promovido a **CONFIRMADO por triangulação estática** (call-site, tipo do controle, valor padrão e ramo IIf). A mesma leitura de perfil em `RecuperaRegistro` é consistente com o vínculo.

## 2. frmVBGuard +0x704 — destino confirmado Proc_2_6_40CE80

O call-site `0x0040D299` ocorre em `frmVBGuard.cmdAcao_Click`. A sequência:
1. lê o índice do botão e escolhe um dos textos “O programa foi terminado”, “O erro foi ignorado” ou “Foi feita uma nova tentativa”;
2. copia o texto para a variável local `var_18`;
3. carrega a vtable da própria instância frmVBGuard;
4. empilha a string e o ponteiro do formulário e chama `[vtable+0x704]`.

A função `0x0040CE80` (`Proc_2_6_40CE80`) tem ABI compatível com os argumentos observados: recebe o formulário e uma string; usa o formulário para obter os controles nos slots `+0x314` e `+0x30C`, coleta os respectivos textos e escreve a mensagem no arquivo `Erros.txt`. O corpo é consistente com o propósito do call-site: registrar a ação/mensagem do erro.

A tabela `MARCO05_REV8_VTABLES.json` fornece a resolução direta por classe. Para frmVBGuard, o registro do slot decimal 1796 (`+0x704`) aponta para `body_rva=52864`, isto é, VA `0x0040CE80`. A mesma tabela associa frmConfigura `+0x704` a `0x00408BA0`. A metadata de classe registra 21 slots declarados em frmVBGuard e nomeia os índices 17/18 como `SetProgrammerData` e `ErrDetails`.

**Resultado:** `frmVBGuard+0x704 → Proc_2_6_40CE80` está **CONFIRMADO ESTATICAMENTE** pela tabela de métodos, pelo call-site `0x0040D299`, pela ABI/argumentos e pelo corpo que grava em `Erros.txt`. Não confundir esse slot com `frmConfigura+0x704 = RecuperaRegistro`.

## 3. Busca negativa de +0x710

A busca foi ampliada além dos 110 candidatos filtrados do AC-R40:
- 2.380 registros `linear_edge` da base SQLite;
- todos os operandos de memória que correspondem ao padrão de chamada indireta;
- a desassemblagem completa `objdump.asm` do segmento .text.

Não foi encontrada nenhuma chamada `call dword ptr [reg+0x710]`, nem candidato de aresta de memória com deslocamento `0x710`. Isso reduz a hipótese de um call-site direto codificado nesse formato no .text examinado, mas não exclui:
- carregamento do destino em registrador antes do CALL;
- invocação por dispatcher/runtime;
- acesso a uma tabela de membros por índice ou descritor.

**Resultado:** o slot `frmConfigura+0x710` continua sem chamador identificado; corpo `0x0040B130` e produtor do Variant global `0x0040E038` permanecem confirmados, consumidor ainda PENDING.

## 4. Evidências de origem

| Fonte | Identidade |
|---|---|
| `frmConfigura.frm` | blob `e65476180c7f320999b7c5a81c7363555dad4e5c` |
| `frmVBGuard.frm` | blob `956c78b07974fe5f0e9faf6148a45c2225641834` |
| `VB6_METADATA.json` | blob `f71b45955b68c32209b996fd480a0b328f66fdd7` |
| `modVBGuard.bas` | blob `862d056714fb7763a702cd33d4c6be1be7e79b4a` |
| `REV32-Y` | blob `606b2467e7449f0331cc642ad6e1f1f34a9e31d9` |
| `REV32-Z` | blob `749d3f900bdf89703ac23b1c34c6f387dd9a726b` |
| `MARCO05_REV8_VTABLES.json` | blob `120746ef4ca366516a8710ae873927d043bffc7c` |
| `REV32-Q` | blob `e677252b3dba775bd6b2a7eb75869cd6dad7f7d1` |

## 5. Próxima etapa — AC-R42

1. Ler diretamente a célula de método de frmVBGuard para `+0x704` e fechar ou rejeitar `Proc_2_6_40CE80`.
2. Rastrear o slot `frmConfigura+0x710` por dispatcher, tabela de membros e argumentos SAFEARRAY, sem depender de CALL com operando `+0x710`.
3. Localizar o consumidor indireto do Variant `0x0040E038` por data-flow e leitores de Variant, mantendo a distinção entre o objeto global e o endereço local do produtor.
4. Manter a equivalência semântica como não certificada até laboratório VB6 isolado e comparação funcional.
