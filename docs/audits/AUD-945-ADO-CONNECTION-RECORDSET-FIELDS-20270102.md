# AUD-945 — Fluxo ADO Connection → Recordset → Fields → Field.Value

**Data:** 2027-01-02  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Executável:** `Sorteio/Sorteio.exe` — SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`  
**TypeLib:** `msado15.dll` x86 — SHA-256 `057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62`

## 1. Conexão global

O descritor `00419654` aponta para CLSID `00000514-0000-0010-8000-00AA006D2EA4` (`ADODB.Connection`) e IID `00000550-0000-0010-8000-00AA006D2EA4` (`_Connection_Deprecated`). O terceiro ponteiro aponta para o BSTR `Data Source`.

O global `004DC0A8`, localizado em `.data`, começa nulo. A rotina verifica esse estado e, se necessário, instancia o objeto usando `MSVBVM60!__vbaNew2` com o descritor `00419654`. O registro COM confirma ProgID `ADODB.Connection`.

## 2. Construção e configuração do Recordset

O objeto `ADODB.Recordset` criado por `0041A6EC` recebe o objeto global como `ActiveConnection`. Em seguida:

| Propriedade | Valor nativo | Constante ADO |
|---|---:|---|
| CursorLocation | 3 | `adUseClient` (visible canonical constant) |
| CursorType | 1 | `adOpenKeyset` |
| LockType | 4 | `adLockBatchOptimistic` |

A propriedade `Source` recebe a concatenação:

```sql
Select StatusRodada From Rodadas Where ID_Rodada = <CStr(arg_C)>
```

O prefixo SQL está no executável como BSTR de 102 bytes. `__vbaStrI4` converte `arg_C` para texto, `__vbaStrCat` concatena e `__vbaStrMove` armazena a string final.

A chamada `Open` recebe Source e ActiveConnection como `VT_ERROR / DISP_E_PARAMNOTFOUND`; CursorType, LockType e Options são inteiros `-1`, que a TypeLib ADO 6.1 mapeia para `adOpenUnspecified`, `adLockUnspecified` e `adCmdUnspecified` (AUD-950). Portanto, o método usa as propriedades configuradas anteriormente. O valor nativo 3 de CursorLocation também existe como `adUseClientBatch`, mas esse alias tem `VARFLAG_FRESTRICTED`; o valor numérico isolado não prova o nome-fonte.

Após abrir, a rotina atribui `ActiveConnection = Nothing`: a VARIANT tem `VT_DISPATCH (9)` e `pdispVal = 0`. Isso desconecta explicitamente o Recordset da conexão global, coerente com o cursor client-side e o lock batch-optimistic.

## 3. Leitura de StatusRodada

A cadeia de interfaces é comprovada por receivers e slots nativos:

| VA | Interface/método | Slot | Resultado |
|---|---|---:|---|
| 004D01FA | Recordset15.Fields | 0x54 | coleção Fields em `[EBP-0x44]` |
| 004D029A | Fields15.Item | 0x28 | item `StatusRodada` em `[EBP-0x48]` |
| 004D02F7 | Field20.Value | 0x34 | VARIANT em `[EBP-0x58]` |
| 004D033C | `__vbaI4Var` | — | conversão para Long |
| 004D0345 | armazenamento em `Me+0x7C` | — | guarda o estado numérico |

O índice é um BSTR de 24 bytes contendo exatamente `StatusRodada`. O valor retornado por `Field.Value` é convertido para inteiro e armazenado em `Me.StatusRodada`, deslocamento `+0x7C` (AUD-946). Depois, esse campo é comparado com 10 e 11 em `004D036E` e `004D0377`.

## 4. Pseudocódigo reconstruído

```vb
If g_Connection Is Nothing Then
    Set g_Connection = New ADODB.Connection
End If

Set rs = New ADODB.Recordset
Set rs.ActiveConnection = g_Connection ' nome global explicativo, nao recuperado
rs.CursorLocation = adUseClient
rs.CursorType = adOpenKeyset
rs.LockType = adLockBatchOptimistic
rs.Source = "Select StatusRodada From Rodadas Where ID_Rodada = " & CStr(ID_Rodada)
rs.Open , , adOpenUnspecified, adLockUnspecified, adCmdUnspecified ' equivalente semantico dos -1 nativos
Set rs.ActiveConnection = Nothing

Set fld = rs.Fields.Item("StatusRodada")
Me.StatusRodada = CLng(fld.Value)
```

Este pseudocódigo representa a sequência e os valores comprovados; `g_Connection` é nome explicativo, não identificador original recuperado. A assinatura, o parâmetro ID_Rodada, o membro StatusRodada, o retorno VT_BOOL e a regra 10/11 são complementados por AUD-946. A classificação de todos os 12 calls está em AUD-949; os valores enum e argumentos estão em AUD-950. A grafia exata dos argumentos opcionais no fonte original ainda não está provada.

## 5. Pendências remanescentes

- Recuperar o nome original do global ADODB.Connection em 004DC0A8 e o seu connection string/open lifecycle em outros procedimentos.
- Reconstruir integralmente o cleanup/resume do caminho de erro depois de _ErrObject.Raise (AUD-947).
- Recuperar a grafia original dos argumentos opcionais de Recordset.Open; os valores nativos estão provados, mas não se o fonte usava nomes de constantes ou defaults.
- A distinção entre adUseClient e o alias restrito adUseClientBatch não pode ser feita apenas pelo valor nativo 3.
