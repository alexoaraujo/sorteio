# AUD-948 — Crosswalk COM com IIDs explícitos: ADO Command, Recordset e VB Err

Data: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Fontes principais: `Sorteio.exe`, listing `qryBINGO.bas`, TypeLibs MSADO20/MSADO21 e MSVBVM60.

## 1. Conclusão principal

O cruzamento dos GUIDs embutidos no executável com os argumentos de `__vbaHresultCheckObj` e os TypeInfos ADO resolve, com evidência direta, a identidade de várias interfaces COM usadas por `qryBINGO.bas`.

O executável contém o CLSID ADO Command `00000507-0000-0010-8000-00aa006d2ea4` em VA `0041C3C0`, e o IID `_Command15` `00000508-0000-0010-8000-00aa006d2ea4` em VA `0041C3F0`. A instrução `__vbaNew` recebe o descritor em `0041C3E0` em **15 VAs distintas**. O TypeLib MSADO20 confirma `Command` como coclass CLSID 00000507 e `_Command15` como interface default IID 00000508.

Portanto, os objetos criados por esse descritor em `qryBINGO.bas` são objetos ADO Command, não apenas wrappers DataEnvironment inferidos por semelhança de slots.

## 2. IIDs recuperados no executável

| VA no executável | GUID | Interface / classe |
|---|---|---|
| 0041C3C0 | `00000507-0000-0010-8000-00aa006d2ea4` | ADO Command coclass CLSID |
| 0041C3F0 | `00000508-0000-0010-8000-00aa006d2ea4` | _Command15 |
| 0041C510 | `00000513-0000-0010-8000-00aa006d2ea4` | _DynaCollection |
| 0041C520 | `0000050D-0000-0010-8000-00aa006d2ea4` | Parameters |
| 0041C530 | `0000050C-0000-0010-8000-00aa006d2ea4` | _Parameter |
| 00419CCC | `0000050E-0000-0010-8000-00aa006d2ea4` | _Recordset15 |
| 00419CDC | `0000054C-0000-0010-8000-00aa006d2ea4` | Field |
| 00419D9C | `00000506-0000-0010-8000-00aa006d2ea4` | Fields15 |
| 00418F44 | `00000515-0000-0010-8000-00aa006d2ea4` | _Connection15 |
| 004188D4 | `A4C466B8-499F-101B-BB78-00AA00383CBB` | _ErrObject (VB6 runtime) |
| 00418EC4 | `00000534-0000-0010-8000-00aa006d2ea4` | _ADO |
| 00418ED4 | `00000504-0000-0010-8000-00aa006d2ea4` | Properties |
| 00418EE4 | `00000503-0000-0010-8000-00aa006d2ea4` | Property |

Os ponteiros de IID aparecem como segundo argumento de `__vbaHresultCheckObj`, ao lado do offset de vtable, do objeto receptor e do HRESULT. A associação foi validada decodificando os 16 bytes em cada VA e comparando com os IIDs dos TypeLibs. Os GUIDs ADO e seus offsets coincidem entre MSADO20 e MSADO21.

## 3. Mapa de métodos e contagens

Contagens por endereço de instrução distinto em `D:\\Ghidra_Loto\\Nova pasta\\qryBINGO.bas`; duplicações de blocos sob rótulos Proc_11 diferentes foram deduplicadas por VA.

| Interface / IID | Offset | Membro TypeLib | Chamadas |
|---|---:|---|---:|
| _Command15 / 00000508 | +0x28 | ActiveConnection PROPERTYPUT | 15 |
| _Command15 / 00000508 | +0x30 | CommandText PROPERTYPUT | 15 |
| _Command15 / 00000508 | +0x40 | Prepared PROPERTYPUT | 9 |
| _Command15 / 00000508 | +0x44 | Execute | 19 |
| _Command15 / 00000508 | +0x48 | CreateParameter | 27 |
| _Command15 / 00000508 | +0x4C | Parameters PROPERTYGET | 61 |
| _Command15 / 00000508 | +0x50 | CommandType PROPERTYPUT | 15 |
| _DynaCollection / 00000513 | +0x28 | Append | 27 |
| Parameters / 0000050D | +0x30 | Item PROPERTYGET | 34 |
| _Parameter / 0000050C | +0x28 | Value PROPERTYGET | 7 |
| _Parameter / 0000050C | +0x2C | Value PROPERTYPUT | 27 |
| _Recordset15 / 0000050E | +0x2C | ActiveConnection PROPERTYPUT | 7 |
| _Recordset15 / 0000050E | +0x4C | CursorType PROPERTYPUT | 7 |
| _Recordset15 / 0000050E | +0x50 | EOF PROPERTYGET | 2 |
| _Recordset15 / 0000050E | +0x54 | Fields PROPERTYGET | 5 |
| _Recordset15 / 0000050E | +0x5C | LockType PROPERTYPUT | 7 |
| _Recordset15 / 0000050E | +0x68 | RecordCount PROPERTYGET | 1 |
| _Recordset15 / 0000050E | +0x70 | Source PROPERTYPUT | 1 |
| _Recordset15 / 0000050E | +0x80 | Close | 1 |
| _Recordset15 / 0000050E | +0xA0 | Open | 7 |
| _Recordset15 / 0000050E | +0xA4 | Requery | 6 |
| _Recordset15 / 0000050E | +0xF0 | CursorLocation PROPERTYPUT | 7 |
| _Recordset15 / 0000050E | +0x10C | Find | 1 |
| Fields15 / 00000506 | +0x28 | Item PROPERTYGET | 5 |
| Field / 0000054C | +0x34 | Value PROPERTYGET | 3 |
| _Connection15 / 00000515 | +0x24 | ConnectionString PROPERTYPUT | 1 |
| _Connection15 / 00000515 | +0x50 | Open | 1 |
| _Connection15 / 00000515 | +0x84 | Provider PROPERTYPUT | 1 |
| _Connection15 / 00000515 | +0x88 | State PROPERTYGET | 1 |
| _ErrObject / A4C466B8 | +0x1C | Number PROPERTYGET | 21 |
| _ErrObject / A4C466B8 | +0x44 | Raise | 21 |

Isso resolve as ambiguidades dos censos anteriores: `+0x28`, `+0x30`, `+0x44`, `+0x4C` e `+0x50` têm múltiplos significados conforme o IID do receptor. O offset isolado não identifica o método.

### 3.1 Pipeline ADO Command confirmado

A sequência observada é compatível com:
1. `__vbaNew` cria `ADODB.Command` (CLSID 00000507).
2. `Command.ActiveConnection` (+0x28) vincula a conexão.
3. `Command.CommandType` (+0x50) e `Command.CommandText` (+0x30) configuram a operação.
4. `Command.Parameters` (+0x4C) obtém a coleção.
5. `Command.CreateParameter` (+0x48) cria o parâmetro.
6. `_DynaCollection.Append` (+0x28) adiciona o parâmetro.
7. `Parameters.Item` (+0x30) recupera parâmetros.
8. `_Parameter.Value` (+0x2C) atribui valores; getter (+0x28) lê valores.
9. `Command.Execute` (+0x44) executa o comando.

O census de AUD-946 fornece os 27 nomes, tipos, direções e tamanhos. Nesta auditoria, o IID confirma que os callsites +0x48 pertencem a _Command15 e os +0x28 seguintes à coleção _DynaCollection.

### 3.2 CommandType

Os 15 setters CommandType (+0x50, IID _Command15) têm estes valores:

- `4 = adCmdStoredProc`: 8 comandos.
- `1 = adCmdText`: 7 comandos.

A enumeração `CommandTypeEnum` da MSADO20 confirma os valores. Exemplo: `sp_NovaRodada` em `004A1385` usa valor 4; o CommandText é atribuído em `004A13E1`; o primeiro Execute identificado ocorre em `004A1AE8`.

### 3.3 Execução final: 19 callsites Command.Execute

O slot `+0x44` com IID _Command15 é `Command.Execute`, não um método genérico de DataEnvironment. Foram identificadas 19 VAs distintas em 10 corpos de procedimento:

| Procedure | Linha | VA |
|---|---:|---|
| Proc_11_0_49EF10 | 873 | 0049FC95 |
| Proc_11_0_49EF10 | 1639 | 004A08EB |
| Proc_11_1_4A11E0 | 2802 | 004A1AE8 |
| Proc_11_4_4A3230 | 5439 | 004A37C3 |
| Proc_11_4_4A3230 | 5698 | 004A3BEA |
| Proc_11_5_4A3EE0 | 6158 | 004A42EB |
| Proc_11_5_4A3EE0 | 6314 | 004A4569 |
| Proc_11_6_4A4860 | 6973 | 004A4FA6 |
| Proc_11_6_4A4860 | 7333 | 004A5591 |
| Proc_11_7_4A5D70 | 8404 | 004A6655 |
| Proc_11_7_4A5D70 | 8905 | 004A6E5E |
| Proc_11_10_4A8C20 | 12870 | 004A9CA4 |
| Proc_11_10_4A8C20 | 13230 | 004AA270 |
| Proc_11_12_4AA570 | 14750 | 004AA9D4 |
| Proc_11_12_4AA570 | 14906 | 004AAC51 |
| Proc_11_13_4AAF50 | 15386 | 004AB3B4 |
| Proc_11_13_4AAF50 | 15542 | 004AB631 |
| Proc_11_14_4AB930 | 16022 | 004ABD94 |
| Proc_11_14_4AB930 | 16178 | 004AC011 |

Os endereços `004A9CA4` e `004AA270` reaparecem sob o rótulo Proc_11_11 por sobreposição/repetição do listing; foram contados uma vez. A assinatura TypeLib de Execute inclui RecordsAffected, Parameters, Options e o ponteiro de Recordset. A chamada identifica o handoff de execução, não prova sucesso, transação confirmada ou efeito no banco.

### 3.4 _ErrObject: separação dos erros VB6

O GUID `A4C466B8-499F-101B-BB78-00AA00383CBB` é confirmado no TypeLib embutido em `C:\\Windows\\SysWOW64\\MSVBVM60.DLL`:

- SHA-256: `898288bd3b21d0e7d5f406df2e0b69a5bbfa4f241baf29a2cdf8a3cf4d4619f2`.
- TypeLib GUID: `ea544a21-c82d-11d1-a3e4-00a0c90aea82`.
- 96 TypeInfos.
- _ErrObject IID `A4C466B8-499F-101B-BB78-00AA00383CBB`.

A TypeLib confirma `Number PROPERTYGET` em `+0x1C` e `Raise` em `+0x44`, com cinco argumentos. Portanto, as 21 chamadas +0x44 com esse IID são tratamento/propagação de erro VB6, não execução ADO. As 19 chamadas +0x44 com IID _Command15 são Execute. O mesmo offset produz os dois métodos em interfaces diferentes.

## 4. Proveniência e limites

- Executável: `Sorteio.exe`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`, PE32/i386, ImageBase 0x00400000.
- Listing: `qryBINGO.bas`, 1.211.715 bytes, SHA-256 `ba73a5dfda2a6f65e49582a13ebafc753557aa086754116e4f383645ddc4557a`.
- MSADO20/MSADO21 TypeLibs confirmam as interfaces e offsets; MSVBVM60 confirma _ErrObject.
- Um callsite adicional em `+0x0C`, associado ao ponteiro `00419C7C`, permanece sem interface mapeada nesta auditoria.
- A TypeLib MSderun e o DSR do DataEnvironment são evidências separadas; este relatório prova que `qryBINGO.bas` instancia objetos ADO Command diretamente.
- A divergência de parâmetros entre o listing e `envJogoBingo.dsx` não prova que os artefatos descrevem o mesmo objeto Command. O módulo pode criar comandos ADO independentes da definição persistida no designer.

## 5. Efeito nas pendências

- Resolvida a identidade ADO dos objetos Command, Parameters, Parameter, Recordset, Fields, Field e Connection nos callsites mapeados.
- Resolvida a identificação de 19 chamadas Command.Execute.
- Resolvidas as 21 chamadas _ErrObject.Raise e 21 leituras _ErrObject.Number.
- As 23 pendências DSX continuam abertas até que se prove o vínculo entre cada comando do designer e as instâncias ADO criadas pelo módulo.
- Nenhum binário, TypeLib, runtime, formulário, FRX ou banco foi alterado.
