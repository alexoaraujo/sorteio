# REV29-F — corpo de __vbaEnd e cadeia de exceção no runtime 6.00.9782

Data: 2026-12-17  
Branch analisada: `decompiler`  
HEAD de referência após REV29-E: `7596ce305985c5852f35d3c88a93120203b2d030`  
Binário analisado: `decompiler/sorteio_original/MSVBVM60.DLL`  
SHA-256 do PE-fonte declarado e reconciliado nos checkpoints: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.

## 1. Artefatos existentes recuperados

Foram recuperados dois artefatos Actions anteriores, ambos gerados sobre o mesmo SHA-256 do runtime:

| Artefato | ID | ZIP SHA-256 | Conteúdo |
|---|---:|---|---|
| `recovery-MSVBVM60.DLL-decompilation` | 17091857670 | `e763f8199dd19a5e7267f26457200d322d84c236bd10784a2c3e7fc85a73b18e` | Ghidra: 4.793 funções, tabela de fluxos e checkpoint |
| `recovery-MSVBVM60.DLL-disassembly` | 17092240276 | `d80e151f9c24e1cddf1aee3aa457737c4ed52b87a593b76fdcc406b0e45a14b4` | Capstone, objdump, arestas, imports e inventário SQLite |

Os checkpoints internos confirmam o mesmo `source_sha256` do PE versionado. O artefato Ghidra informa `ghidra_analysis_status=timeout`; logo, a análise automática foi parcial, apesar de o inventário exportado conter 4.793 entradas de função. O artefato de disassembly informa 381.428 instruções, 376.370 fronteiras com bytes concordantes e 5.058 fronteiras diferentes ou ausentes. A disassembly linear não deve ser tratada como CFG integralmente validado.

## 2. Localização efetiva de __vbaEnd

A tabela `ghidra_functions.tsv` identifica:

- Símbolo: `__vbaEnd`
- RVA: `0x000CBDA8`
- VA com ImageBase `0x66000000`: `0x660CBDA8`
- Contagem de instruções registrada pelo indexador Ghidra: 10.

O início correspondente em `capstone.asm` é:

```asm
660CBDA8  push 0x9c68
660CBDAD  call 0x660cddb3
```

O grafo de fluxos registra a chamada em `0x660CBDA8/0x660CBDAD` como `CALL_TERMINATOR` para `0x660CDDB3`. Portanto, a evidência estática disponível indica que `__vbaEnd` delega imediatamente o encerramento a uma rotina comum de tratamento/encaminhamento de exceção, usando o marcador `0x9C68`. Não há chamada direta visível de `__vbaEnd` para `EbResetProject` ou `EbResetProjectNormal`.

## 3. Cadeia estática seguida a partir de __vbaEnd

### 3.1 Rotina comum em 0x660CDDB3

A rotina `FUN_660cddb3` recebe o argumento `0x9C68`, compara-o em `0x660CDD C7` (VA `0x660CDDC7`) e, no ramo correspondente:

- obtém contexto de execução por meio do slot TLS em `0x6610EE7C`;
- consulta o projeto/contexto corrente por `FUN_6600A11F`;
- testa o byte `[eax+0x28]` com máscara `4`;
- se a condição exigir, marca o byte `[edi+0x76]` com o bit `2`;
- chama `FUN_660CE3F5` e `FUN_6600AE08` com o seletor `0x13`;
- prepara a estrutura de contexto e segue para `FUN_660CDCE2` e `FUN_660CDD35`.

A função é compartilhada por muitas chamadas no runtime; não deve ser classificada como rotina exclusiva de `__vbaEnd`.

### 3.2 Limpeza local e encaminhamento final

Em `FUN_660CDD35`, a disassembly mostra:

- chamada a `__vbaFreeVar` em `0x660CDD4A`, para a área `[ebp+0x50]`;
- outra chamada a `__vbaFreeVar` em `0x660CDD52`, para `[ebp+0x60]`;
- transferência de uma estrutura de 8 DWORDs para o contexto em `[ebp+0x78]`;
- gravação de `1` em `[ebp+0x10]`;
- chamada terminal a `FUN_660D092E` em `0x660CDDAA`.

Isso comprova limpeza de duas variáveis Variant locais/temporárias nesse caminho. **Não** comprova limpeza de variáveis globais do projeto nem liberação do objeto ADO global.

### 3.3 RaiseException

A rotina `FUN_660D092E` contém:

```asm
660D092E  call 0x660FD000
...
660D0943  lea eax, [ebp-8]
660D0946  push eax
660D0947  push 2
660D0949  push 1
660D094B  push 0xC000008F
660D0950  call dword ptr [0x66001028]
```

A tabela de imports associa IAT RVA `0x1028` (`VA 0x66001028`) a `KERNEL32.dll!RaiseException`. Assim, a cadeia estática identificada é:

```text
__vbaEnd (660CBDA8)
  -> FUN_660CDDB3 (marcador 0x9C68)
     -> FUN_660CE3F5 / FUN_6600AE08 / FUN_660CDCE2
     -> FUN_660CDD35
        -> __vbaFreeVar (duas áreas locais)
        -> FUN_660D092E
           -> FUN_660FD000
           -> KERNEL32!RaiseException(0xC000008F, 1, 2, ...)
```

O uso de `RaiseException` é demonstrado pelo IAT e pela chamada. A identidade semântica do código `0xC000008F` e o comportamento do handler superior não foram usados como prova de reset.

## 4. Rotinas de reset localizadas separadamente

O mesmo runtime contém símbolos identificados no indexador Ghidra:

| Símbolo | RVA | VA |
|---|---:|---:|
| `EbResetProjectNormal` | `0xAAF2` | `0x6600AAF2` |
| `EbResetProject` | `0xC7CF` | `0x6600C7CF` |
| `TipUnloadProject` | `0xCCB3` | `0x6600CCB3` |
| `EbLibraryUnload` | `0x63CCA` | `0x66063CCA` |

A função em `0x6600A9E9` contém chamadas diretas a `EbResetProject` (`0x6600AA3E`) e, em outro ramo, a `EbResetProjectNormal` (`0x6600AA7C`). Isso demonstra que as duas rotinas fazem parte de um caminho separado de coordenação/reset do contexto de projeto.

O caminho de exceção iniciado por `__vbaEnd` não apresenta, no grafo estático recuperado, uma chamada direta para `0x6600A9E9` ou para as rotinas de reset. A ligação possível via dispatch/handler superior ainda precisa ser demonstrada por análise de SEH e dos handlers registrados no runtime.

## 5. Estado probatório específico do slot ADO Main

| Questão | Resultado |
|---|---|
| Endereço de `__vbaEnd` no runtime exato | **Identificado: VA `0x660CBDA8`** |
| Primeira delegação de `__vbaEnd` | **Identificada: `FUN_660CDDB3`, argumento `0x9C68`** |
| Encaminhamento final visível | **Identificado: `RaiseException` via IAT `0x66001028`** |
| Limpeza local de Variants | **Duas áreas locais limpas via `__vbaFreeVar`** |
| Rotinas `EbResetProject` e `EbResetProjectNormal` | **Localizadas e com chamadas diretas entre si em outro caminho** |
| Dispatch SEH que conecta exceção a reset | Pendente |
| Enumeração/limpeza das variáveis module-level | Pendente |
| Release do global `0x004DC0A8` do Sorteio.exe pelo runtime | **Ainda não comprovado** |

## 6. Próximo marco REV29-G

1. Recuperar e analisar as tabelas de exceção/SEH e os handlers associados ao runtime exato.
2. Rastrear o handler que recebe a exceção produzida por `__vbaEnd` e verificar se ele alcança `0x6600A9E9`, `EbResetProject` ou `EbResetProjectNormal`.
3. Desassemblar `EbResetProject`, `EbResetProjectNormal` e `TipUnloadProject` em contexto, identificando estruturas de projeto e listas de variáveis.
4. Localizar a enumeração de module-level/static variables e o helper de Release de objetos.
5. Só concluir que o global ADO Main `0x004DC0A8` é liberado por esse caminho quando a estrutura do projeto de `Sorteio.exe` puder ser mapeada à enumeração observada.

## 7. Limites e segurança

Análise estática de artefatos de disassembly e decompilation; nenhum executável foi iniciado, nenhuma DLL carregada, nenhum COM ativado, nenhum Registro alterado e nenhum banco acessado. A análise Ghidra reportou timeout, e a disassembly linear tem fronteiras não validadas. Não se declara equivalência de runtime nem prova de liberação do objeto ADO global nesta revisão.
