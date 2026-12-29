# AUD-284 — Chamadas diretas entre envJogoBingo, RotinasSQL e modVBGuard

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário decompilado:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo

Continuação da AUD-283. Foram verificadas chamadas diretas x86 `E8 rel32` nos contextos de `envJogoBingo.Proc_1_0_47ACD0` e `envJogoBingo.Proc_1_1_47B890`. Para cada chamada reportada, o opcode, o operando relativo e o destino calculado foram conferidos em bytes, e o destino foi cruzado com o inventário `Sorteio/decompile/Sorteio.txt`.

## 2. Chamadas confirmadas

| Procedimento de origem | VA da instrução CALL | Bytes | Destino calculado | Nome no inventário |
|---|---:|---|---:|---|
| `envJogoBingo.Proc_1_0_47ACD0` | 0047B646 | `E8 85 D3 05 00` | 004D89D0 | `modVBGuard.Proc_16_0_4D89D0` |
| `envJogoBingo.Proc_1_1_47B890` | 0047BA5F | `E8 6C CF 05 00` | 004D89D0 | `modVBGuard.Proc_16_0_4D89D0` |
| `envJogoBingo.Proc_1_1_47B890` | 0047CACA | `E8 21 69 00 00` | 004833F0 | `RotinasSQL.Proc_3_1_4833F0` |
| `envJogoBingo.Proc_1_1_47B890` | 0047D14B | `E8 80 B8 05 00` | 004D89D0 | `modVBGuard.Proc_16_0_4D89D0` |
| `envJogoBingo.Proc_1_1_47B890` | 0047D527 | `E8 A4 B4 05 00` | 004D89D0 | `modVBGuard.Proc_16_0_4D89D0` |

Os cinco contextos foram conferidos em torno das instruções, incluindo os bytes imediatamente anteriores que formam a sequência de instruções precedente. Os destinos coincidem com entradas explicitamente nomeadas no inventário decompilado.

## 3. Relação com as strings da AUD-283

A chamada a `RotinasSQL.Proc_3_1_4833F0` está dentro da janela do procedimento que referencia o prefixo textual `Update Rodada_Config  Set Vl_Cartela = ` e os fragmentos de atribuição descritos na AUD-283.

Essa coexistência estabelece uma relação de fluxo estático entre o procedimento `envJogoBingo.Proc_1_1` e uma rotina do módulo nominal `RotinasSQL`. Não basta, isoladamente, para afirmar que a rotina execute exatamente o texto observado, que a chamada tenha ocorrido em runtime ou que o banco tenha sido alterado.

As quatro chamadas a `modVBGuard.Proc_16_0` demonstram um vínculo direto com o módulo `modVBGuard`. A finalidade dessa rotina não foi inferida apenas pelo nome.

## 4. Limites

1. Foram documentadas cinco chamadas diretas com opcode e destino verificados.
2. Não foi atribuído significado funcional a `Proc_3_1` ou `Proc_16_0` além do módulo e identificador presentes no inventário.
3. Outras chamadas indiretas via slots permanecem sem destino resolvido, conforme AUD-276.
4. Não foi demonstrada execução efetiva, abertura de conexão, execução SQL ou alteração de dados.
5. A varredura de bytes usada para localizar candidatos não é substituta de uma disassembly integral; somente os cinco contextos listados foram validados como instruções `CALL rel32`.

## 5. Próxima sequência prioritária

- Examinar `RotinasSQL.Proc_3_1_4833F0` em contexto, identificando referências a SQL, chamadas diretas e indiretas, sem atribuir operação a slots não resolvidos.
- Inspecionar `modVBGuard.Proc_16_0_4D89D0` para determinar o papel estrutural de suas chamadas, sem assumir que o nome do módulo define a função.
- Correlacionar os dados e fragmentos de `Rodada_Config` com a rotina `RotinasSQL` somente por referências e instruções demonstráveis.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado, nenhuma conexão foi aberta, nenhum banco foi acessado e nenhum DML foi realizado. Não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata de atribuição de CALL — 2026-12-28

O cruzamento de cada VA com o próximo entrypoint decompilado corrige a coluna de origem da tabela de chamadas:

| VA da CALL | Origem correta | Destino |
|---|---|---|
| 0047B646 | `envJogoBingo.Proc_1_0_47ACD0` | `modVBGuard.Proc_16_0_4D89D0` |
| 0047BA5F | `frmConfigGeralRodada.cboTipoRodada_UnknownEvent_10` | `modVBGuard.Proc_16_0_4D89D0` |
| 0047CACA | `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` | `RotinasSQL.Proc_3_1_4833F0` |
| 0047D14B | `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` | `modVBGuard.Proc_16_0_4D89D0` |
| 0047D527 | `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` | `modVBGuard.Proc_16_0_4D89D0` |

Apenas a chamada em `0047B646` pertence a `envJogoBingo` entre as cinco linhas acima. As atribuições anteriores de `0047BA5F`, `0047CACA`, `0047D14B` e `0047D527` a `envJogoBingo.Proc_1_1` ficam revogadas. A confirmação dos bytes `E8 rel32` e dos destinos permanece válida; foi corrigida a atribuição dos chamadores.
