# AUD-314 — frmProgramacao: DELETE por intervalo e INSERT parametrizado em Programacao

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Form:** `frmProgramacao`.

## 1. Fluxo confirmado

O formulário mantém um Command ADO configurado em `Form_Load` e usa-o no evento `cmdAtualizar`.

1. `Form_Load` (`004975C0`) prepara o texto de INSERT e cria/adiciona 11 parâmetros.
2. `cmdAtualizar` (`004913F0`) solicita confirmação: `Confirma Atualização da Programação ?`.
3. O evento monta e executa um DELETE por intervalo de datas via `Connection.Execute`.
4. Em seguida, recupera os 11 itens de `Parameters`, atribui valores e chama `Command.Execute`.
5. O fluxo contém a mensagem `Atualizado com sucesso !!!`.

A análise é estática; não se afirma que o fluxo tenha sido executado.

## 2. DELETE por intervalo

Fragmentos:
- `0041D064`: `DELETE FROM Programacao Where Data >= '` (referência em `00491743`);
- `0041D0B8`: `' and Data <= '` (referência em `00491757`).

Método:
- CALL virtual `004917FB`: `Connection15.Execute`, vtable offset `0x40`;
- HRESULT check `00491824`.

O comando delimita um intervalo inclusivo por `Data >= <data inicial>` e `Data <= <data final>`. Os valores são concatenados ao texto SQL, não vinculados como parâmetros nesse DELETE.

## 3. INSERT parametrizado

Texto montado em `Form_Load`:

```sql
INSERT INTO Programacao
  (Data, Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo,
   Qt_BolaMaxima, TipoSerie, Qt_CartJogador, TipoRodada,
   Fl_habilitarPreVenda, Situacao)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
```

Fragmentos:
- `0041D49C`: `INSERT INTO Programacao (Data, Vl_Cartela, Vl_Serie, `;
- `0041D50C`: `Vl_Linha, Vl_Bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, `;
- `0041D590`: `TipoRodada, Fl_habilitarPreVenda, Situacao) `;
- `0041D5F0`: `VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`.

## 4. Definição dos 11 parâmetros

As chamadas `Command15.CreateParameter` foram encontradas nos seguintes sites. Todas usam direção `1` (`adParamInput)); o tamanho é zero, exceto quando indicado.

| Ordem | Nome | CreateParameter | Tipo ADO | Tamanho | Coluna SQL |
|---:|---|---:|---|---:|---|
| 1 | `Data` | 004985EE | `adDate` (7) | 0 | Data |
| 2 | `Vl_Cartela` | 00498770 | `adCurrency` (6) | 0 | Vl_Cartela |
| 3 | `Vl_Serie` | 004988F2 | `adCurrency` (6) | 0 | Vl_Serie |
| 4 | `Vl_Linha` | 00498A74 | `adCurrency` (6) | 0 | Vl_Linha |
| 5 | `Vl_Bingo` | 00498BF6 | `adCurrency` (6) | 0 | Vl_Bingo |
| 6 | `Qt_BolaMaxima` | 00498D78 | `adSmallInt` (2) | 0 | Qt_BolaMaxima |
| 7 | `TipoSerie` | 00498EFA | `adTinyInt` (16) | 0 | TipoSerie |
| 8 | `Qt_CartJogador` | 0049907C | `adInteger` (3) | 4 | Qt_CartJogador |
| 9 | `TipoRodada` | 004991FE | `adTinyInt` (16) | 0 | TipoRodada |
| 10 | `Fl_HabilitarPreVenda` | 00499380 | `adSmallInt` (2) | 0 | Fl_habilitarPreVenda |
| 11 | `Situacao` | 00499502 | `adTinyInt` (16) | 0 | Situacao |

Os valores numéricos correspondem a `DataTypeEnum` ADO no header:
- `adDate=7`, `adCurrency=6`, `adSmallInt=2`, `adTinyInt=16`, `adInteger=3`.
- Fonte: https://sources.debian.org/src/mingw-w64/12.0.0-5/mingw-w64-headers/include/adoint_backcompat.h/ (linhas 3913–3954).

## 5. Atribuição e execução no cmdAtualizar

O evento contém 11 sequências alternadas de `Parameters.get_Item` (GUID `0000050D`, offset `0x30`) e `_Parameter.put_Value` (GUID `0000050C`, offset `0x2C`):

| Par | get_Item HresultCheckObj | put_Value HresultCheckObj |
|---:|---:|---:|
| 1 | 00491BD3 | 00491D63 |
| 2 | 00491E7E | 0049200E |
| 3 | 00492129 | 004922B9 |
| 4 | 004923D4 | 00492564 |
| 5 | 0049267F | 0049280F |
| 6 | 0049292A | 00492ABA |
| 7 | 00492BD5 | 00492D65 |
| 8 | 00492E80 | 00493010 |
| 9 | 0049312B | 004932BB |
| 10 | 004933D6 | 00493566 |
| 11 | 00493681 | 00493811 |

Após a atribuição de cada registro:
- CALL virtual `00493892`: `Command15.Execute`, offset `0x44`;
- HRESULT check `004938BB`.

A ordem de criação, os 11 placeholders e as 11 atribuições correspondem às 11 colunas do INSERT. O índice exato e a origem de cada Variant de valor ainda devem ser rastreados até as células/controles da grade.



## 5.1. Recordset de origem e iteração por linha

O evento também contém:
- `Recordset20.Clone`: helper em `00491917`;
- `Recordset15.get_BOF`: `00491999`;
- `Recordset15.get_EOF`: `004919F0` e `00491AC9`;
- `Recordset15.MoveFirst`: `00491A6B`;
- 11 chamadas `Recordset15.get_Fields`, seguidas por 11 `Fields15.get_Item`, uma para cada nome de coluna;
- `Recordset15.MoveNext`: HRESULT check em `00493941`;
- back-edge em `00493959` retorna a `00491A83`, antes do teste de EOF em `00491AC9`.

Isso confirma um ciclo sobre um Recordset clonado: inicia no primeiro registro, verifica EOF, recupera os 11 campos, transfere seus valores para os 11 parâmetros, executa o INSERT e avança com MoveNext. O mesmo site estático `Command.Execute` pode ser alcançado repetidamente, uma vez por registro.



### Sites de leitura dos campos do Recordset

| Campo | Recordset15.get_Fields (HRESULT) | Fields15.get_Item (HRESULT) |
|---|---:|---:|
| `Data` | 00491C30 | 00491CD0 |
| `Vl_Cartela` | 00491EDB | 00491F7B |
| `Vl_Serie` | 00492186 | 00492226 |
| `Vl_Linha` | 00492431 | 004924D1 |
| `Vl_Bingo` | 004926DC | 0049277C |
| `Qt_BolaMaxima` | 00492987 | 00492A27 |
| `TipoSerie` | 00492C32 | 00492CD2 |
| `Qt_CartJogador` | 00492EDD | 00492F7D |
| `TipoRodada` | 00493188 | 00493228 |
| `Fl_HabilitarPreVenda` | 00493433 | 004934D3 |
| `Situacao` | 004936DE | 0049377E |

O Recordset clonado é preparado antes da iteração: chamada virtual `Recordset20.Clone` em `004918EE`, com HRESULT check em `00491917`. A ordem de leitura dos campos coincide com a ordem de criação dos parâmetros e das atribuições em `cmdAtualizar`.

Os nomes de parâmetro e de coluna correspondem: `Data`, `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Qt_BolaMaxima`, `TipoSerie`, `Qt_CartJogador`, `TipoRodada`, `Fl_HabilitarPreVenda` e `Situacao`. A rotina recupera os campos por nome com `Fields15.get_Item` e atribui o valor ao parâmetro homônimo.

## 6. Leitura da programação

`frmProgramacao.Proc_10_16_49BB10` contém:
- `Select Top 0 * From Programacao`;
- `Select * From Programacao `;
- `Where Data >= `;
- `Data <= `;
- `Order By Data`.

Isso confirma um caminho separado de leitura/filtragem da tabela `Programacao` para alimentar a grade.

## 7. Integridade transacional e riscos a revisar

- O fluxo faz primeiro um DELETE por intervalo via `Connection.Execute`, depois um ou mais INSERTs via `Command.Execute`.
- Não foi identificada chamada explícita `BeginTrans/CommitTrans/RollbackTrans` neste caminho. A atomicidade do processo não está demonstrada.
- Se o DELETE for concluído e um INSERT posterior falhar, pode haver substituição parcial do intervalo. Isso é um risco potencial a validar, não um resultado observado.
- O DELETE concatena datas no SQL; a validação/formatação e a interpretação de datas no SQL Server precisam ser revisadas.
- O INSERT é parametrizado e tipado, o que reduz a necessidade de concatenar os valores das colunas ao SQL; ainda é necessário conferir se os valores são extraídos e convertidos corretamente.

## 8. Conclusão

`frmProgramacao` implementa um fluxo de substituição da programação em um intervalo de datas: DELETE concatenado via `Connection.Execute`, seguido de INSERT com 11 placeholders e parâmetros ADO tipados via `Command.Execute`. O comando parametrizado é preparado em `Form_Load` e recebe valores no evento `cmdAtualizar`.

## 9. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhum banco foi acessado, nenhum DELETE/INSERT foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
