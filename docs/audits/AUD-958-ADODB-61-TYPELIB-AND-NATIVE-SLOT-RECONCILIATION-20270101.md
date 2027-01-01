# AUD-958 - ADODB 6.1 TypeLib e reconciliacao dos slots COM nativos

Data: 2027-01-01
Status: confirmado para os membros TypeLib e os callsites nativos listados; a versao historica exata do provider ADO usado na maquina original permanece nao provada.

## 1. Evidencia TypeLib e registro

A TypeLib ADO instalada no host de analise foi localizada pelo registro e extraida do recurso MSFT de:

- DLL: `C:\Program Files (x86)\Common Files\System\ado\msado15.dll`
- Versao de arquivo: `10.0.19041.5794`
- Tamanho: `1,090,560` bytes
- SHA-256: `057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62`
- LIBID interno: `{B691E011-1797-432E-907A-4D8C69339129}`, versao `6.1`
- Registro: `HKCR\TypeLib\{B691E011-1797-432E-907A-4D8C69339129}\6.1\0\win32` aponta para `msado15.dll`.
- Recurso TypeLib: RVA `0x000E9000` (954,368), file offset `0x000E6528` (943,176), tamanho `90,856`, formato `MSFT`, LCID/resource path `1033`.
- Inventario: 120 TypeInfos, 586 funcoes e 422 variaveis.

Existe tambem o registro legado `HKCR\TypeLib\{00000205-0000-0010-8000-00AA006D2EA4}\2.5\0\win32`, apontando para `msado25.tlb` (69,632 bytes; SHA-256 `d8dc9a389076fb7a909c27a8480542f209fbff32bb0008b8ffebbd2085e05741`). Esse arquivo TLB bruto nao e MSFT e foi omitido pelo parser atual; nao foi usado para atribuir os slots abaixo. Portanto, este audit usa a TypeLib 6.1 registrada, que conserva as interfaces ADO legadas referenciadas pelo executavel. Isso nao prova que a instalacao original do Sorteio usava ADO 6.1.

## 2. IIDs referenciados pelo executavel

Os seguintes GUIDs foram lidos nos enderecos VA do `Sorteio.exe` e sao passados a `__vbaHresultCheckObj`, identificando o tipo de interface do receptor:

| VA | IID | TypeInfo | Interpretacao |
|---|---|---|---|
| `0041C3F0` | `{00000508-0000-0010-8000-00AA006D2EA4}` | `Command15_Deprecated` | objeto Command ADO |
| `0041C510` | `{00000513-0000-0010-8000-00AA006D2EA4}` | `_DynaCollection` | colecao dinamica; inclui Append/Delete |
| `0041C520` | `{0000050D-0000-0010-8000-00AA006D2EA4}` | `Parameters_Deprecated` | colecao Parameters; inclui Item |
| `0041C530` | `{0000050C-0000-0010-8000-00AA006D2EA4}` | `_Parameter_Deprecated` | objeto Parameter; Value get/put |
| `004188D4` | `{A4C466B8-499F-101B-BB78-00AA00383CBB}` | `_ErrObject` | objeto Err do runtime VB; nao e ADO |

O registro de interface associa `_ErrObject` a LIBID `{000204EF-0000-0000-C000-000000000046}`, versao 6.0; a TypeLib correspondente nao esta registrada/disponivel no host. O nome da interface, contudo, consta no registro de `HKCR\Interface`. O membro especifico chamado em `+0x44` nao foi provado; `Err.Raise` e apenas candidato pela forma dos argumentos.

## 3. Mapa receiver-aware dos slots ADO

Os offsets sao relativos ao inicio da vtable e so podem ser nomeados depois de identificar o IID do receptor. O mesmo offset tem significados diferentes em interfaces diferentes.

| Interface | Slot | Membro | Invocacao |
|---|---:|---|---|
| `Command15_Deprecated` | `+0x28` | `ActiveConnection` | PROPERTYPUT |
| `Command15_Deprecated` | `+0x30` | `CommandText` | PROPERTYPUT |
| `Command15_Deprecated` | `+0x44` | `Execute` | FUNC |
| `Command15_Deprecated` | `+0x48` | `CreateParameter` | FUNC |
| `Command15_Deprecated` | `+0x4C` | `Parameters` | PROPERTYGET |
| `Command15_Deprecated` | `+0x50` | `CommandType` | PROPERTYPUT |
| `_DynaCollection` | `+0x28` | `Append` | FUNC |
| `_DynaCollection` | `+0x2C` | `Delete` | FUNC |
| `Parameters_Deprecated` | `+0x30` | `Item` | PROPERTYGET |
| `_Parameter_Deprecated` | `+0x28` | `Value` | PROPERTYGET |
| `_Parameter_Deprecated` | `+0x2C` | `Value` | PROPERTYPUT |

Exemplos de sobrecarga semantica do mesmo slot: `+0x28` e `Command.ActiveConnection PUT`, `Parameters.Append` ou `Parameter.Value GET`, dependendo do IID; `+0x44` e `Command.Execute` em `Command15`, mas nao em `_ErrObject`. O census bruto por offset de AUD-944 continua valido como contagem, nao como contagem de metodos sem identificar o receptor.

Assinaturas TypeLib relevantes:

- `CreateParameter(Name, Type, Direction, Size, Value, ppiprm)`: `Value` e `IN|OPTIONAL`; `ppiprm` e `OUT|RETVAL`.
- `Parameters.Append(Object)`: um argumento `DISPATCH` de entrada.
- `Parameters.Item(Index)`: indice `VARIANT` de entrada e objeto de retorno.
- `Parameter.Value GET`: retorno `VARIANT` por argumento `OUT|RETVAL`; `Value PUT`: recebe `VARIANT` de entrada.
- `Command.Execute(RecordsAffected, Parameters, Options, ppiRs)`: `RecordsAffected` `OUT|OPTIONAL`, `Parameters` `IN|OPTIONAL`, `Options` `IN|OPTIONAL`, `ppiRs` `OUT|RETVAL`.

## 4. Reconciliacao nativa: `sp_NovaRodada`

Procedimento `Proc_11_1_4A11E0`; os VAs abaixo sao enderecos das instrucoes `call`:

1. `004A132C`, `Command15_Deprecated +0x28`: `ActiveConnection PROPERTYPUT`.
2. `004A1385`, `+0x50`: `CommandType PROPERTYPUT`, valor numerico `4` (consistente com `adCmdStoredProc`).
3. `004A13E1`, `+0x30`: `CommandText PROPERTYPUT`, literal `sp_NovaRodada`.
4. `004A143C`, `+0x4C`: `Parameters PROPERTYGET`.
5. `004A14DB`, `+0x48`: `CreateParameter("Cd_Rodada", 3, 1, 0, Missing)`.
6. `004A154D`, `_DynaCollection +0x28`: `Parameters.Append`.
7. `004A15BB`, `Command15_Deprecated +0x4C`: novo `Parameters PROPERTYGET`.
8. `004A165D`, `+0x48`: `CreateParameter("Dt_IniSorteio", 135, 1, 0, Missing)`.
9. `004A16CF`, `_DynaCollection +0x28`: segundo `Parameters.Append`.
10. `004A1770`, `+0x4C`, e `004A1804`, `Parameters_Deprecated +0x30`: obter `Parameters.Item` para `Cd_Rodada`.
11. `004A18A3`, `_Parameter_Deprecated +0x2C`: `Parameter.Value PROPERTYPUT` para `Cd_Rodada`.
12. `004A1911`, `+0x4C`, e `004A19A5`, `Parameters_Deprecated +0x30`: obter `Parameters.Item` para `Dt_IniSorteio`.
13. `004A1A4B`, `_Parameter_Deprecated +0x2C`: `Parameter.Value PROPERTYPUT` para `Dt_IniSorteio`.
14. `004A1AE8`, `Command15_Deprecated +0x44`: `Command.Execute`.
15. `004A1CCC` usa o IID `_ErrObject` com slot `+0x44`; nao e outro `Command.Execute`. O nome do membro `_ErrObject` nao foi confirmado.

Os parametros sao `Cd_Rodada` (tipo ADO 3, direcao 1, tamanho 0) e `Dt_IniSorteio` (tipo ADO 135, direcao 1, tamanho 0). Ambos sao criados com Value inicial `VT_ERROR/DISP_E_PARAMNOTFOUND` (Variant type 10), e recebem os valores posteriormente via `Parameter.Value PUT`.

## 5. Reconciliacao nativa: `sp_AtuInfoRodada_Config`

Procedimento `Proc_11_6_4A4860`; os VAs abaixo sao enderecos das instrucoes `call`:

1. `004A49B8`, `Command15_Deprecated +0x28`: `ActiveConnection PROPERTYPUT`.
2. `004A4A11`, `+0x50`: `CommandType PROPERTYPUT`, valor numerico `4` (consistente com `adCmdStoredProc`).
3. `004A4A6D`, `+0x30`: `CommandText PROPERTYPUT`, literal `sp_AtuInfoRodada_Config`.
4. `004A4AC8`, `+0x4C`: `Parameters PROPERTYGET`.
5. `004A4B7D` / `004A4BEF`: `CreateParameter("Data", 7, 3, 0, VT_DATE)` e `Parameters.Append`.
6. `004A4C5D`, `+0x4C`: `Parameters PROPERTYGET`.
7. `004A4D09` / `004A4D7B`: `CreateParameter("Id_Programacao", 3, 3, 4, VT_I4)` e `Parameters.Append`.
8. `004A4DE9`, `+0x4C`: `Parameters PROPERTYGET`.
9. `004A4E97` / `004A4F09`: `CreateParameter("Cd_Rodada", 3, 3, 4, VT_I2)` e `Parameters.Append`.
10. `004A4FA6`, `Command15_Deprecated +0x44`: primeiro `Command.Execute`.
11. `004A5056` (`Parameters GET`), `004A50F6` (`Parameters.Item` para `Data`) e `004A519C` (`Parameter.Value PUT`).
12. `004A520A` (`Parameters GET`), `004A52AA` (`Parameters.Item` para `Id_Programacao`) e `004A5347` (`Parameter.Value PUT`).
13. `004A53B5` (`Parameters GET`), `004A5455` (`Parameters.Item` para `Cd_Rodada`) e `004A54F4` (`Parameter.Value PUT`).
14. `004A5591`, `Command15_Deprecated +0x44`: segundo `Command.Execute`.
15. Copyback: `004A5624` (`Parameters GET`), `004A56C7` (`Item Data`), `004A5724` (`Parameter.Value GET`); `004A57AF` (`Parameters GET`), `004A5851` (`Item Id_Programacao`), `004A58AE` (`Value GET`); `004A593A` (`Parameters GET`), `004A59DD` (`Item Cd_Rodada`), `004A5A3A` (`Value GET`).
16. `004A5C1E` usa o IID `_ErrObject` com slot `+0x44`; nao e `Command.Execute`. O nome do membro `_ErrObject` nao foi confirmado.

Os parametros sao `Data` (tipo ADO 7, direcao 3, tamanho 0, Variant inicial VT_DATE), `Id_Programacao` (tipo 3, direcao 3, tamanho 4, Variant inicial VT_I4) e `Cd_Rodada` (tipo 3, direcao 3, tamanho 4, Variant inicial VT_I2). O fluxo contem duas execucoes, tres `Value PUT` entre elas e tres `Value GET` para copyback depois da segunda execucao. A finalidade funcional das duas passagens nao e inferida.

## 6. Correcoes aos audits anteriores

- A interpretacao anterior de `+0x28` como setter de `Parameter.Value` estava incorreta. O slot e receiver-dependent: `ActiveConnection PUT` em `Command15`, `Append` em `_DynaCollection`, `Value GET` em `_Parameter`.
- `Parameter.Value PUT` e `+0x2C` em `_Parameter_Deprecated`.
- `+0x44` em `Command15_Deprecated` e `Execute`; os callsites `004A1CCC` e `004A5C1E` usam `_ErrObject`, nao ADO.
- `+0x50` em `Command15_Deprecated` e `CommandType PUT`; `+0x30` e `CommandText PUT` apenas quando o receptor e `Command15`.
- A afirmacao anterior de que a TypeLib ADO nao foi encontrada e supersedida: a TypeLib 6.1 foi localizada via registro e extraida de `msado15.dll`. O arquivo `msado25.tlb` legado continua nao decodificado pelo parser atual.

## 7. Artefatos e limites

- `AUD-958-ADODB-61-TYPELIB-INVENTORY-20270101.json`: inventario integral.
- `AUD-958-ADODB-61-TYPELIB-MEMBERS-20270101.csv`: membros integrais.
- `AUD-958-ADODB-61-KEY-INTERFACE-SLOTS-20270101.csv`: slots das interfaces ADO relevantes.
- `AUD-958-EXECUTABLE-IID-TO-INTERFACE-MAP-20270101.csv`: IIDs observados no executavel e suas interfaces.
- `AUD-958-NATIVE-ADO-CALLSITE-RECONCILIATION-20270101.csv`: 50 callsites receiver-aware nos dois binders dinamicos.

Nao houve execucao de `Sorteio.exe`, COM activation do projeto, SQL ou banco de dados. A TypeLib 6.1 do host fornece a definicao dos IIDs legados usados pelo executavel, mas nao substitui uma copia comprovadamente original da TypeLib/provider da maquina de 2004. O membro especifico de `_ErrObject +0x44` permanece sem nome confirmado.
