# AUD-305 — SQL estático de sorteio, jogadas e premiação em frmSorteioRandomico

**Data:** 2026-12-28
**Repositório:** `alexoaraujo/sorteio`
**Branch:** `docs/aud-242-form-descriptor-20261228`
**Binário:** `Sorteio/Sorteio.exe`, ref `main`
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`
**Inventário:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo

Continuação da AUD-304. Foram decodificadas as strings UTF-16LE na região `00421900–00422500`, pesquisadas referências DWORD absolutas e atribuídos os sites aos procedimentos de `frmSorteioRandomico`.

## 2. Proc_15_35 — jogadas e acumulado

Janela do procedimento: `004CD2C0` até o próximo entrypoint do inventário.

| String VA | Texto | Site de referência |
|---|---|---:|
| 00421940 | `INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem) ` | 004CD50A |
| 004219B8 | `SELECT ` | 004CD527 |
| 004219CC | `, Cd_Jogada, Ordem ` | 004CD569 |
| 004219F8 | `From Rodada_Jogadas ` | 004CD5A5 |
| 00421AA8 | `Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = ` | 004CD5CB |
| 00421B70 | `UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado ` | 004CD744 |
| 00421C0C | `FROM Rodada_Config, Rodadas ` | 004CD762 |
| 00421C4C | `WHERE Rodadas.ID_Rodada = ` | 004CD788 |

Os fragmentos de INSERT/SELECT e os fragmentos de UPDATE/FROM/WHERE são referenciados dentro do mesmo procedimento. A sequência é compatível com construção de comandos para inserir registros em `Rodada_Jogadas` e sincronizar `Rodada_Config.Vl_Acumulado` com `Rodadas.Vl_Acumulado`.

A subconsulta textual `Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = ...)` sugere filtragem de códigos de jogada já presentes, mas a query completa e os valores finais precisam ser reconstruídos a partir do fluxo de strings e argumentos.

## 3. Proc_15_37 — consulta de estado da rodada

| String VA | Texto | Site de referência |
|---|---|---:|
| 00421D98 | `Select StatusRodada From Rodadas Where ID_Rodada = ` | 004CFFD5 |

A string é referenciada por `frmSorteioRandomico.Proc_15_37_4CFD50`. Isso demonstra um fragmento SELECT sobre `StatusRodada` e `Rodadas`; não determina o valor retornado nem a condição de negócio aplicada.

## 4. Proc_15_40 — seleção de ganhadores e atualização de prêmios

| String VA | Texto | Site de referência |
|---|---|---:|
| 00421F70 | `select Jog.Cd_Jogador, Jog.Apelido, Jog.EMail, Jog.FormatoEMail, ` | 004D215F |
| 00422024 | `Gan.Cd_Jogada, Gan.Vl_Premio, EMail_FromName, EMail_FromAddress, EMail_RemoteHost ` | 004D2164 |
| 004220D0 | `From GanhadoresRodada Gan left join Jogador Jog on Jog.Cd_Jogador = Gan.Cd_Jogador left join CadFranquia on CadFranquia.Cd_Franquia = Jog.Cd_Franquia ` | 004D217B |
| 00421FF8 | `Where ID_Rodada = ` | 004D2192 |
| 00422204 | `UPDATE Jogador SET Premios = Premios + ` | 004D2587 |
| 00422258 | `Vl_Premio` | 004D2493 |
| 00422270 | ` WHERE Cd_Jogador = ` | 004D2615 |

Todos os sites pertencem a `frmSorteioRandomico.Proc_15_40_4D1D50`. O texto estático demonstra:
- seleção de código do jogador, apelido, e-mail e formato de e-mail;
- seleção de código de jogada, valor do prêmio e dados de remetente;
- junção entre `GanhadoresRodada`, `Jogador` e `CadFranquia`;
- fragmento de UPDATE que incrementa `Jogador.Premios` por `Vl_Premio`, filtrado por `Cd_Jogador`.

A atribuição é de strings ao mesmo procedimento; a execução e os parâmetros concretos não foram demonstrados.

## 5. Outros textos de fluxo no mesmo pool

| String VA | Texto | Procedimento |
|---|---|---|
| 00421A28 | `IniciarJogo` | `Proc_15_36_4CDC20` |
| 00421A44 | `Aguarde...Iniciando Jogo` | `Proc_15_36_4CDC20` |
| 00421A7C | `AchaJogoRodadaAtual` | `AchaJogoRodadaAtual(pID_Rodada)` |
| 00421D18 | `INICIAR RODADA` | `AchaJogoRodadaAtual(pID_Rodada)` |
| 00421D3C | `Descricao` | `AchaJogoRodadaAtual(pID_Rodada)` |
| 00421D54 | `Sem Jogo` | `AchaJogoRodadaAtual(pID_Rodada)` |
| 00421D6C | `VerRodadaJogoValido` | `Proc_15_37_4CFD50` |
| 00421E54 | `INFORMAR BOLA SORTEADA` | `Proc_15_37_4CFD50` |
| 00421E88 | `SortearBola` | `Proc_15_38_4D0750` |
| 00421EF8 | `SortearBolaOLD` | `Proc_15_39_4D1A90` |
| 00421F1C | `FinalizarRodada` | `Proc_15_40_4D1D50` |
| 00421F40 | `Rodada Finalizada !!!` | `Proc_15_40_4D1D50` |
| 004222A0 | `Pausa das Rodadas efetuada por: ` | `Proc_15_40_4D1D50` |
| 004222F8 | `hh:mm` | `Proc_15_40_4D1D50` |
| 00422308 | `MostraBilheteMaisAvancado` | `Proc_15_41_4D38A0` |
| 0042235C | `MostraCartelaMaisAvancadaOLD` | `Proc_15_42_4D3F70` |
| 0042239C | `Fl_RodadaEmAndamento` | `Proc_15_48_4D7D70` |
| 004223CC | `AchaQtJogadoresBaterLinhaBingo` | `Proc_15_43_4D4230` |
| 00422410 | `QtJogadoresLinha` | `Proc_15_43_4D4230` |
| 00422438 | ` para bater a Linha` | `Proc_15_43_4D4230` |
| 00422464 | `QtJogadoresBingo` | `Proc_15_43_4D4230` |
| 0042248C | ` para bater o Bingo` | `Proc_15_43_4D4230` |
| 004224B8 | `AtuInfoRodada` | `AtuInfoRodada()` |
| 004224D8 | `ProxSorteio` | `Proc_15_44_4D5EC0` |

## 6. Conclusões limitadas

1. `Proc_15_35` referencia fragmentos de INSERT/SELECT para `Rodada_Jogadas` e UPDATE para `Rodada_Config`.
2. `Proc_15_37` referencia consulta do campo `StatusRodada`.
3. `Proc_15_40` referencia seleção de dados de ganhadores e um UPDATE que incrementa `Jogador.Premios`.
4. Os textos sugerem fluxos de sorteio, apuração e premiação, mas a semântica final depende dos valores e do fluxo de chamadas.
5. A presença das strings não prova execução de SQL, transação, sucesso de atualização ou envio de e-mail.

## 7. Próxima sequência prioritária

- Rastrear `__vbaStrCat`/`__vbaStrMove` em `Proc_15_35` e `Proc_15_40` para reconstruir as strings finais.
- Identificar o consumidor que recebe cada BSTR/Variant montado.
- Correlacionar a seleção de ganhadores com os valores escritos em `Jogador.Premios`, sem executar o programa.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — execução ADO no código (AUD-307)

A análise de vtables ADO identificou:
- `Proc_15_35`: duas chamadas a `Connection15.Execute`, nos sites `004CD6B6` e `004CD858`, seguidas de `__vbaHresultCheckObj` em `004CD6DF` e `004CD881`. Os fragmentos de INSERT/SELECT para `Rodada_Jogadas` precedem a primeira; os fragmentos de UPDATE de `Rodada_Config.Vl_Acumulado` precedem a segunda.
- `Proc_15_40`: Recordset ADO para a consulta de ganhadores, seguido de `Connection15.Execute` e `Command15.Execute`; a coleção `Parameters` é acessada, um parâmetro é removido e `_Parameter.put_Value` é chamado antes da execução do Command. O texto SQL relacionado atualiza `Jogador.Premios`.

Isso comprova a presença de chamadas de execução ADO no código estático. Não comprova execução real, sucesso, commit ou persistência no banco.


## Addendum - ADO contract for sp_SORTEIO (AUD-915)

AUD-915 supplements the `SortearBola` reference in this audit. `Proc_15_38_4D0750` calls `qryBINGO.Proc_11_0_49EF10` at `004D13CF`; the binder configures `sp_SORTEIO` as `adCmdStoredProc` and defines seven parameters: three inputs (`ID_Rodada`, `BolaSorteada`, `Fl_Cancelar`) and four outputs (`Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela`, `FimRodada`). The four results are read from `Parameters.Item(...).Value`; the binder releases the Execute-returned object without reading Recordset fields. See `AUD-915-SP-SORTEIO-ADO-PARAMETER-ABI-20270101.md` for types, directions, sizes and ByRef caller mapping. The server-side procedure body remains unknown.
