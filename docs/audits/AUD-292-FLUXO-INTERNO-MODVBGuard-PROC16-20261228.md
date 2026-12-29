# AUD-292 — Fluxo interno de modVBGuard.Proc_16_0 e subprocedimentos exclusivos

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-291. Foi inspecionado `modVBGuard.Proc_16_0_4D89D0`, com foco nas chamadas diretas para os dois procedimentos auxiliares do mesmo objeto e nos caminhos de retorno observáveis. Os destinos foram calculados a partir dos bytes x86 e conferidos no inventário decompilado.

## 2. Chamadas internas confirmadas

| VA da CALL | Bytes | Destino | Nome no inventário |
|---|---|---:|---|
| 004D8F94 | `E8 E7 05 00 00` | 004D9580 | `modVBGuard.Proc_16_1_4D9580` |
| 004D9018 | `E8 D3 06 00 00` | 004D96F0 | `modVBGuard.Proc_16_2_4D96F0` |

A varredura de instruções candidatas `E8 rel32` no código encontrou somente essas referências diretas para `004D9580` e `004D96F0`, respectivamente. Portanto, os dois procedimentos aparecem como subprocedimentos chamados diretamente por `Proc_16_0`; não foram encontrados outros CALLs diretos a essas duas entradas.

Os contextos de chamada mostram preparação de argumentos, CALL relativo e uso subsequente de EAX em novas sequências de chamadas indiretas.

## 3. Retornos e convenção observada

Na cauda da janela de `Proc_16_0` há caminhos de retorno `C3` e um epílogo `C2 08 00`. O epílogo `C2 08 00` remove oito bytes da pilha nesse caminho. Os contextos amostrados dos chamadores preparam dois argumentos de 32 bits antes do CALL a `004D89D0`, o que é consistente com essa limpeza de pilha.

A existência de mais de um caminho de retorno e de chamadas auxiliares impede inferir os tipos dos argumentos ou o valor semântico retornado apenas por essa observação.

## 4. Relação com a estrutura 0040C598

O prólogo de `Proc_16_0` carrega `0040C598`; os prólogos de `Proc_16_1` e `Proc_16_2` carregam, respectivamente, `0040C5E8` e `0040C5F8`. Esses dois endereços são subestruturas do contêiner principal documentado na AUD-289.

A relação está demonstrada em três níveis:
1. `Proc_16_0` carrega o contêiner principal `0040C598`;
2. `Proc_16_0` chama diretamente `Proc_16_1` e `Proc_16_2`;
3. cada subprocedimento carrega sua própria subestrutura no mesmo contêiner.

Essa cadeia de referências e chamadas está demonstrada por bytes. A finalidade funcional das rotinas continua sem nome semântico.

## 5. Limites

1. As duas chamadas internas e seus destinos foram confirmados.
2. A busca global não encontrou outros CALLs diretos para as entradas `004D9580` e `004D96F0`; isso não exclui chamadas indiretas ou dispatch runtime.
3. O epílogo `C2 08 00` é evidência de limpeza de oito bytes em um caminho de retorno, não recuperação completa da assinatura.
4. O papel de `Proc_16_0` como guarda/adaptador continua hipótese sustentada pelo padrão de chamadas das AUD-291/AUD-292, não uma função de negócio demonstrada.

## 6. Próxima sequência prioritária

- Inspecionar os corpos de `Proc_16_1` e `Proc_16_2`, comparando seus acessos aos campos e slots indiretos.
- Verificar se ambos retornam valores usados por `Proc_16_0` e como os resultados são propagados.
- Comparar as subestruturas `0040C5E8` e `0040C5F8` com as entradas do contêiner `0040C598`, sem inferir semântica por nomes.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
