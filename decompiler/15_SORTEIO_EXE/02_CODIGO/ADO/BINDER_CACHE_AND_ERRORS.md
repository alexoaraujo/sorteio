# Binders ADO — cache, execução e erros

A tabela foi refeita a partir do cruzamento de IID + slot, e não pela simples presença de `call [vtable+44]`. Isto separa corretamente `ADODB.Command15.Execute` de `VBA._ErrObject.Raise`, que também usa o slot +44 mas pertence a outra interface.

Fonte completa: [COMANDOS_ADO.csv](../../03_CONTRATOS/COMANDOS_ADO.csv), [PARAMETROS_ADO.csv](../../03_CONTRATOS/PARAMETROS_ADO.csv), [COM_VTABLE_CALLS_TIMERS_ADO.csv](../../03_CONTRATOS/COM_VTABLE_CALLS_TIMERS_ADO.csv).

| VA / Binder | CommandText | Parâmetros | Command.Execute | Err.Raise | Observação de cache |
|---|---|---:|---|---|---|
| `0049EF10` sp_SORTEIO | `sp_SORTEIO` | 7 | 49FC95<br>4A08EB | 4A10CA | Confirmado: Execute 0049FC95 no ramo de criacao e 004A08EB no ramo de reutilizacao; convergem no readback 004A095E. |
| `004A11E0` sp_NovaRodada | `sp_NovaRodada` | 2 | 4A1AE8 | 4A1CCC | Command e parametros observados; cache/ramo comum nao conclusivo. |
| `004A1DE0` Dt_Servidor | `Select getDate() as Dt_Atual` | 0 | — | 4A24D0 | Caminho Recordset/Connection, sem cache Command identificado. |
| `004A25E0` rsPausa | `Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa From Rodadas_...` | 1 | — | 4A30FE | Command e parametros observados; cache/ramo comum nao conclusivo. |
| `004A3230` sp_AtualizaSituacaoProgramacao | `UPDATE Programacao SET Situacao = ? WHERE Data = ?` | 2 | 4A37C3<br>4A3BEA | 4A3DCE | Dois call sites Command.Execute; provavel ramificacao criar/reutilizar, mas offset de cache ainda nao confirmado. |
| `004A3EE0` sp_FinalizaRodada | `sp_FinalizaRodada` | 1 | 4A42EB<br>4A4569 | 4A474D | Confirmado: cache no membro +38 do objeto 004DC138; ramos exclusivos em 004A3F46/004A4363; Execute 004A42EB/004A4569. |
| `004A4860` sp_AtuInfoRodada_Config | `sp_AtuInfoRodada_Config` | 3 | 4A4FA6<br>4A5591 | 4A5C1E | Dois call sites Command.Execute; provavel ramificacao criar/reutilizar, mas offset de cache ainda nao confirmado. |
| `004A5D70` sp_CompraCartelas | `sp_EfetivaCompraCartelas` | 4 | 4A6655<br>4A6E5E | 4A7048 | Dois call sites Command.Execute; provavel ramificacao criar/reutilizar, mas offset de cache ainda nao confirmado. |
| `004A7190` rsAcompProgramacao | `Select Top 8 ID_Programacao, Convert(varchar(10), Data, 103) + ' ' + ...` | 0 | — | 4A7A5D | Caminho Recordset/Connection, sem cache Command identificado. |
| `004A7BA0` VerStatusRodada | `Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as Stat...` | 1 | — | 4A8AF8 | Command e parametros observados; cache/ramo comum nao conclusivo. |
| `004A8C20` rsQtJogadorRodada | `Select Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jo...` | 0 | — | 4A9402 | Caminho Recordset/Connection, sem cache Command identificado. |
| `004A9530` sp_AtuStatusRodada | `Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rod...` | 3 | 4A9CA4<br>4AA270 | 4AA454 | Dois call sites Command.Execute; provavel ramificacao criar/reutilizar, mas offset de cache ainda nao confirmado. |
| `004AA570` sp_InterrompeRodada | `sp_InterrompeRodada` | 1 | 4AA9D4<br>4AAC51 | 4AAE35 | Dois call sites Command.Execute; provavel ramificacao criar/reutilizar, mas offset de cache ainda nao confirmado. |
| `004AAF50` sp_RestartaVendaRodada | `sp_RestartaVendaRodada` | 1 | 4AB3B4<br>4AB631 | 4AB815 | Dois call sites Command.Execute; provavel ramificacao criar/reutilizar, mas offset de cache ainda nao confirmado. |
| `004AB930` sp_AtuTempoRodada | `sp_AtuTempoRodada` | 1 | 4ABD94<br>4AC011 | 4AC1F5 | Dois call sites Command.Execute; provavel ramificacao criar/reutilizar, mas offset de cache ainda nao confirmado. |
| `004AC310` rsInfoRodadaAtual | `Select Top 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada,  StatusR...` | 0 | — | 4ACB16 | Caminho Recordset/Connection, sem cache Command identificado. |

## Leitura correta dos caminhos

- `sp_SORTEIO` (0049EF10): os dois Execute são ramos distintos: 0049FC95 cria/configura o Command; 004A08EB reutiliza o Command. Ambos convergem no readback comum em 004A095E. Quatro outputs são copiados de volta aos argumentos do chamador.
- `sp_FinalizaRodada` (004A3EE0): cache confirmado no membro +38 do objeto 004DC138. 004A3F46/004A4363 separam criação e reutilização; Execute em 004A42EB/004A4569.
- `sp_AtuInfoRodada_Config` e demais comandos com dois call sites Execute têm padrão compatível com criação/reutilização; até que o campo de cache seja rastreado em cada corpo, o CSV os mantém como prováveis, não confirmados.
- `Dt_Servidor`, `rsPausa`, `VerStatusRodada`, `rsQtJogadorRodada` e `rsInfoRodadaAtual` seguem caminhos Recordset.Open, sem Command.Execute.
- `sp_AtualizaSituacaoProgramacao` usa CommandType=1 e SQL UPDATE; não é stored procedure.
- `sp_CompraCartelas` configura CommandText `sp_EfetivaCompraCartelas`, embora o contexto do binder seja `sp_CompraCartelas`.

## Tratamento de erros

O IID `A4C466B8-499F-101B-BB78-00AA00383CBB` identifica `VBA._ErrObject`:
- +1C = `Err.Number`;
- +44 = `Err.Raise` com o número do erro e quatro argumentos opcionais Missing.
- 004D89D0 é o decisor comum ainda não recuperado. O retorno 3 reemite o erro; 4 executa `__vbaResume(-2)`; 5 executa `__vbaResume(-1)`.

O número de call sites de Command.Execute nesta matriz foi calculado somente para IID ADODB.Command15, slot +44. A contagem não inclui Err.Raise, Connection.Execute ou Recordset.Open.
