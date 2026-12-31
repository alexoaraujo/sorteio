# AUD-769 — Reconciliação dos campos cmdProcessar com dbo.Programacao — 2026-12-30

## Objetivo

Correlacionar os onze nomes de campo atribuídos por `Recordset.Collect` em AUD-766/AUD-768 com o DDL versionado de `dbo.Programacao`, verificando tipos e colunas não preenchidas.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, blob `2cf9ff72a62d239b2d05789f531102617f755f49`.
- `decompiler/SQL/scripts/dbo.Programacao.Table.sql`, blob `b7443fe21218bfc213f328966a402d6133d816fe`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.

## Correspondência dos onze campos

| Campo Collect | Tipo SQL DDL | Nulo? | Origem no VB6 |
|---|---|---|---|
| `Data` | `smalldatetime` | Sim | `txtDt_Inicio + txtHr_Inicio` |
| `Vl_Cartela` | `money` | Sim | `txtVl_Cartela` |
| `Vl_Serie` | `money` | Sim | `txtVl_Serie` |
| `Vl_Linha` | `money` | Sim | `txtVl_Linha` |
| `Vl_Bingo` | `money` | Sim | `txtVl_Bingo` |
| `Qt_BolaMaxima` | `smallint` | Sim | `txtQt_BolaMaxima` |
| `TipoSerie` | `tinyint` | Sim | `cboTipoSerie` |
| `Qt_CartJogador` | `int` | Sim | `txtQt_CartJogador` |
| `TipoRodada` | `tinyint` | Não | `cboTipoRodada` |
| `Fl_HabilitarPreVenda` | `dbo.TP_FLAG` | Não | constante VB Boolean `True` (-1) |
| `Situacao` | `tinyint` | Sim | constante Integer zero |

Todos os onze nomes aparecem no DDL como colunas de `dbo.Programacao`. Esta correspondência confirma que o Recordset de `cmdProcessar` está preparando um novo registro compatível com a tabela Programacao, embora a instância/conexão não tenha sido executada.

## Colunas não atribuídas no ramo observado

| Coluna | DDL | Tratamento no DDL |
|---|---|---|
| `ID_Programacao` | int IDENTITY | Gerada pelo banco |
| `Cd_Rodada` | int NULL | Pode permanecer NULL neste ramo |
| `Vl_Acumulado` | money NULL | Não atribuída no bloco analisado |
| `Vl_SuperBingo` | money NULL | Não atribuída no bloco analisado |
| `Qt_BolaSupoerBingo` | smallint NULL | Não atribuída no bloco analisado |
| `Fl_HabilitarVendaAntecipada` | dbo.TP_FLAG NOT NULL | Default DDL 0 |
| `Fl_Estornada` | dbo.TP_FLAG NOT NULL | Default DDL 0 |

O DDL declara defaults 0 para `Fl_HabilitarVendaAntecipada` e `Fl_Estornada`. A auditoria não presume que esses defaults foram aplicados no runtime; apenas registra que o DDL prevê esses valores quando a coluna é omitida.

## Conclusão estática

A cadeia:
`cmdProcessar` → `Recordset.AddNew` → 11 `Collect` puts → `Recordset.Update`
corresponde aos nomes e tipos de colunas de `dbo.Programacao`.

A evidência é forte para a intenção de inserir uma programação com data inicial, valores de cartela/série/linha/bingo, limites e tipo de rodada, habilitação de pré-venda e situação inicial zero. Não comprova que o banco aceitou o registro, que os defaults foram aplicados, nem que a operação persistiu.

## Pendências

1. Resolver a conversão VB Boolean `-1` para o tipo definido `dbo.TP_FLAG`.
2. Rastrear os valores Variant dos controles numéricos e combos até seus tipos/coerções exatos.
3. Determinar se `Cd_Rodada` é preenchido em outro caminho ou permanece NULL neste ramo.
4. Seguir o ramo EOF falso para compreender atualização de registro já existente.
5. Verificar os efeitos de Update/Filter/Sort sem executar ADO nem SQL.

## Salvaguardas

Somente DDL versionado e export nativo foram comparados. Nenhum banco foi conectado, nenhum SQL foi executado e nenhum binário/COM/typelib foi carregado.
