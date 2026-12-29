# AUD-299 — Slots indiretos consumidores dos fragmentos SQL-like em cmdAtualizar

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação das AUD-295/AUD-297. A janela examinada é `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`, de `0047BCB0` até o próximo entrypoint `0047D3E0`. Para cada cadeia literal relevante, foi localizado o primeiro padrão `FF 15 imm32` subsequente e registrado o slot imediato.

## 2. Fragmentos de UPDATE e slots subsequentes

| Texto referenciado | VA da referência | Primeiro slot indireto | VA do CALL |
|---|---:|---:|---:|
| `Update Rodada_Config Set Vl_Cartela = ` | 0047BE67 | 00401268 | 0047BE83 |
| `Vl_Serie = ` | 0047BF2A | 00401084 | 0047BF2E |
| `Vl_Linha = ` | 0047C003 | 00401084 | 0047C007 |
| `Vl_Bingo = ` | 0047C0DC | 00401084 | 0047C0E0 |
| `Vl_Acumulado = ` | 0047C1B5 | 00401084 | 0047C1B9 |
| `Vl_SuperBingo = ` | 0047C28E | 00401084 | 0047C292 |
| `Qt_BolaMaxima = ` | 0047C33A | 00401084 | 0047C33E |
| `TipoSerie = ` | 0047C3F0 | 00401084 | 0047C3F4 |
| `Qt_CartJogador = ` | 0047C566 | 00401084 | 0047C56A |
| `Fl_ValorPremioFixo = ` | 0047C64D | 00401084 | 0047C651 |
| `TipoRodada = ` | 0047C782 | 00401084 | 0047C786 |
| `Fl_HabilitarPreVenda = ` | 0047C83E | 00401084 | 0047C842 |
| `Dt_ProxTurno = Null ` | 0047C95A | 00401084 | 0047C95E |
| `Dt_ProxTurno = '` | 0047C9E0 | 00401084 | 0047C9E4 |

No caso do prefixo `Update Rodada_Config`, o contexto contém também uma chamada subsequente por `[00401230]` em `0047BE89`. Nos contextos dos fragmentos de campo, aparecem chamadas subsequentes por `[00401358]` depois da chamada a `[00401084]`.

## 3. Formatação, mensagens e títulos

| Texto | VA da referência | Primeiro slot indireto | VA do CALL |
|---|---:|---:|---:|
| `dd/mm/yyyy` | 0047CA00 | 0040130C | 0047CA17 |
| espaço/separador | 0047CA39 | 0040130C | 0047CA67 |
| `hh:mm:ss` | 0047CA4D | 0040130C | 0047CA67 |
| sufixo de aspas | 0047CAD5 | 0040126C | 0047CAF8 |
| `CONFIGURAÇÃO DA RODADA` | 0047CC9E | 0040130C | 0047CCB5 |
| `Configuração atualizada !` | 0047CCC1 | 0040130C | 0047CCD8 |
| `Alterar Configuração da Rodada` | 0047CE98 | 0040130C | 0047CEAF |
| `Alterar Configuração para a Rodada que está em Venda` | 0047CEBB | 0040130C | 0047CED2 |

## 4. Relação com RotinasSQL.Proc_3_1

Depois da sequência de montagem textual, `cmdAtualizar` chama `RotinasSQL.Proc_3_1` em `0047CACA`. Conforme AUD-297, o único argumento explícito é o endereço de uma estrutura local; `Proc_3_1` grava quatro DWORDs nessa estrutura.

Assim, a evidência atual mostra dois fluxos coexistentes dentro de `cmdAtualizar`:
- cadeias SQL-like e de formatação encaminhadas a slots indiretos;
- uma chamada direta a `RotinasSQL.Proc_3_1` que recebe um ponteiro para estrutura de saída.

Não foi demonstrado que o texto SQL-like seja o argumento de `Proc_3_1`, nem que qualquer dos slots identificados execute o UPDATE.

## 5. Limites

1. Os slots são destinos imediatos de chamadas indiretas e permanecem sem resolução.
2. A associação de um texto a um slot subsequente é estrutural; não prova a semântica do slot nem que ele consuma apenas aquela string.
3. A presença de `Update Rodada_Config Set ...` demonstra SQL-like text estático, não execução.
4. Não foram inferidos tipos, valores finais, parâmetros, transação ou esquema real da tabela.
5. Não houve acesso ao banco nem DML.

## 6. Próxima sequência prioritária

- Acompanhar os resultados de `00401084`, `00401358`, `00401268`, `00401230`, `0040130C` e `0040126C` em seus contextos de chamador.
- Verificar se o texto completo é materializado em um BSTR/VARIANT local e localizar o consumidor final.
- Correlacionar a estrutura de saída de `Proc_3_1` com os slots posteriores, sem inferir execução SQL.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — semântica dos slots consumidores (AUD-300)

Os slots identificados na janela de `cmdAtualizar` são helpers VB6:
- `00401268` = `__vbaStrVarVal`;
- `00401084` = `__vbaStrCat`;
- `00401358` = `__vbaStrMove`;
- `0040130C` = `__vbaVarDup`;
- `0040126C` = `__vbaVarCat`;
- `00401230` = ordinal `#712`.

A concatenação dos fragmentos de campos por `__vbaStrCat` confirma montagem de strings SQL-like em memória. O slot `#712` permanece identificado apenas por ordinal. A chamada a `RotinasSQL.Proc_3_1` continua passando um ponteiro para estrutura de saída, não o endereço direto do texto SQL.
