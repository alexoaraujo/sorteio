# AUD-815 — Inventário global de callsites dos helpers de limpeza — 2026-12-31

## Objetivo

Inventariar todas as ocorrências dos slots IAT de `__vbaFreeObj` e `__vbaFreeVarList` na desmontagem integral preservada do executável, para orientar a validação cruzada de ABI e o rastreamento dos temporários.

## Fonte e integridade

- Repositório: `alexoaraujo/sorteio`.
- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.
- Arquivo: `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`.
- Git blob SHA-1: `9ba3bf684baa6ad6703d36af49556887785a3179`.
- Tamanho textual retornado: 303.598 caracteres.
- Busca feita sobre o conteúdo integral, por bytes/opcodes das instruções indiretas:
  - `FF 15 AC 13 40 00` — chamada pelo slot IAT VA `004013AC`.
  - `FF 15 4C 10 40 00` — chamada pelo slot IAT VA `0040104C`.
- A identidade dos slots como `__vbaFreeObj` e `__vbaFreeVarList` está registrada na Import Directory e em AUD-813/AUD-814.

## Resultado agregado

| Helper | Slot IAT | Ocorrências no dump |
|---|---:|---:|
| `__vbaFreeObj` | `004013AC` | 66 |
| `__vbaFreeVarList` | `0040104C` | 51 |
| **Total** | | **117** |

## 1. Call sites — __vbaFreeObj

Foram encontradas 66 linhas de chamada:

- `004938D6` — `call dword ptr [004013AC]`
- `00493D2E` — `call dword ptr [004013AC]`
- `00493EE6` — `call dword ptr [004013AC]`
- `00494569` — `call dword ptr [004013AC]`
- `004945E2` — `call dword ptr [004013AC]`
- `004946F9` — `call dword ptr [004013AC]`
- `00494790` — `call dword ptr [004013AC]`
- `00494A01` — `call dword ptr [004013AC]`
- `00494A0A` — `call dword ptr [004013AC]`
- `00494B51` — `call dword ptr [004013AC]`
- `0049503C` — `call dword ptr [004013AC]`
- `00495264` — `call dword ptr [004013AC]`
- `004956E2` — `call dword ptr [004013AC]`
- `00495907` — `call dword ptr [004013AC]`
- `00495A09` — `call dword ptr [004013AC]`
- `00495B0B` — `call dword ptr [004013AC]`
- `00495C0D` — `call dword ptr [004013AC]`
- `00495D0F` — `call dword ptr [004013AC]`
- `00495E11` — `call dword ptr [004013AC]`
- `00495F13` — `call dword ptr [004013AC]`
- `00496015` — `call dword ptr [004013AC]`
- `00496356` — `call dword ptr [004013AC]`
- `004964ED` — `call dword ptr [004013AC]`
- `00496C9B` — `call dword ptr [004013AC]`
- `00496F3E` — `call dword ptr [004013AC]`
- `00496FA4` — `call dword ptr [004013AC]`
- `00497013` — `call dword ptr [004013AC]`
- `00497082` — `call dword ptr [004013AC]`
- `004970F1` — `call dword ptr [004013AC]`
- `00497168` — `call dword ptr [004013AC]`
- `00497210` — `call dword ptr [004013AC]`
- `00497295` — `call dword ptr [004013AC]`
- `004972E0` — `call dword ptr [004013AC]`
- `00497658` — `call dword ptr [004013AC]`
- `0049779E` — `call dword ptr [004013AC]`
- `00497860` — `call dword ptr [004013AC]`
- `00497925` — `call dword ptr [004013AC]`
- `004979EB` — `call dword ptr [004013AC]`
- `00497A59` — `call dword ptr [004013AC]`
- `00497ACF` — `call dword ptr [004013AC]`
- `00497B49` — `call dword ptr [004013AC]`
- `00497BC9` — `call dword ptr [004013AC]`
- `00497C7F` — `call dword ptr [004013AC]`
- `00497D37` — `call dword ptr [004013AC]`
- `00497DEF` — `call dword ptr [004013AC]`
- `00497EA7` — `call dword ptr [004013AC]`
- `00497F5F` — `call dword ptr [004013AC]`
- `00498017` — `call dword ptr [004013AC]`
- `004980CF` — `call dword ptr [004013AC]`
- `00498187` — `call dword ptr [004013AC]`
- `00498225` — `call dword ptr [004013AC]`
- `00498308` — `call dword ptr [004013AC]`
- `0049833C` — `call dword ptr [004013AC]`
- `0049983E` — `call dword ptr [004013AC]`
- `0049993B` — `call dword ptr [004013AC]`
- `004999AA` — `call dword ptr [004013AC]`
- `00499A19` — `call dword ptr [004013AC]`
- `00499A88` — `call dword ptr [004013AC]`
- `00499AF7` — `call dword ptr [004013AC]`
- `00499B66` — `call dword ptr [004013AC]`
- `00499BD5` — `call dword ptr [004013AC]`
- `00499C44` — `call dword ptr [004013AC]`
- `0049A11B` — `call dword ptr [004013AC]`
- `0049A938` — `call dword ptr [004013AC]`
- `0049AA99` — `call dword ptr [004013AC]`
- `0049ABAE` — `call dword ptr [004013AC]`

## 2. Call sites — __vbaFreeVarList

Foram encontradas 51 linhas de chamada:

- `0049150F` — `call dword ptr [0040104C]`
- `004918C3` — `call dword ptr [0040104C]`
- `004938E6` — `call dword ptr [0040104C]`
- `00493A71` — `call dword ptr [0040104C]`
- `00493C51` — `call dword ptr [0040104C]`
- `00493D1E` — `call dword ptr [0040104C]`
- `00493EA0` — `call dword ptr [0040104C]`
- `004940B0` — `call dword ptr [0040104C]`
- `00494498` — `call dword ptr [0040104C]`
- `00494714` — `call dword ptr [0040104C]`
- `00494979` — `call dword ptr [0040104C]`
- `004949F1` — `call dword ptr [0040104C]`
- `00494D2E` — `call dword ptr [0040104C]`
- `00494D9E` — `call dword ptr [0040104C]`
- `00494F01` — `call dword ptr [0040104C]`
- `00494FD0` — `call dword ptr [0040104C]`
- `00495146` — `call dword ptr [0040104C]`
- `0049521B` — `call dword ptr [0040104C]`
- `00495720` — `call dword ptr [0040104C]`
- `00496366` — `call dword ptr [0040104C]`
- `0049659C` — `call dword ptr [0040104C]`
- `00496785` — `call dword ptr [0040104C]`
- `0049680E` — `call dword ptr [0040104C]`
- `00496BF9` — `call dword ptr [0040104C]`
- `004974BD` — `call dword ptr [0040104C]`
- `0049758D` — `call dword ptr [0040104C]`
- `004977AE` — `call dword ptr [0040104C]`
- `00497939` — `call dword ptr [0040104C]`
- `00497B59` — `call dword ptr [0040104C]`
- `004997B5` — `call dword ptr [0040104C]`
- `0049982E` — `call dword ptr [0040104C]`
- `00499E2A` — `call dword ptr [0040104C]`
- `00499E9A` — `call dword ptr [0040104C]`
- `0049A153` — `call dword ptr [0040104C]`
- `0049A333` — `call dword ptr [0040104C]`
- `0049A3B5` — `call dword ptr [0040104C]`
- `0049A5AF` — `call dword ptr [0040104C]`
- `0049A78F` — `call dword ptr [0040104C]`
- `0049A803` — `call dword ptr [0040104C]`
- `0049AA00` — `call dword ptr [0040104C]`
- `0049AB61` — `call dword ptr [0040104C]`
- `0049AD8B` — `call dword ptr [0040104C]`
- `0049ADFC` — `call dword ptr [0040104C]`
- `0049B0C8` — `call dword ptr [0040104C]`
- `0049B138` — `call dword ptr [0040104C]`
- `0049B3E4` — `call dword ptr [0040104C]`
- `0049B454` — `call dword ptr [0040104C]`
- `0049B728` — `call dword ptr [0040104C]`
- `0049B798` — `call dword ptr [0040104C]`
- `0049BA68` — `call dword ptr [0040104C]`
- `0049BAD8` — `call dword ptr [0040104C]`

## 3. Interpretação e limites

1. O inventário é uma contagem de instruções no dump integral, não uma contagem de procedimentos únicos nem de execuções em runtime.
2. A ocorrência de uma instrução em uma região de código não demonstra, por si só, que ela pertence ao procedimento de alto nível que a contém; wrappers e blocos compartilhados devem ser delimitados.
3. A ABI de `__vbaFreeObj` descrita em AUD-814 (slot do objeto em ECX, chamada Release se não nulo, zera o slot, `ret` simples) deve ser comparada com todos os callsites antes de generalizar.
4. A ABI física de `__vbaFreeVarList` descrita no addendum de AUD-814 (contador e ponteiros VARIANT, caller limpa a pilha) deve ser confrontada com os 51 padrões de pushes e ajustes de ESP. A ordem de push e a semântica dos temporários precisam ser rastreadas individualmente.
5. Nenhuma assinatura de alto nível, tipo de dado de negócio ou equivalência C#/Python é inferida apenas desta busca.

## 4. Próximas verificações

- Extrair a janela de instruções de cada callsite e classificar quantidade de argumentos/padrão de registradores.
- Agrupar padrões idênticos, preservando as ocorrências individuais.
- Identificar wrappers locais e separar chamadas diretas de chamadas em helpers compartilhados.
- Rastrear inicialização, uso e limpeza dos VARIANTs para os grupos prioritários.
- Atualizar CSVs de contrato somente quando a correlação estiver demonstrada.

## Salvaguardas

Análise estática apenas. Nenhum binário executado/carregado; nenhuma ativação COM; nenhum acesso ou escrita em banco; nenhum merge automático; nenhum algoritmo de credenciais reconstruído.


## Addendum — verificação do entorno imediato dos 117 callsites

A leitura das instruções adjacentes na mesma fonte integral permitiu confirmar dois padrões físicos adicionais, sem inferir semântica dos locais:

### __vbaFreeObj

- Em 66/66 ocorrências, a instrução imediatamente anterior é uma instrução `LEA ECX, ...`.
- Isso demonstra que cada callsite prepara em ECX um endereço de memória imediatamente antes da chamada.
- O padrão é consistente com o contrato do entrypoint documentado em AUD-814: o helper recebe em ECX o endereço do slot que contém o ponteiro de objeto.
- Os destinos locais variam; sua identidade de negócio e o ciclo de vida anterior não são deduzidos apenas desta instrução.

### __vbaFreeVarList

- Em 51/51 ocorrências, a instrução imediatamente posterior é `add esp, imm8` (bytes `83 C4 xx`).
- Distribuição do imediato de limpeza observado:

| Imediato | Bytes recuperados | Ocorrências |
|---|---:|---:|
| `0x0C` | 12 | 6 |
| `0x10` | 16 | 3 |
| `0x14` | 20 | 34 |
| `0x20` | 32 | 2 |
| `0x28` | 40 | 2 |
| `0x40` | 64 | 2 |
| `0x44` | 68 | 1 |
| `0x4C` | 76 | 1 |

A limpeza do chamador é diretamente observável. O imediato não deve ser interpretado automaticamente como quantidade de ponteiros: podem existir argumentos adicionais na pilha, valores previamente empilhados ou estruturas temporárias. A contagem de itens deve ser determinada pela sequência completa de pushes e pelo frame de cada chamada.

### Limites desta verificação

O entorno imediato não substitui a análise de fluxo de controle e de pilha em cada bloco. Em especial, os 51 callsites não foram ainda agrupados por procedimento nem por quantidade semântica de VARIANTs. A conclusão é apenas a regularidade das instruções adjacentes.


## Addendum 2 — reconciliação quantitativa da ABI em 51/51 callsites FreeVarList

Foi reexaminado o entorno de cada uma das 51 chamadas, incluindo a instrução `push imm8` imediatamente anterior ao CALL e o `add esp, imm8` imediatamente posterior.

Em todos os 51 casos:
- A chamada é precedida imediatamente por `push imm8`, interpretado como candidato a contador.
- Antes desse push imediato existem dois pushes de registradores, cada um precedido por uma instrução LEA que prepara um endereço.
- A instrução imediatamente posterior ao CALL é `add esp, imm8`.
- O imediato do ajuste da pilha é exatamente quatro vezes (contador + 1): `cleanup_bytes = 4 * (count + 1)`.

### Distribuição observada

| Contador imediato | Ocorrências | Bytes limpos pelo caller | Relação |
|---:|---:|---:|---|
| 2 | 6 | 12 | 4 × (2 + 1) |
| 3 | 3 | 16 | 4 × (3 + 1) |
| 4 | 34 | 20 | 4 × (4 + 1) |
| 7 | 2 | 32 | 4 × (7 + 1) |
| 9 | 2 | 40 | 4 × (9 + 1) |
| 15 | 2 | 64 | 4 × (15 + 1) |
| 16 | 1 | 68 | 4 × (16 + 1) |
| 18 | 1 | 76 | 4 × (18 + 1) |
| **Total** | **51** | | |

### Conclusão

A correspondência exata em 51/51 ocorrências entre o literal empilhado e o tamanho recuperado pelo caller confirma quantitativamente a forma física do contrato descrito em AUD-814: um DWORD de contador mais N argumentos DWORD contendo ponteiros para VARIANTs; o export retorna com `ret` simples e o chamador remove os `4*(N+1)` bytes.

A relação não depende de inferir o significado de negócio dos VARIANTs. A sequência integral de cada chamada ainda deve ser examinada para identificar todos os N ponteiros e seus locais, pois apenas dois pares LEA/PUSH imediatamente adjacentes foram incluídos no resumo curto da janela; argumentos adicionais podem ter sido empilhados antes de instruções intermediárias.

### Limite remanescente

A ABI física está confirmada pelo contrato do entrypoint e pela relação 51/51. O inventário ainda não atribui nomes de procedimentos, tipos de campo ou semântica de negócio aos temporários liberados.
