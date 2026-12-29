# AUD-323 — Proc_15_19: sequência de inicialização, reinício de venda e atualização da programação

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Procedimento:** `frmSorteioRandomico.Proc_15_19_4BA3C0`.

## 1. Chamadas diretas do procedimento

A varredura de CALL rel32 identificou:

| CALL site | Destino | Papel confirmado |
|---|---|---|
| 004BAC0E | `Rotinas.Proc_14_12_4AC310` | SELECT da última rodada: `Top 1 ... From Rodadas Order By ID_Rodada Desc` |
| 004BBB07 | `Rotinas.Proc_14_14_4ADD10` | helper que referencia `StrZero`; sem operação SQL identificada |
| 004BBBD0 | `basRotinasBingo.Proc_5_2_4872C0` | helper sem strings nominais identificadas nesta análise |
| 004BBF3B | `Rotinas.Proc_14_10_4AAF50` | stored procedure `sp_RestartaVendaRodada`, parâmetro `ID_Rodada` |
| 004BC36C | `Rotinas.Proc_14_1_4A3230` | SQL textual `UPDATE Programacao SET Situacao = ? WHERE Data = ?`, com `Situacao=1` (`adTinyInt`) |
| 004BC591 | `modVBGuard.Proc_16_0_4D89D0` | guarda/tratamento de erro com contexto `IniciaRodada` |

## 2. Strings de estado e interface

A rotina referencia:
- `Aguarde... Inicializando rodada`;
- `Inicializando Rodada...`;
- `Falha na inicialização.`;
- `Falha na inicialização da rodada.`;
- `Venda de Bilhetes Iniciada !!!`;
- `Rodada `;
- ` - Aguardando p/início do sorteio`;
- `Próx `;
- campos `Cd_Rodada`, `ID_Programacao`, `Dt`, `ID_Rodada`.

A string `IniciaRodada` é passada ao helper `modVBGuard.Proc_16_0` como contexto. Não foi encontrada configuração `CommandText=IniciaRodada` nem chamada ADO direta a essa string dentro de `Proc_15_19`.

## 3. Sequência funcional demonstrada

A cadeia estática comprova que o procedimento:
1. consulta a última rodada cadastrada;
2. executa helpers auxiliares;
3. chama `sp_RestartaVendaRodada` por meio de `Proc_14_10`;
4. chama o wrapper de atualização da situação da programação (`Proc_14_1`) com `Situacao=1` para a data passada pelo campo do objeto em `+0x44`;
5. contém mensagens de inicialização, falha, início da venda e espera pelo início do sorteio.

A rotina `Proc_14_1` está configurada como `adCmdText`, com o UPDATE de `Programacao`; a string `sp_AtualizaSituacaoProgramacao` associada a essa rotina é contexto de guarda/erro, não CommandText confirmado (AUD-315/316).

## 4. ADO local e delegação

Dentro de `Proc_15_19`, o inventário de interfaces ADO identificou chamadas `Recordset15.get_Fields` e `Fields15.get_Item`; não foram identificados `Command15` ou `Connection15` locais nessa rotina. As operações de escrita/estado são delegadas aos wrappers `Proc_14_10` e `Proc_14_1`.

## 5. Limites

- A cadeia é estática; não prova execução em runtime.
- O corpo de `sp_RestartaVendaRodada` não está no executável.
- O helper `basRotinasBingo.Proc_5_2` ainda não tem semântica confirmada.
- O vínculo com o handler específico `cmdPlay_Click` não foi provado por CALL direto; a relação é funcional/nominal, não uma associação de endereço demonstrada.
- Não se infere atomicidade entre a stored procedure e o UPDATE de `Programacao`.

## 6. Próxima sequência prioritária

- Rastrear o fluxo de decisão de `cmdPlay_Click` para `Proc_15_19` por meio da tabela de eventos/dispatch.
- Identificar os valores de `Situacao` e `Data` passados a `Proc_14_1`.
- Examinar o helper `basRotinasBingo.Proc_5_2` e os campos do Recordset lidos no procedimento.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
