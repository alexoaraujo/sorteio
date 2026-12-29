# AUD-307 — Mapeamento de interfaces ADO e chamadas Execute/Recordset

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Base de interfaces:** mingw-w64 `adoint_backcompat.h`, ADO 2.x.

## 1. Interfaces identificadas

Os GUIDs passados a `__vbaHresultCheckObj` correspondem às interfaces ADO declaradas em `adoint_backcompat.h`:

| GUID | Interface |
|---|---|
| `00000515-0000-0010-8000-00AA006D2EA4` | `Connection15` |
| `0000050E-0000-0010-8000-00AA006D2EA4` | `Recordset15` |
| `00000506-0000-0010-8000-00AA006D2EA4` | `Fields15` |
| `0000054C-0000-0010-8000-00AA006D2EA4` | `Field20` |
| `00000508-0000-0010-8000-00AA006D2EA4` | `Command15` |
| `0000050D-0000-0010-8000-00AA006D2EA4` | `Parameters` |
| `0000050C-0000-0010-8000-00AA006D2EA4` | `_Parameter` |

Fonte técnica: https://sources.debian.org/src/mingw-w64/12.0.0-5/mingw-w64-headers/include/adoint_backcompat.h/

## 2. Métodos recuperados por offset de vtable

A ordem dos métodos nas interfaces ADO permite mapear os offsets usados com `__vbaHresultCheckObj`:

| Interface | Offset | Método |
|---|---:|---|
| Connection15 | 0x40 | `Execute(BSTR CommandText, VARIANT* RecordsAffected, long Options, _ADORecordset**)` |
| Recordset15 | 0x2C | `put_ActiveConnection` |
| Recordset15 | 0x34 | `get_BOF` |
| Recordset15 | 0x4C | `put_CursorType` |
| Recordset15 | 0x50 | `get_EOF` |
| Recordset15 | 0x54 | `get_Fields` |
| Recordset15 | 0x5C | `put_LockType` |
| Recordset15 | 0x70 | `put_Source` |
| Recordset15 | 0x80 | `Close` |
| Recordset15 | 0x90 | `MoveNext` |
| Recordset15 | 0xA0 | `Open` |
| Recordset15 | 0xF0 | `put_CursorLocation` |
| Fields15 | 0x28 | `get_Item` |
| Field20 | 0x34 | `get_Value` |
| Command15 | 0x44 | `Execute` |
| Command15 | 0x4C | `get_Parameters` |
| Parameters | 0x30 | `get_Item` |
| _Parameter | 0x2C | `put_Value` |

Os offsets foram conferidos contra as declarações/vtables no header ADO, não inferidos pelo nome do procedimento.

## 3. frmSorteioRandomico.Proc_15_35 — dois Connection.Execute

Janela: `004CD2C0–004CDC20`.

| Site do CALL virtual | Site de HresultCheckObj | IID | Offset | Método |
|---|---|---|---:|---|
| 004CD6B6 | 004CD6DF | Connection15 | 0x40 | `Connection15.Execute` |
| 004CD858 | 004CD881 | Connection15 | 0x40 | `Connection15.Execute` |

Os dois métodos são precedidos por montagem de strings via `__vbaStrCat`/`__vbaStrMove`. Os fragmentos associados à primeira montagem incluem `INSERT INTO Rodada_Jogadas`, `SELECT`, `From Rodada_Jogadas` e a subconsulta de exclusão documentados na AUD-305. A segunda montagem inclui `UPDATE Rodada_Config ... Vl_Acumulado`, `FROM Rodada_Config, Rodadas` e `WHERE Rodadas.ID_Rodada =`.

A assinatura de `Connection15.Execute` recebe BSTR de comando, VARIANT de linhas afetadas, opções e ponteiro de Recordset. O código passa argumentos na chamada virtual e verifica o HRESULT em seguida. Isso demonstra chamadas estáticas a `Connection.Execute`; não demonstra que tenham sido executadas em uma sessão real.

## 4. frmSorteioRandomico.Proc_15_40 — Recordset e Command parametrizado

Janela: `004D1D50–004D38A0`.

### Recordset15

| Site HresultCheckObj | Offset | Método |
|---|---:|---|
| 004D202E | 0x2C | `put_ActiveConnection` |
| 004D208D | 0xF0 | `put_CursorLocation` |
| 004D20E6 | 0x4C | `put_CursorType` |
| 004D213F | 0x5C | `put_LockType` |
| 004D220B | 0x70 | `put_Source` |
| 004D2313 | 0xA0 | `Open` |
| 004D239B | 0x2C | `put_ActiveConnection` |
| 004D2402 | 0x50 | `get_EOF` |
| 004D246C | 0x54 | `get_Fields` |
| 004D2668 | 0x54 | `get_Fields` |
| 004D28F4 | 0x90 | `MoveNext` |
| 004D2956 | 0x80 | `Close` |

### Fields15 / Field20

| Site HresultCheckObj | Interface | Offset | Método |
|---|---|---:|---|
| 004D250C | Fields15 | 0x28 | `get_Item` |
| 004D2708 | Fields15 | 0x28 | `get_Item` |
| 004D2765 | Field20 | 0x34 | `get_Value` |

### Connection15 e Command15

| Site do CALL virtual | Site HresultCheckObj | Interface | Offset | Método |
|---|---|---|---:|---|
| 004D284F | 004D2878 | Connection15 | 0x40 | `Execute` |
| 004D2C0B | 004D2C37 | Command15 | 0x44 | `Execute` |

### Coleção de parâmetros

| Site HresultCheckObj | Interface | Offset | Método |
|---|---|---:|---|
| 004D2A4D | Command15 | 0x4C | `get_Parameters` |
| 004D2AED | Parameters | 0x30 | `Delete` |
| 004D2B8B | _Parameter | 0x2C | `put_Value` |

A mesma rotina contém strings SELECT de `GanhadoresRodada`/`Jogador`/`CadFranquia` e strings UPDATE de `Jogador.Premios` (AUD-305). A sequência `Command15.get_Parameters` → `Parameters.get_Item` → `_Parameter.put_Value` → `Command15.Execute` demonstra uso de Command/Parameters com valor de parâmetro, compatível com atualização parametrizada de `Jogador.Premios`. O nome/valor de cada parâmetro ainda deve ser correlacionado ao BSTR/Variant local.

## 5. RotinasSQL.Proc_3_2 — wrapper de leitura ADO Recordset

Janela: `00483880–00485D00`.

| Site HresultCheckObj | Interface | Offset | Método |
|---|---|---:|---|
| 00483A7C | Recordset15 | 0x2C | `put_ActiveConnection` |
| 00483B89 | Recordset15 | 0xA0 | `Open` |
| 00483BFC | Recordset15 | 0x34 | `get_BOF` |
| 00483C53 | Recordset15 | 0x50 | `get_EOF` |
| 00483CD0, 00483E38, 00483FA0, 004848A9, 004849FD, 00484B51 | Recordset15 | 0x54 | `get_Fields` |
| 00483D70, 00483ED8, 00484040, 00484949, 00484A9D, 00484BF1 | Fields15 | 0x28 | `get_Item` |
| 00483DD0, 00483F38, 004840A0, 004849A9, 00484AFD, 00484C51 | Field20 | 0x34 | `get_Value` |
| 00485739 | Recordset15 | 0x80 | `Close` |

O padrão confirma abertura de Recordset, testes BOF/EOF, obtenção de Fields, indexação de campos, leitura de Value e fechamento. Isso caracteriza `Proc_3_2` como uma rotina de acesso/leitura ADO, não como a rotina de grade identificada em `Proc_3_0`.

## 6. Síntese de responsabilidades observadas

- `RotinasSQL.Proc_3_0`: manipulação/configuração de grade `TDBGRID/TRUEDBGRID` (AUD-303).
- `RotinasSQL.Proc_3_1`: operações sobre VB6 `_ErrObject.Number/Raise` (AUD-306).
- `RotinasSQL.Proc_3_2`: leitura de dados por ADO Recordset/Fields.
- `frmSorteioRandomico.Proc_15_35`: duas chamadas `ADODB.Connection.Execute`, associadas a INSERT/SELECT e UPDATE de rodada.
- `frmSorteioRandomico.Proc_15_40`: consulta de ganhadores por Recordset, acesso a campos e atualização por Command/Parameters.

## 7. Limites

1. A chamada virtual e o HRESULT check são evidência estática de invocação de métodos ADO.
2. A associação das strings SQL aos métodos é sustentada pela ordem de construção e pelos sites dentro do mesmo procedimento; a string final e todos os argumentos devem continuar sendo rastreados.
3. Não foi executado o binário, aberto banco, nem verificado resultado real de qualquer consulta.
4. Nenhuma transação explícita `BeginTrans/CommitTrans/RollbackTrans` foi identificada nas duas chamadas Connection.Execute de `Proc_15_35`.
5. Não se infere o provedor, banco concreto, credenciais, esquema completo ou sucesso de escrita.

## 8. Fontes técnicas

- ADO `Connection15`: GUID, assinatura `Execute` e ordem de vtable no header mingw-w64: https://sources.debian.org/src/mingw-w64/12.0.0-5/mingw-w64-headers/include/adoint_backcompat.h/ (linhas 5057–5134).
- ADO `Command15`: GUID e métodos `Execute`, `get_Parameters`: mesmo header (linhas 4626–4707).
- ADO `Recordset15`: GUID, `Open`, `get_Fields`, `MoveNext`, `Close`: mesmo header (linhas 5686–5900).
- ADO `Fields15`, `Field20`, `_Parameter`: mesmo header (linhas 6670–7019).

## 9. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — finalidade de Proc_3_2 (AUD-308)

A rotina ADO `RotinasSQL.Proc_3_2` lê os campos `VersaoMaior`, `VersaoMenor` e `Revisao` da tabela `Versao`, após montar `Select * From Versao Where Modulo = 'SORTEIO'`. O chamador `Rotinas.Proc_14_13` passa também o identificador `BINGO` para a sequência de metadados `META.INI`/`Cliente`/`META_SISTEMAS`. Assim, trata-se de validação de versão/metadados implementada sobre ADO Recordset, não de um leitor genérico sem contexto.
