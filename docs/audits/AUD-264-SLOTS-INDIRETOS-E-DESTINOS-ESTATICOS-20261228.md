# AUD-264 — Slots indiretos e destinos estáticos dos blocos 00479970/004799B0

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo e método

Continuação da AUD-263. Foram lidos os bytes dos três operandos de memória dos stubs indiretos e os seis destinos apontados pelas estruturas em `00479970` e `004799B0`. Também foi feita busca reversa de DWORDs alinhados para os destinos e para os ponteiros encontrados em `00479724`.

A inspeção usa o conteúdo estático do arquivo PE, sem carregar ou executar o binário. O fato de um endereço pertencer à seção `.text` não implica que seu conteúdo seja código; foram preservadas as distinções entre bytes de stub, dados e áreas zeradas.

## 2. Slots absolutos dos stubs

Os stubs vistos na AUD-263 são:

| Stub | Instrução | Slot consultado |
|---|---|---|
| 0040CBCA | `FF 25 08 12 40 00` | `[00401208]` |
| 0040CBD0 | `FF 25 7C 11 40 00` | `[0040117C]` |
| 0040CBD6 | `FF 25 E8 11 40 00` | `[004011E8]` |

Os primeiros 32 bytes de cada slot, conforme o arquivo, são:

- `00401208`: `0D 58 0D 66 A0 7B 10 66 EA AD 10 66 86 8E 10 66 B4 8E 10 66 58 4D 02 66 4B 8E 0F 66 54 5F 02 66`
- `0040117C`: `57 D3 01 66 D8 B3 0E 66 F8 B3 0E 66 DD 12 0E 66 10 47 02 66 21 5B 0E 66 6E 15 0E 66 CE AB 10 66`
- `004011E8`: `77 E2 02 66 0D 45 02 66 64 AC 10 66 5E 5B 0E 66 73 7B 10 66 79 A5 0F 66 68 44 02 66 36 01 10 66`

Esses bytes não codificam, como DWORDs iniciais, endereços VA usuais dentro da imagem PE. Logo, o arquivo estático não fornece um destino de salto resolvido para esses três stubs. Não se conclui que sejam imports, slots de IAT ou ponteiros válidos em runtime. Uma possível transformação/relocação em runtime permanece hipótese não testada.

## 3. Destinos 00479C80, 00479E04 e 00479C34

Os três destinos começam com DWORDs zero na imagem:

- `00479C80`: pelo menos 16 DWORDs iniciais zerados;
- `00479E04`: pelo menos 16 DWORDs iniciais zerados;
- `00479C34`: pelo menos 16 DWORDs iniciais zerados.

A busca reversa encontrou somente as referências diretas já observadas nos registros:

| Destino | Referência encontrada |
|---|---|
| 00479C80 | 00479984 |
| 00479E04 | 0047998C |
| 00479C34 | 004799C4 |

Os endereços de referência pertencem às estruturas iniciadas em `00479970` e `004799B0`. O conteúdo zerado não permite atribuir tipo, tamanho lógico ou função. Não se chama essas regiões de heap, BSS ou estado de objeto sem prova adicional.

## 4. Destinos 0047974C, 004796E0 e 00479724

### 4.1 0047974C

O trecho inicial contém zeros e, em `0047977C`, inicia uma sequência de ponteiros:

| VA | DWORD |
|---|---:|
| 0047977C | 0047978C |
| 00479780 | 004797A8 |
| 00479784 | 00479834 |
| 00479788 | 00479850 |

Referência reversa encontrada: `004799CC`. Os quatro destinos apontados ainda não foram decodificados.

### 4.2 004796E0

A região contém uma sequência esparsa de DWORDs, incluindo:

| VA | DWORD |
|---|---:|
| 004796E0 | 0047A0B4 |
| 004796E8 | 0047A0BC |
| 00479704 | 0047A034 |
| 00479710 | 0047986C |
| 00479718 | 00479818 |
| 0047971C | 004798D0 |

Foram encontradas múltiplas referências alinhadas a `004796E0`, em `004798E0`, `00479904`, `00479928`, `00479990`, `004799D0`, `004799D4`, `00479A10`, `00479A14`, `00479A50`, `00479A54`, `00479A90`, `00479A94`, `00479AD0`, `00479AD4`, `00479B10`, `00479B14`, `00479B50`, `00479B54`, `00479B90`, `00479B94`, `00479BD0` e `00479BD4`. A repetição é evidência de compartilhamento/reuso de um endereço em estruturas de dados, mas não identifica o significado dos campos.

### 4.3 00479724

O trecho contém três ponteiros iniciais:

| VA | DWORD |
|---|---:|
| 00479724 | 00422C20 |
| 00479728 | 00422C40 |
| 0047972C | 00422C58 |

A busca reversa encontrou `00479994`, `00479728` e `0047972C` para os destinos correspondentes. Os bytes em `00422C20`, `00422C40` e `00422C58` não começam com strings ANSI C imprimíveis; a inspeção curta não estabelece se são estruturas binárias, dados com prefixo ou outro formato. O bloco permanece sem classificação semântica.

## 5. Relação com as estruturas 00479970 e 004799B0

Os campos das estruturas observados nas auditorias anteriores apontam para os seis destinos examinados:

- Estrutura A, início `00479970`: +14 → `00479C80`; +1C → `00479E04`; +24 → `00479724`.
- Estrutura B, início `004799B0`: +14 → `00479C34`; +1C → `0047974C`; +20 e +24 → `004796E0`.

As referências reversas confirmam esses vínculos como dados. Não demonstram que os campos sejam funções, handlers ou endereços de objetos ativos.

## 6. Conclusões

1. Os três slots consultados pelos stubs `JMP [abs]` contêm sequências estáticas que não resolvem para endereços VA usuais da imagem. Destinos efetivos em runtime permanecem desconhecidos.
2. `00479C80`, `00479E04` e `00479C34` são regiões zeradas no arquivo, referenciadas pelas estruturas de dados identificadas.
3. `0047974C`, `004796E0` e `00479724` contêm ponteiros esparsos e/ou dados binários ainda não classificados.
4. As referências reversas sustentam a ligação dos campos das estruturas A/B a esses destinos, mas não a semântica operacional.
5. Não foi identificada tabela de eventos, destino final de thunk, import table, rotina chamada ou comportamento em runtime.

## 7. Próxima sequência prioritária

- Examinar os quatro destinos `0047978C`, `004797A8`, `00479834` e `00479850` e os seis alvos da região `004796E0`, com limites demonstráveis.
- Verificar a natureza binária de `00422C20`, `00422C40` e `00422C58`, incluindo referências e alinhamento, sem os rotular como strings.
- Comparar as estruturas A/B com outros registros apenas por campos equivalentes efetivamente confirmados.
- Manter `main` intacta e continuar a publicação na branch de auditoria.

## 8. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. A análise foi estática; o binário original não foi alterado nem executado.
