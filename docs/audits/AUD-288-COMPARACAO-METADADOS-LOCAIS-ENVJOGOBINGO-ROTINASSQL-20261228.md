# AUD-288 — Comparação de metadados locais de envJogoBingo e RotinasSQL

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário decompilado:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo

Continuação da AUD-287. Foram comparados os endereços de metadados locais carregados nos prólogos de:
- `envJogoBingo.Proc_1_0_47ACD0`;
- `envJogoBingo.Proc_1_1_47B890`;
- `RotinasSQL.Proc_3_1_4833F0`.

O exame cobriu os cabeçalhos, os ponteiros para listas de endereços de código, as tabelas paralelas de WORDs e as referências reversas aos endereços-base.

## 2. Endereços-base carregados nos prólogos

| Procedimento | Instrução que carrega o endereço-base | Base |
|---|---|---:|
| `envJogoBingo.Proc_1_0_47ACD0` | `0047ACFC: C7 45 EC E8 15 40 00` | 004015E8 |
| `envJogoBingo.Proc_1_1_47B890` | `0047B8B5: C7 45 FC B8 16 40 00` | 004016B8 |
| `RotinasSQL.Proc_3_1_4833F0` | `0048341C: C7 45 EC 10 25 40 00` | 00402510 |

Os endereços são passados para variáveis locais nos prólogos correspondentes. Isso associa os blocos ao código que os consome, sem ainda definir a semântica de cada campo.

## 3. Estrutura de envJogoBingo.Proc_1_0

A base `004015E8` contém:

| Offset | Valor |
|---|---:|
| +00 | 001400F5 |
| +04 | 0047B81E |
| +08 | 00000000 |
| +0C | 0047B825 |
| +10 | 00401670 |
| +14 | 00401608 |
| +18 | 00401680 |
| +1C | 00000000 |
| +20 | 00000017 |

A lista em `00401608` começa com contagem `0x17` e contém 23 DWORDs de destinos internos ao intervalo do procedimento `0047ACD0–0047B890`. A tabela em `00401680` começa com a mesma contagem `0x17` e contém 23 WORDs. O bloco auxiliar apontado por `+10`, em `00401670`, começa por `1, 1, 0047B61B, 0, 0x17, 0`.

## 4. Estrutura de envJogoBingo.Proc_1_1

A base `004016B8` é composta e difere do cabeçalho simples anterior:

| VA | Valor |
|---|---:|
| 004016B8 | 00040004 |
| 004016BC | 00000000 |
| 004016C0 | 00000000 |
| 004016C4 | 0047B932 |

A partir de `004016C8` começa um cabeçalho interno:

| Offset relativo a 004016C8 | Valor |
|---|---:|
| +00 | 00140075 |
| +04 | 0047BC37 |
| +08 | 00000000 |
| +0C | 0047BC3E |
| +10 | 00401730 |
| +14 | 004016E8 |
| +18 | 00401740 |
| +1C | 00000000 |
| +20 | 0000000F |

A lista `004016E8` contém 15 DWORDs de destinos internos à janela de `0047B890–0047D770). A tabela `00401740` contém a mesma contagem de 15 WORDs. O bloco `00401730` começa por `1, 1, 0047BA34, 0, 0x0F, 0`.

A estrutura externa não foi descartada como ruído: o procedimento carrega `004016B8`, e o cabeçalho interno é apontado por campos da própria estrutura.

## 5. Estrutura de RotinasSQL.Proc_3_1

A base `00402510` contém:

| Offset | Valor |
|---|---:|
| +00 | 0014007C |
| +04 | 00000000 |
| +08 | 00000000 |
| +0C | 004837F6 |
| +10 | 00402598 |
| +14 | 00402530 |
| +18 | 004025A8 |
| +1C | 00000000 |
| +20 | 00000017 |

A lista em `00402530` contém 23 DWORDs de destinos dentro da janela de `004833F0–00483880). A tabela `004025A8` contém 23 WORDs. O bloco auxiliar `00402598` começa por `1, 1, 004835EB, 0, 0x17, 0`.

A estrutura repete a disposição geral vista em `004015E8`: cabeçalho, bloco auxiliar, lista de destinos internos e tabela paralela de WORDs, com contagens iguais.

## 6. Comparação e interpretação limitada

Os três procedimentos carregam bases locais que apontam para estruturas contendo endereços de código dentro de suas próprias janelas e tabelas paralelas de WORDs com a mesma contagem. Os tamanhos observados são 23, 15 e 23 entradas, respectivamente.

A semelhança com os blocos AUD-287 sustenta a hipótese de metadados locais de estado/controle de fluxo, possivelmente relacionados a tratamento de erro ou limpeza de recursos do código nativo VB6. A hipótese continua semântica, não fato comprovado. Não se chamam essas estruturas de tabelas de eventos, vtables COM ou listas de handlers ADO.

A chamada direta `envJogoBingo.Proc_1_1`→`RotinasSQL.Proc_3_1`, já confirmada na AUD-284, liga os dois módulos no fluxo estático; a semelhança dos metadados não demonstra o conteúdo funcional da chamada.

## 7. Próxima sequência prioritária

- Examinar `modVBGuard.Proc_16_0`, cujo prólogo carrega a base `0040C598`, e comparar a estrutura com as três aqui documentadas.
- Inspecionar os blocos auxiliares `00401670`, `00401730` e `00402598` para delimitar os campos sem rotular sua semântica.
- Verificar se as contagens das listas DWORD e WORD permanecem correlacionadas em outros procedimentos do executável.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata de alcance da estrutura 004016B8 — 2026-12-28

O entrypoint seguinte a `envJogoBingo.Proc_1_1_47B890` é `frmConfigGeralRodada.cboTipoRodada_UnknownEvent_10` em `0047B960`. A estrutura `004016B8` é carregada por `Proc_1_1` em `0047B8B5`, mas a lista de 15 DWORDs iniciada em `004016E8` aponta para endereços `0047B9B5–0047BC31`, dentro da janela de `frmConfigGeralRodada.cboTipoRodada`, não dentro da curta janela de `Proc_1_1`.

Portanto:
- permanece confirmada a referência do prólogo de `Proc_1_1` à base `004016B8`;
- fica revogada a afirmação de que os 15 destinos da lista `004016E8` estão dentro da janela de `Proc_1_1`;
- a estrutura deve ser tratada como metadado compartilhado/associado a um bloco de código adjacente até que sua semântica seja estabelecida;
- os 15 WORDs da tabela `00401740` continuam pareados por contagem com a lista DWORD, mas sua associação funcional exata não está resolvida.

As estruturas `004015E8` e `00402510` e suas relações com `Proc_1_0` e `RotinasSQL.Proc_3_1` não são alteradas por esta errata.
