# AUD-315 — Mapa SQL e stored procedures em Rotinas.Proc_14_0–Proc_14_12

**Data:** 2026-12-28
**Repositório:** `alexoaraujo/sorteio`
**Branch:** `docs/aud-242-form-descriptor-20261228`
**Binário:** `Sorteio/Sorteio.exe`, ref `main`
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`
**Escopo:** rotinas `Rotinas.Proc_14_0` a `Rotinas.Proc_14_12`.

## 1. Resumo

As rotinas `Proc_14_0–Proc_14_12` formam uma camada de acesso a dados para programação, rodadas, vendas e cartelas. A análise recuperou SQL textual, nomes de stored procedures, parâmetros e a distribuição de chamadas ADO. Os corpos internos das stored procedures não estão no executável e não foram inferidos.

## 2. Mapa por procedimento

| Procedimento | SQL / stored procedure recuperada | Parâmetros ou campos relacionados |
|---|---|---|
| `Proc_14_0` (`004A25E0`) | `Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa From Rodadas_Pausadas left join Usuarios on Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa Where ID_Rodada = ?` | `ID_Rodada`; Recordset nomeado `rsPausa` |
| `Proc_14_1` (`004A3230`) | `UPDATE Programacao SET Situacao = ? WHERE Data = ?`; string `sp_AtualizaSituacaoProgramacao` aparece no contexto de guarda/erro, não como CommandText confirmado | `Situacao`, `Data` |
| `Proc_14_2` (`004A3EE0`) | `sp_FinalizaRodada` | `ID_Rodada` |
| `Proc_14_3` (`004A4860`) | `sp_AtuInfoRodada_Config` (referenciada em dois pontos) | `Cd_Rodada`, `Data`, `ID_Programacao`, `Id_Programacao` |
| `Proc_14_4` (`004A5D70`) | CommandText confirmado: `sp_EfetivaCompraCartelas`; `sp_CompraCartelas` aparece no contexto de guarda/erro | `Cd_Jogador`, `Qt`, `Fl_VendaAntecipada`, `Fl_ProcessandoPreReserva` |
| `Proc_14_5` (`004A7190`) | SELECT TOP 8 de `Programacao`, com joins em `DescTipoRodada` e `DescSituacaoProgramacao`, filtro de data futura e ordenação por `Data` | `ID_Programacao`, `Data`, `TipoRodada`, `Cd_Rodada`, `Vl_Linha`, `Vl_Bingo`, flags de venda e `Situacao` |
| `Proc_14_6` (`004A7BA0`) | `Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada, getDate() as Dt` | `ID_Rodada`; saída `StatusRodada`, `Dt` |
| `Proc_14_7` (`004A8C20`) | `Select Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jogador is Null` | contagem distinta de `Cd_Jogador`; Recordset `rsQtJogadorRodada` |
| `Proc_14_8` (`004A9530`) | `Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?`; string `sp_AtuStatusRodada` aparece no contexto de guarda/erro, não como CommandText confirmado | `StatusRodada`, `Fl_Interrompida`, `ID_Rodada` |
| `Proc_14_9` (`004AA570`) | `sp_InterrompeRodada` | `ID_Rodada` |
| `Proc_14_10` (`004AAF50`) | `sp_RestartaVendaRodada` | `ID_Rodada` |
| `Proc_14_11` (`004AB930`) | `sp_AtuTempoRodada` | `ID_Rodada` |
| `Proc_14_12` (`004AC310`) | `Select Top 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada, StatusRodada, Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda From Rodadas Order By ID_Rodada Desc` | Recordset `rsInfoRodadaAtual` |

## 3. Consultas textuais recuperadas

### Programação futura — Proc_14_5

O SELECT é montado com estes fragmentos:
- `Select Top 8 ID_Programacao, Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) as Dt,`
- `TpRodada.Descricao As TipoRodada, Cd_Rodada, Vl_Linha, Vl_Bingo, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada,`
- `Situacao, StProgramacao.Descricao as DescSituacao`
- `From Programacao Prog left join DescTipoRodada TpRodada on TpRodada.Cd_TipoRodada = TipoRodada`
- `left join DescSituacaoProgramacao StProgramacao on StProgramacao.Cd_SituacaoProgramacao = Situacao`
- `Where Data > getDate() and Situacao <> 2`
- `Order BY Data`

O código empilha o inteiro `2`, converte-o para string e concatena ao fragmento. O filtro efetivo recuperado é `Situacao <> 2`.

### Estado da rodada — Proc_14_6

```sql
SELECT
  (SELECT StatusRodada FROM Rodadas WHERE ID_Rodada = ?) AS StatusRodada,
  getDate() AS Dt
```

### Contagem de jogadores — Proc_14_7

```sql
SELECT Count(Distinct Cd_Jogador) AS Qt
FROM Cartelas
WHERE Not Cd_Jogador is Null
```

### Atualização do estado — Proc_14_8

```sql
UPDATE Rodadas
SET StatusRodada = ?, Fl_Interrompida = ?
WHERE ID_Rodada = ?
```

### Rodada mais recente — Proc_14_12

```sql
SELECT Top 1
  ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada, StatusRodada,
  Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda
FROM Rodadas
ORDER BY ID_Rodada DESC
```

## 4. Stored procedures encontradas

As seguintes stored procedures estão confirmadas por `Command15.put_CommandText` combinado com `CommandType=adCmdStoredProc`:

- `Proc_14_2`: `sp_FinalizaRodada`;
- `Proc_14_3`: `sp_AtuInfoRodada_Config`;
- `Proc_14_4`: `sp_EfetivaCompraCartelas`;
- `Proc_14_9`: `sp_InterrompeRodada`;
- `Proc_14_10`: `sp_RestartaVendaRodada`;
- `Proc_14_11`: `sp_AtuTempoRodada`.

As strings `sp_AtualizaSituacaoProgramacao` (Proc_14_1), `sp_CompraCartelas` (Proc_14_4) e `sp_AtuStatusRodada` (Proc_14_8) são usadas em contexto/guarda de erro e não foram confirmadas como CommandText executado. Para `Proc_14_1` e `Proc_14_8`, o CommandText comprovado é SQL textual e o CommandType é `adCmdText`; para `Proc_14_4`, o CommandText comprovado é `sp_EfetivaCompraCartelas` com `adCmdStoredProc`.

A nomenclatura das procedures confirmadas sugere operações de finalização/estado/tempo da rodada e efetivação de cartelas. Isso descreve a intenção nominal, não a lógica interna ou o efeito real no banco. As definições SQL dessas stored procedures precisam ser obtidas do banco/esquema correspondente para auditoria completa.





### Errata de Proc_14_4 (AUD-317)

A análise detalhada da vtable mostra `Proc_14_4` configurando `CommandType=adCmdStoredProc` e `CommandText=sp_EfetivaCompraCartelas`. A string `sp_CompraCartelas` é passada ao caminho `modVBGuard.Proc_16_0` como contexto/guarda de erro; não há segunda chamada `Command15.put_CommandText` para essa string no procedimento. Portanto, `sp_CompraCartelas` não fica confirmada como procedure executada por `Proc_14_4`.

### Distinção por CommandType (AUD-316)

A propriedade `CommandType` esclarece a forma de execução:
- Confirmado como `adCmdStoredProc` (4): `Proc_14_2` / `sp_FinalizaRodada`, `Proc_14_3` / `sp_AtuInfoRodada_Config`, `Proc_14_4` / `sp_CompraCartelas` e `sp_EfetivaCompraCartelas`, `Proc_14_9` / `sp_InterrompeRodada`, `Proc_14_10` / `sp_RestartaVendaRodada`, `Proc_14_11` / `sp_AtuTempoRodada`.
- Configurado como `adCmdText` (1): `Proc_14_1` e `Proc_14_8), embora contenham strings com nomes `sp_AtualizaSituacaoProgramacao` e `sp_AtuStatusRodada`. Para estes dois casos, o nome isolado não prova execução com `adCmdStoredProc`; pode integrar texto SQL/execução textual.

## 5. Relação com o inventário ADO

- `Proc_14_1`, `Proc_14_2`, `Proc_14_3`, `Proc_14_4`, `Proc_14_8`, `Proc_14_9`, `Proc_14_10` e `Proc_14_11` contêm chamadas `Command15.Execute` (AUD-311).
- `Proc_14_0` e `Proc_14_6` usam Command/Parameters, mas não apresentam `Command15.Execute` no ponto de execução mapeado; a leitura é feita por fluxo de Recordset.
- `Proc_14_5`, `Proc_14_7` e `Proc_14_12` são consultas de leitura com Recordset.
- A contagem de criação/append de parâmetros por rotina está no AUD-312.

## 6. Pontos prioritários para a próxima etapa

1. Recuperar os tipos/direções e valores dos parâmetros de cada stored procedure.
2. Obter as definições SQL de `sp_CompraCartelas`, `sp_EfetivaCompraCartelas`, `sp_FinalizaRodada` e demais procedures no esquema correspondente.
3. Confirmar o valor excluído em `Proc_14_5` (`Situacao <> ?`/constante).
4. Relacionar as rotinas de estado com os estados enumerados no banco, sem inferir equivalência apenas pelo nome.
5. Correlacionar `Proc_14_3` e `Proc_14_12` com os dados de configuração/rodada já mapeados em outras auditorias.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


### Parameter ABI supplement - sp_FinalizaRodada (AUD-914)

For VA `004A3EE0` (`sp_FinalizaRodada`), AUD-914 resolves the `ID_Rodada` parameter omitted from this inventory's type/direction columns: `adInteger` (DataTypeEnum 3), `adParamInput` (direction 1), size 4, value supplied as `VT_I4` from the caller's DWORD at `Me+0x70`. The binder caches the `ADODB.Command` at `[004DC138+0x38]`, reuses its `ID_Rodada` parameter on subsequent calls, and executes through Command vtable `+0x44`. The decompiled source calls this VA `Proc_11_5_4A3EE0`; this inventory's `Proc_14_2` label is a numbering difference. See `AUD-914-SP-FINALIZARRODADA-ADO-PARAMETER-ABI-20270101.md`.


### Parameter ABI supplement - sp_InterrompeRodada (AUD-918)

VA `004AA570` (`qryBINGO.Proc_11_12_4AA570`) configura `sp_InterrompeRodada` com um ?nico par?metro `ID_Rodada`: ADO `adInteger` (3), `adParamInput` (1), size 4, valor `VT_I4` lido do DWORD em `[arg_8]`. O chamador `Proc_15_18_4B0730` passa `Me+0x70` em `004B0D9A`. Ver AUD-918 para o command cache, connection cache e execu??o.


### Parameter ABI supplement - Programacao status SQL update (AUD-919)

VA `004A3230` (`qryBINGO.Proc_11_4_4A3230`; `Proc_14_1` in this inventory) is `adCmdText`, not a stored procedure. It binds `Situacao` as `adTinyInt` (16), Input, size 0, `VT_I2`; and `Data` as `adDate` (7), Input, size 0, `VT_DATE`. In `CancelarRodada`, the caller supplies `Situacao=6` and a Date Variant selected from form fields. The error-context string `sp_AtualizaSituacaoProgramacao` is not the executed CommandText. See AUD-919.


### Parameter ABI supplement - sp_AtuTempoRodada / sp_RestartaVendaRodada (AUD-920)

Both stored-procedure binders accept one `ID_Rodada` input parameter: `adInteger` (3), `adParamInput` (1), size 4, `VT_I4` from the caller's `Me+0x70`. `sp_AtuTempoRodada` is bound at `004AB930` and called by `tmrIniSorteio_Timer` at `004B9AE4`; `sp_RestartaVendaRodada` is bound at `004AAF50` and called by `Proc_15_19_4BA3C0` at `004BBF3B` only when `arg_C != 0`. See AUD-920 for distinct command-cache fields and execution sites.
