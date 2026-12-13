# Reconstrução aritmética das oito rotinas CalcValores

**Base:** `frmSorteioRandomico.frm`, blob `325dc3fa76db877deacc3b7f3f4dc51d362e2840`; endereços de entrada nativos no manifesto abaixo. As constantes foram reextraídas com os limites de procedimentos em ordem de linha-fonte, e os dois DWORDs de cada Double foram conferidos nas instruções `MOV` que precedem cada `FMUL`.

## Semântica numérica confirmada

Cada multiplicação segue `__vbaR8Cy -> FMUL real8 -> __vbaFpCy`. Portanto, o operando Currency é convertido a Double, multiplicado pelo fator Double e convertido novamente a Currency **a cada etapa**. As divisões seguintes usam o Currency já convertido. O acumulado é somado com `__vbaCyAdd`. Não simplificar a cadeia em uma única expressão Double: isso pode mudar o resultado de arredondamento de 4 casas do Currency.

Entrada comum: `Vl_ArrecRodada = Qt_Cartelas * Vl_Cartela` lido do registro da rodada. O `Vl_Acumulado` anterior é lido de `Rodada_Config`.

## Quatro rotinas padrão

| Rotina / VA | IR | Meta | Clube | ReceitaBruta | Rateio |
|---|---:|---:|---:|---:|---:|
| CalcValoresPadraoOLD / 004C1B80 | 22,5% da arrecadação | 10% da arrecadação | 7% da arrecadação | 8% da arrecadação | 52,5% |
| CalcValoresPadraoComIR / 004C31C0 | 15% da arrecadação | 10% de uma base de 35% | 7% da base de 35% | 100% da arrecadação (cópia) | 50% |
| CalcValoresPadraoSemIR / 004C4800 | zero | 10% de uma base de 35% | 7% da base de 35% | 100% da arrecadação (cópia) | 65% |
| CalcValoresPadraoSemIR_ate_26122001 / 004C5E40 | zero | zero | zero | 35% da arrecadação | 65% |

A base de rateio é repartida assim:

| Rotina | Bingo | Linha | Acréscimo ao acumulado |
|---|---:|---:|---:|
| OLD | 75% | 20% | 5% |
| ComIR | 77% | 22% | 1% |
| SemIR | 79% | 20% | 1% |
| SemIR histórico | 75% | 20% | 5% |

Nas quatro rotinas padrão, o valor persistido em `Vl_Acumulado` é o valor anterior de `Rodada_Config.Vl_Acumulado` **mais** o acréscimo calculado. Nos caminhos ComIR e SemIR, `Vl_ReceitaBruta` é copiado diretamente de `Vl_ArrecRodada`; no OLD é calculado a 8%; no histórico é calculado a 35%.

## Quatro rotinas de prêmio garantido

As consultas leem `Vl_Linha`, `Vl_Bingo` e `Vl_Acumulado` de `Rodada_Config`, além de `Vl_ArrecRodada` da rodada atual. Os prêmios calculados são comparados com os mínimos configurados:

- `Vl_Linha = Max(calculado, Rodada_Config.Vl_Linha)`
- `Vl_Bingo = Max(calculado, Rodada_Config.Vl_Bingo)`
- `Vl_Acumulado = Rodada_Config.Vl_Acumulado + acréscimo`

| Rotina / VA | Base de rateio | Bingo | Linha | Acréscimo ao acumulado |
|---|---:|---:|---:|---:|
| CalcValoresPremioGarantido / 004C7480 | 52,5% | 75% | 20% | 5% |
| CalcValoresPremioGarantidoComIR / 004C8C10 | 50% | 77% | 22% | 1% |
| CalcValoresPremioGarantidoSemIR / 004CA3A0 | 65% | 79% | 20% | 1% |
| CalcValoresPremioGarantidoSemIR_ate_26122001 / 004CBB30 | 65% | 75% | 20% | 5% |

Cada percentual de Bingo/Linha/acumulado é aplicado à base de rateio já convertida para Currency. O máximo é aplicado após a conversão dos candidatos para Currency.

### Multiplicações sem destino observável

Nas quatro rotinas garantidas, os dois primeiros produtos locais são calculados (0,18 e 0,07 no primeiro caminho; 0,35 e 0 no caminho ComIR/SemIR/histórico), mas os locais resultantes não são lidos novamente no corpo e não aparecem nos três campos do UPDATE. Foram classificados como `computed_but_unread`, sem atribuir significado financeiro ou destino inventado.

## Mapeamento até instruções

- [CONSTANTES_CALCVALORES.csv](../../03_CONTRATOS/CONSTANTES_CALCVALORES.csv): 56 `FMUL`, cada um com VA, local Double, VAs dos dois DWORDs e Double recomposto.
- [CALCVALORES_FLUXO.csv](../../03_CONTRATOS/CALCVALORES_FLUXO.csv): 56 multiplicações e duas cópias de `Vl_ReceitaBruta`, com fonte local, resultado local e local final do campo.
- [basCalcValoresRecuperado.bas](basCalcValoresRecuperado.bas): implementação VB6 isolada que mantém as conversões intermediárias a Currency.
- [basTesteCalcValores.bas](../../05_TESTES/basTesteCalcValores.bas): asserts com entradas sintéticas. Criado, ainda não executado em VB6.

## Limites

A análise cobre os oito corpos aritméticos e a associação dos resultados aos campos atualizados, mas não demonstra a correção do esquema SQL, dos triggers, de outras procedures do servidor ou dos valores de configuração. O módulo reconstruído não substitui o código original nem foi ligado ao projeto de produção. As constantes e operações foram verificadas no PE; não foi feita execução do sorteio nem conexão ao banco.
