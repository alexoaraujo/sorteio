# AUD-295 — Reconciliação de limites de procedimentos e correção do fluxo envJogoBingo/frmConfigGeralRodada

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Correção dos limites

A janela de cada procedimento foi reconciliada pelo entrypoint seguinte no inventário decompilado, em ordem crescente de VA:

| Procedimento | Início | Próximo entrypoint |
|---|---:|---:|
| `envJogoBingo.Proc_1_0` | 0047ACD0 | 0047B890 |
| `envJogoBingo.Proc_1_1` | 0047B890 | 0047B960 |
| `frmConfigGeralRodada.cboTipoRodada_UnknownEvent_10` | 0047B960 | 0047BCB0 |
| `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` | 0047BCB0 | 0047D3E0 |
| `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` | 0047D3E0 | 0047D770 |

A correção central é que `envJogoBingo.Proc_1_1` tem janela curta, de `0047B890` até `0047B960`. Não se deve estender seu corpo até `0047D770`.

## 2. Atribuição correta das chamadas diretas

| VA da CALL | Origem correta | Destino |
|---|---|---|
| 0047B646 | `envJogoBingo.Proc_1_0` | `modVBGuard.Proc_16_0_4D89D0` |
| 0047BA5F | `frmConfigGeralRodada.cboTipoRodada_UnknownEvent_10` | `modVBGuard.Proc_16_0_4D89D0` |
| 0047CACA | `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` | `RotinasSQL.Proc_3_1_4833F0` |
| 0047D14B | `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` | `modVBGuard.Proc_16_0_4D89D0` |
| 0047D527 | `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` | `modVBGuard.Proc_16_0_4D89D0` |

Os bytes e os destinos calculados das instruções `E8 rel32` permanecem válidos. A correção é a atribuição do chamador conforme os entrypoints reais.

## 3. Atribuição correta das strings

As cadeias UTF-16LE permanecem nos mesmos endereços; muda a atribuição dos consumidores:

- `00419314` = `cboTipoRodada_KeyPress`, referenciada em `0047BA3C` dentro de `frmConfigGeralRodada.cboTipoRodada`.
- `00419348` = `cmdAtualizar_Click`, referenciada em `0047D128` dentro de `frmConfigGeralRodada.cmdAtualizar`.
- `00419374` = `Update Rodada_Config  Set Vl_Cartela = `, referenciada em `0047BE67` dentro de `frmConfigGeralRodada.cmdAtualizar`.
- Os fragmentos de atribuição `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `TipoSerie`, `Qt_CartJogador`, `Fl_ValorPremioFixo`, `TipoRodada`, `Fl_HabilitarPreVenda` e `Dt_ProxTurno` são referenciados dentro da mesma janela de `cmdAtualizar`.
- As mensagens `Alterar Configuração para a Rodada que está em Venda` e `Alterar Configuração da Rodada` também são referenciadas dentro de `cmdAtualizar`.

A associação de `Data Source`, `Initial Catalog`, `User ID`, `Password` e `DataEnvironment_Initialize` a `envJogoBingo.Proc_1_0` permanece válida.

## 4. Fluxo estático corrigido

A cadeia demonstrável é:

1. `envJogoBingo.Proc_1_0` referencia nomes de propriedades de conexão e chama `modVBGuard.Proc_16_0` em `0047B646`.
2. `frmConfigGeralRodada.cboTipoRodada` referencia seu nome de evento e chama `modVBGuard.Proc_16_0` em `0047BA5F`.
3. `frmConfigGeralRodada.cmdAtualizar` referencia o prefixo SQL-like e os fragmentos de campos, chama `RotinasSQL.Proc_3_1` em `0047CACA` e chama `modVBGuard.Proc_16_0` em `0047D14B`.
4. `frmConfigGeralRodada.cmdFechar` chama `modVBGuard.Proc_16_0` em `0047D527`.

A chamada para `RotinasSQL.Proc_3_1` está, portanto, no procedimento de atualização do formulário, não em `envJogoBingo.Proc_1_1`. O texto `Update Rodada_Config` é evidência estática de um fragmento SQL-like; não comprova execução, parâmetros finais ou alteração no banco.

## 5. Distribuição global do padrão para modVBGuard.Proc_16_0

Foi feita varredura da região raw-backed de código para o padrão `E8 rel32` cujo destino calculado é `004D89D0`. O inventário decompilado contém 141 entradas de procedimento. A atribuição heurística de cada ocorrência ao entrypoint anterior mais próximo resultou em:
- 123 ocorrências de padrão E8;
- 123 entrypoints distintos associados;
- nenhuma entrada associada a mais de uma ocorrência;
- 18 procedimentos sem ocorrência atribuída.

Distribuição por objeto:

| Objeto | Procedimentos no inventário | Com ocorrência | Sem ocorrência |
|---|---:|---:|---:|
| frmSorteioRandomico | 49 | 48 | 1 |
| frmProgramacao | 19 | 18 | 1 |
| Rotinas | 18 | 18 | 0 |
| frmConfigGeralRodada | 12 | 11 | 1 |
| basSenhaMes | 7 | 7 | 0 |
| basRotinasBingo | 4 | 4 | 0 |
| frmSelecConfig | 5 | 4 | 1 |
| frmDtIniSorteio | 4 | 3 | 1 |
| RotinasSQL | 3 | 3 | 0 |
| frmSenhaMes | 3 | 2 | 1 |
| envJogoBingo | 2 | 1 | 1 |
| frmImgBola | 2 | 1 | 1 |
| qryBINGO | 1 | 1 | 0 |
| basCONST | 1 | 1 | 0 |
| basSORTEIO | 1 | 1 | 0 |
| frmFundo | 1 | 0 | 1 |
| modVBGuard | 3 | 0 | 3 |
| frmVBGuard | 6 | 0 | 6 |

Em 14 contextos amostrados, os bytes formam instruções coerentes e a chamada a `004D89D0` é seguida por `FF 15 C8 12 40 00` dentro dos 40 bytes seguintes. O padrão subsequente aparece 359 vezes no código; não é exclusivo das 123 chamadas ao helper.

Os deslocamentos das ocorrências em relação ao entrypoint associado variam de 132 a 13.261 bytes (mediana 1.662). Portanto, não se descreve o helper como uma chamada universal de prólogo. A atribuição global é heurística por entrypoint anterior e deve ser refinada com limites de instrução/procedimento quando necessário.

## 6. Limites e correções aplicadas

- As erratas foram acrescentadas às AUD-283, AUD-284 e AUD-288.
- A atribuição anterior dos fragmentos `Update Rodada_Config` a `envJogoBingo.Proc_1_1` está revogada.
- A atribuição anterior das chamadas em `0047BA5F`, `0047CACA`, `0047D14B` e `0047D527` a `envJogoBingo.Proc_1_1` está revogada.
- A estrutura `004016B8` continua carregada por `envJogoBingo.Proc_1_1`, mas sua lista de 15 destinos aponta para a janela de `frmConfigGeralRodada.cboTipoRodada`; não se atribui a lista ao corpo curto de `Proc_1_1`.
- O padrão global de 123 ocorrências não demonstra execução em runtime nem finalidade funcional do helper.

## 7. Próxima sequência prioritária

- Refinar os limites de procedimentos com instruções de retorno e prólogos/epílogos, especialmente onde os mapas auxiliares cruzam entrypoints.
- Analisar a chamada de `frmConfigGeralRodada.cmdAtualizar` a `RotinasSQL.Proc_3_1` com argumentos e valores de retorno, sem inferir execução SQL.
- Continuar a análise do helper `modVBGuard.Proc_16_0` e do slot `004012C8` sem decodificação especulativa.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — slot de limpeza resolvido (AUD-300)

O slot `004012C8` usado nos 40 bytes seguintes às 123 ocorrências candidatas de CALL a `004D89D0` é `MSVBVM60.DLL!__vbaFreeStrList`. A observação reforça que a sequência inclui limpeza de strings do runtime; não prova que `Proc_16_0` seja, por si só, uma rotina de limpeza.
