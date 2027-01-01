# AUD-957 - Mapa de callsites DSX para procedimentos chamadores

Data: 2027-01-01
Status: confirmado por mapeamento estatico dos 32 callsites identificados no AUD-955.

## 1. Resultado

Os 32 callsites nativos do crosswalk AUD-955 foram associados ao procedimento VB/Ghidra mais proximo no listing: 11 `CommDispId` e 21 `RsDispId`, distribuidos por seis procedimentos. A funcao `AchaJogoRodadaAtual` concentra 18/32 (56,25%) dos callsites.

| Listing | Procedimento chamador | Call sites | Comandos DSX |
|---|---|---:|---|
| `frmSorteioRandomico.frm` | `Public Sub AtuInfoRodada()` (VA `004D4E40`) | 3 | `qryNRodadaAtual`, `sp_AtuConfigRodadaEmVenda` |
| `frmSorteioRandomico.frm` | `Proc_15_23_4BF5E0` (VA `004BF5E0`) | 4 | `qryBuscaValoresRodada`, `qryCartelasRodada` |
| `frmSorteioRandomico.frm` | `Proc_15_43_4D4230` (VA `004D4230`) | 4 | `qryJogadoresBaterBingo`, `qryJogadoresBaterLinha` |
| `frmSorteioRandomico.frm` | `Proc_15_19_4BA3C0` (VA `004BA3C0`) | 1 | `sp_IniciarVenda` |
| `frmConfigGeralRodada.frm` | `Private Sub Form_Activate()` (VA `0047D770`) | 2 | `qryCadConfigGeralRodada` |
| `frmSorteioRandomico.frm` | `Public Function AchaJogoRodadaAtual(pID_Rodada)` (VA `004CE2B0`) | 18 | `qryAtuJogoRodadaAtual`, `qryBuscaCadJogada`, `qryBuscaJogoRodada` |

## 2. Fluxo central de sorteio

`AchaJogoRodadaAtual(pID_Rodada)` contem os tres comandos relacionados ao avancamento/atualizacao da jogada:

- `qryBuscaJogoRodada`: `CommDispId 0x4D6`; `RsDispId 0x583` em 10 callsites.
- `qryBuscaCadJogada`: `CommDispId 0x4DC`; `RsDispId 0x4E1` em 5 callsites.
- `qryAtuJogoRodadaAtual`: `CommDispId 0x4F1`; sem `RsDispId` identificado no census.

Isto reforca o crosswalk funcional ja documentado em AUD-924/925/927/928: a consulta da jogada da rodada, a consulta do cadastro da jogada e a atualizacao de `Fl_Jogou` estao concentradas na mesma funcao nativa. O SQL DSX conhecido para `qryBuscaJogoRodada` filtra `ID_Rodada` e `Fl_Jogou=0`, ordena por `Ordem`; a funcao tambem trata `Cd_Jogada=255` como sentinel terminal. Estes pontos continuam estaticos e nao demonstram a ordem real de execucao no banco.

## 3. Outros contextos chamadores

- `AtuInfoRodada` combina a consulta `qryNRodadaAtual` com o comando `sp_AtuConfigRodadaEmVenda`.
- `Proc_15_23_4BF5E0` agrupa `qryCartelasRodada` e `qryBuscaValoresRodada`.
- `Proc_15_43_4D4230` agrupa as consultas de jogadores que bateram linha e bingo.
- `Proc_15_19_4BA3C0` chama `sp_IniciarVenda`; AUD-929 relaciona este procedimento a um alias candidato `IniciaRodada`, sem provar que seja o nome original do procedimento.
- `Form_Activate` de `frmConfigGeralRodada.frm` chama `qryCadConfigGeralRodada`.

## 4. Metodologia e limites

- Cada callsite do CSV AUD-955 foi associado ao header `Sub`/`Function` mais proximo anterior no mesmo listing.
- Os nomes `Proc_15_*` sao rotulos de procedimento do listing Ghidra; nao sao nomes de origem VB6 recuperados.
- Os enderecos e linhas dependem da versao dos listings analisados.
- O mapa nao prova que todos os comandos DSX sejam chamados; a ausencia de callsite literal nao prova ausencia de uso dinamico.
- Nao houve execucao do aplicativo, COM ou banco de dados.

## 5. Artefato

`AUD-957-DATAENV-CALLSITE-PROCEDURE-MAP-20270101.csv` contem os 32 callsites com arquivo, VA, linha do listing, header chamador e nome DSX.

AUD-959 aprofundou `AchaJogoRodadaAtual`, identificando os argumentos dos tres comandos DSX e mapeando as interfaces Recordset/Fields/Field. Proxima prioridade: resolver o IID auxiliar `{33AD4ED9-6699-11CF-B70C-00AA0060D393}` e os slots `arg_8+0x310/+0x334`, depois rastrear o chamador `AtuInfoRodada`. Para os binders dinamicos `sp_NovaRodada` e `sp_AtuInfoRodada_Config`, usar o mapa receiver-aware AUD-958; nao reutilizar a semantica de slots por offset sem IID.
