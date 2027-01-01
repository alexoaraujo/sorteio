# AUD-959 - AchaJogoRodadaAtual: fluxo DSX e interfaces ADO Recordset/Fields

Data: 2027-01-01
Status: confirmado estaticamente para a ordem dos callsites, os IIDs ADO e os membros TypeLib listados; a finalidade de interfaces nao registradas permanece aberta.

## 1. Escopo e evidencia

Procedimento `Public Function AchaJogoRodadaAtual(pID_Rodada)`, VA `004CE2B0`, no listing `frmSorteioRandomico.frm`, linhas 11154-12858. O procedimento possui 18 callsites DataEnvironment mapeados no AUD-957 (10 `RsDispId 0x583`, 5 `RsDispId 0x4E1`, 3 `CommDispId`) e 39 chamadas de vtable no intervalo.

A interpretacao das vtables usa a TypeLib ADO 6.1 e o mapa de IIDs confirmado em AUD-958. O executavel referencia as interfaces legadas abaixo; o nome da interface foi obtido da TypeLib e o IID do proprio binario.

## 2. Ordem dos comandos DSX e argumentos

A ordem estatica no corpo da funcao e:

| Ordem | VA | DSX command | Dispatch ID | Argumentos observados |
|---:|---:|---|---:|---|
| 1 | `004CE529` | `qryBuscaJogoRodada` | `CommDispId 0x4D6` | 1 argumento: `pID_Rodada`/`ID_Rodada`, `VT_BYREF|VT_I4` |
| 2 | `004CEBA8` | `qryAtuJogoRodadaAtual` | `CommDispId 0x4F1` | 2 argumentos: `ID_Rodada` (`VT_BYREF|VT_I4`) e `Cd_Jogada` (`VT_I4`) |
| 3 | `004CF377` | `qryBuscaCadJogada` | `CommDispId 0x4DC` | 1 argumento: `Cd_Jogada`/`pCd_Jogada`, `VT_I4` |

Os tipos Variant e o numero de argumentos foram lidos da construcao de stack/VARIANT imediatamente antes de cada `__vbaLateIdCall`. Os nomes de parametros DSX sao cruzados com AUD-924/925/927/928.

## 3. Preparacao e leitura dos recordsets

Antes de executar `qryBuscaJogoRodada`, o codigo obtem o recordset (`RsDispId 0x583` em `004CE373`), le `Recordset.State` (`004CE3BA`) e, quando o estado e diferente de zero, obtem novamente o objeto (`004CE445`) e chama `Recordset.Close` (`004CE485`). Depois executa o comando em `004CE529`.

A mesma preparacao ocorre para `qryBuscaCadJogada`: `RsDispId 0x4E1` em `004CF031`, `Recordset.State` em `004CF078`, novo getter em `004CF103` e `Recordset.Close` em `004CF143`; depois executa o comando em `004CF377`.

Depois de `qryBuscaJogoRodada`, o codigo le `BOF` (`004CE593`) e `EOF` (`004CE622`) e testa a condicao conjunta antes de processar os campos. O padrao e compativel com verificacao de recordset vazio. O segundo recordset tambem consulta `BOF` (`004CF5D5`) e `EOF` (`004CF664`).

## 4. Mapeamento receiver-aware das vtables ADO

| IID | Interface | Slot | Membro | Call sites principais |
|---|---|---:|---|---|
| `{0000050E-0000-0010-8000-00AA006D2EA4}` | `Recordset15_Deprecated` | `+0xDC` | `State PROPERTYGET` | `004CE3BA`, `004CF078` |
| mesmo | `Recordset15_Deprecated` | `+0x80` | `Close` | `004CE485`, `004CF143` |
| mesmo | `Recordset15_Deprecated` | `+0x34` | `BOF PROPERTYGET` | `004CE593`, `004CF5D5` |
| mesmo | `Recordset15_Deprecated` | `+0x50` | `EOF PROPERTYGET` | `004CE622`, `004CF664` |
| mesmo | `Recordset15_Deprecated` | `+0x54` | `Fields PROPERTYGET` | 7 callsites |
| `{00000506-0000-0010-8000-00AA006D2EA4}` | `Fields15_Deprecated` | `+0x28` | `Item PROPERTYGET` | 7 callsites |
| `{0000054C-0000-0010-8000-00AA006D2EA4}` | `Field20_Deprecated` | `+0x34` | `Value PROPERTYGET` | 5 callsites |
| `{33AD4ED9-6699-11CF-B70C-00AA0060D393}` | `VB6._Label` | `+0x54` | `Caption PROPERTYPUT` | 4 callsites |

O mesmo offset `+0x34` tem significados diferentes: `Recordset.BOF` em `Recordset15_Deprecated` e `Field.Value GET` em `Field20_Deprecated`. O IID passado ao `__vbaHresultCheckObj` e indispensavel para classificar o membro.

### Campos acessados

O listing prepara os nomes de campo `Cd_Jogada` e `Descricao` para chamadas `Fields.Item`. Ha sete chamadas `Fields15_Deprecated.Item` no procedimento. Cinco delas seguem para `Field20_Deprecated.Value GET`, com conversao para inteiro e uso de `Cd_Jogada`. As duas leituras de `Descricao` terminam em chamadas `VB6._Label.Caption PROPERTYPUT` (`+0x54`), confirmadas pelo crosswalk AUD-727 e pela semantica de slots AUD-900/AUD-901. O caminho intermediario de extracao/transferencia do BSTR e o controle Label especifico ainda nao foram identificados; nao atribuir a essas chamadas a semantica `Field.Value`.

## 5. Fluxo funcional recuperavel

1. Fecha o recordset anterior de `qryBuscaJogoRodada` quando `State` e diferente de zero.
2. Executa `qryBuscaJogoRodada(pID_Rodada)`, que no DSX filtra `ID_Rodada` e `Fl_Jogou=0`.
3. Verifica BOF/EOF e le `Cd_Jogada` do recordset.
4. Executa `qryAtuJogoRodadaAtual(ID_Rodada, Cd_Jogada)`. O DSX/client binder associado atualiza `Fl_Jogou` para `-1`.
5. Fecha o recordset anterior de `qryBuscaCadJogada` quando `State` e diferente de zero.
6. Executa `qryBuscaCadJogada(Cd_Jogada)`, verifica BOF/EOF e le os dados de cadastro; `Cd_Jogada` e convertido para inteiro e gravado em um campo do objeto `arg_8` no offset `+0x7C`.
7. O caminho de `Descricao` passa por interfaces auxiliares ainda nao identificadas, provavelmente para atualizar o objeto/form; os slots `arg_8+0x334` e `arg_8+0x310` nao foram nomeados.

O procedimento retorna um Boolean Variant: ha um caminho que prepara `VT_BOOL=True` (`-1`) e outro que prepara `VT_BOOL=False` (`0`). Portanto, a funcao sinaliza sucesso/resultado encontrado; o codigo nao retorna diretamente `Cd_Jogada`.

A ordem confirma que `qryAtuJogoRodadaAtual` e chamado depois da leitura de `Cd_Jogada` em `qryBuscaJogoRodada` e antes da consulta de cadastro `qryBuscaCadJogada`. Isso descreve a ordem estaticamente observada, sem inferir transacao, commit ou resultado de banco.

## 6. Chamadas auxiliares resolvidas e ainda abertas

O CSV de 39 chamadas de vtable classifica:

- 27 chamadas com correspondencia direta na TypeLib ADO 6.1: 15 `Recordset15_Deprecated`, 7 `Fields15_Deprecated`, 5 `Field20_Deprecated`.
- 2 chamadas com IID `_ErrObject` (`{A4C466B8-499F-101B-BB78-00AA00383CBB}`), slots `+0x1C` e `+0x44`; os nomes dos membros nao foram confirmados.
- 4 chamadas `+0x54` com IID `{33AD4ED9-6699-11CF-B70C-00AA0060D393}` resolvidas como `VB6._Label.Caption PROPERTYPUT` pelo crosswalk AUD-727 e AUD-900/AUD-901.
- 4 chamadas em `+0x310`/`+0x334` sem `__vbaHresultCheckObj` proximo; receptor/membro ainda nao resolvidos.
- 2 slots `+0x04`/`+0x08` sem verificacao HRESULT, compativeis com AddRef/Release de `IUnknown`, mas mantidos como candidatos.

Nao nomear as interfaces auxiliares nem os slots `+0x310/+0x334` sem typelib, IID ou crosswalk de objeto que os confirme.

## 7. Artefato e proxima etapa

`AUD-959-ACHAJOGORODADA-ADO-RECORDSET-CALLS-20270101.csv` lista os 39 callsites de vtable, o IID receptor, o membro TypeLib quando resolvido, a linha do listing e o status de resolucao.

Proxima prioridade: identificar os slots auxiliares `arg_8+0x310/+0x334` e o controle Label especifico atualizado; em paralelo, rastrear o chamador `AtuInfoRodada` para determinar como o Boolean retornado controla a atualizacao visual. Nao houve execucao do aplicativo ou do banco.
