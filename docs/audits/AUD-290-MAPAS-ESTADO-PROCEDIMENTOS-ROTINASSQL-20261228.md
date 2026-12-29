# AUD-290 — Mapas de estado e destinos internos dos três procedimentos RotinasSQL

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário decompilado:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo

Continuação da AUD-288. Foram comparadas as estruturas locais carregadas pelos três procedimentos listados sob o objeto `RotinasSQL`, delimitando as listas de destinos internos, as tabelas paralelas de WORDs e os blocos auxiliares.

## 2. Bases e referências nos prólogos

| Procedimento | Local de carregamento | Base |
|---|---:|---:|
| `RotinasSQL.Proc_3_0_481A90` | 00481AB9 | 00402218 |
| `RotinasSQL.Proc_3_1_4833F0` | 00483419 | 00402510 |
| `RotinasSQL.Proc_3_2_483880` | 004838A9 | 004025E8 |

As instruções nos três locais carregam os respectivos VAs em variáveis locais. As bases são distintas e cada uma aponta para uma estrutura própria.

## 3. Resumo dos três mapas

| Procedimento | Cabeçalho +00 | Auxiliar +10 | Lista DWORD +14 | Mapa WORD +18 | Contagem |
|---|---:|---:|---:|---:|---:|
| Proc_3_0 | 00140076 | 00402410 | 00402238 | 00402420 | 115 (0x73) |
| Proc_3_1 | 0014007C | 00402598 | 00402530 | 004025A8 | 23 (0x17) |
| Proc_3_2 | 00140076 | 00402758 | 00402608 | 00402770 | 82 (0x52) |

As listas DWORD começam imediatamente após o DWORD de contagem de seus respectivos endereços:
- `00402238`: contagem 115; primeiro destino `00481ACE`, último `0048331C`;
- `00402530`: contagem 23; primeiro destino `0048342E`, último `004837E8`;
- `00402608`: contagem 82; primeiro destino `004838BE`, último `00485B9B`.

Os destinos listados ficam dentro das janelas de seus procedimentos, conforme os limites do inventário. As tabelas WORD paralelas começam em `00402420`, `004025A8` e `00402770`, respectivamente, e apresentam a mesma contagem de cada lista DWORD.

## 4. Blocos auxiliares

Os primeiros DWORDs dos blocos auxiliares são:

| Base | DWORDs iniciais |
|---|---|
| 00402410 | `00000001, 00000001, 0048311F, 00000000, 00000073, 00000000` |
| 00402598 | `00000001, 00000001, 004835EB, 00000000, 00000017, 00000000` |
| 00402758 | `00000002, 00000002, 0048576C, 00000001, 0048596E, 00000000, 00000052, 00000000` |

Os blocos não são idênticos. O terceiro tem dois pares adicionais de valores/campos antes da contagem, portanto não deve ser normalizado como uma cópia literal dos dois primeiros.

## 5. Relação com o fluxo entre módulos

A AUD-284 confirmou uma chamada direta de `envJogoBingo.Proc_1_1_47B890` para `RotinasSQL.Proc_3_1_4833F0` em `0047CACA`. Esta auditoria demonstra que o procedimento chamado possui sua própria estrutura local com 23 destinos internos e tabela WORD paralela.

A relação entre os módulos é, portanto, sustentada por uma instrução CALL direta e por metadados próprios do procedimento chamado. Isso não determina qual consulta ou comando SQL é processado nem prova execução em runtime.

## 6. Interpretação limitada

1. Os três procedimentos RotinasSQL carregam bases distintas no prólogo.
2. Cada base referencia uma lista contada de destinos internos e uma tabela paralela de WORDs com a mesma contagem.
3. As contagens são 115, 23 e 82; as listas apontam para endereços dentro das janelas de código correspondentes.
4. Os blocos auxiliares compartilham elementos estruturais, mas não são byte a byte iguais.
5. O padrão é compatível com metadados locais de estado/controle de fluxo. A hipótese de mapas de exceção/limpeza permanece não comprovada.
6. Não foram atribuídos significados aos WORDs, aos valores de cabeçalho ou aos destinos internos.

## 7. Próxima sequência prioritária

- Comparar os destinos internos com os limites básicos de instrução, para distinguir entradas de bloco de endereços internos a instruções.
- Inspecionar as chamadas diretas e indiretas dentro de `Proc_3_0` e `Proc_3_2`, sem interpretar slots não resolvidos.
- Correlacionar os dados `Rodada_Config` da AUD-283 com o fluxo de `RotinasSQL` somente quando houver uma cadeia de instruções que demonstre a passagem dos argumentos.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
