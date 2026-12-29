# AUD-316 — Tipos, direção e CommandType dos parâmetros em Rotinas.Proc_14_0–Proc_14_11

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Base:** AUD-315 (SQL por procedimento), AUD-309/AUD-312 (vtable e parâmetros ADO).

## 1. Enumerações ADO confirmadas

Os valores imediatos passados a `Command15.CreateParameter` e `Command15.put_CommandType` correspondem a:

- `DataTypeEnum`: 3 `adInteger`, 6 `adCurrency`, 7 `adDate`, 2 `adSmallInt`, 16 `adTinyInt`.
- `ParameterDirectionEnum`: 1 `adParamInput`, 3 `adParamInputOutput`.
- `CommandTypeEnum`: 1 `adCmdText`, 4 `adCmdStoredProc`.

Fonte de enumerações/vtables: https://sources.debian.org/src/mingw-w64/12.0.0-5/mingw-w64-headers/include/adoint_backcompat.h/

## 2. Parâmetros por procedimento

Os valores na coluna `size` são os argumentos imediatos observados em `CreateParameter`; direção e tipo são os valores passados pelo código.

| Procedimento | Parâmetro | Site CreateParameter | Tipo | Direção | Size |
|---|---|---:|---|---|---:|
| `Proc_14_0` | `ID_Rodada` | 004A28FA | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_1` | `Situacao` | 004A352E | adTinyInt (16) | adParamInput (1) | 0 |
| `Proc_14_1` | `Data` | 004A36B4 | adDate (7) | adParamInput (1) | 0 |
| `Proc_14_2` | `ID_Rodada` | 004A41DC | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_3` | `Data` | 004A4B7D | adDate (7) | adParamInputOutput (3) | 0 |
| `Proc_14_3` | `Id_Programacao` | 004A4D09 | adInteger (3) | adParamInputOutput (3) | 4 |
| `Proc_14_3` | `Cd_Rodada` | 004A4E97 | adInteger (3) | adParamInputOutput (3) | 4 |
| `Proc_14_4` | `Cd_Jogador` | 004A6084 | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_4` | `Qt` | 004A6212 | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_4` | `Fl_VendaAntecipada` | 004A63A0 | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_4` | `Fl_ProcessandoPreReserva` | 004A653A | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_6` | `ID_Rodada` | 004A7EAE | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_8` | `StatusRodada` | 004A982E | adTinyInt (16) | adParamInput (1) | 0 |
| `Proc_14_8` | `Fl_Interrompida` | 004A99B0 | adInteger (3) | adParamInput (1) | 0 |
| `Proc_14_8` | `ID_Rodada` | 004A9B3C | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_9` | `ID_Rodada` | 004AA86C | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_10` | `ID_Rodada` | 004AB24C | adInteger (3) | adParamInput (1) | 4 |
| `Proc_14_11` | `ID_Rodada` | 004ABC2C | adInteger (3) | adParamInput (1) | 4 |

## 3. CommandType por procedimento

O argumento imediato da chamada `Command15.put_CommandType` foi recuperado:

| Procedimento | Site put_CommandType | Valor | Enumeração |
|---|---:|---:|---|
| `Proc_14_0` | 004A2788 | 1 | adCmdText |
| `Proc_14_1` | 004A33D5 | 1 | adCmdText |
| `Proc_14_2` | 004A4085 | 4 | adCmdStoredProc |
| `Proc_14_3` | 004A4A11 | 4 | adCmdStoredProc |
| `Proc_14_4` | 004A5F21 | 4 | adCmdStoredProc |
| `Proc_14_5` | 004A7341 | 1 | adCmdText |
| `Proc_14_6` | 004A7D4E | 1 | adCmdText |
| `Proc_14_7` | 004A8DC5 | 1 | adCmdText |
| `Proc_14_8` | 004A96D5 | 1 | adCmdText |
| `Proc_14_9` | 004AA715 | 4 | adCmdStoredProc |
| `Proc_14_10` | 004AB0F5 | 4 | adCmdStoredProc |
| `Proc_14_11` | 004ABAD5 | 4 | adCmdStoredProc |
| `Proc_14_12` | 004AC4B5 | 1 | adCmdText |

Isso confirma que `Proc_14_2`, `Proc_14_3`, `Proc_14_4`, `Proc_14_9`, `Proc_14_10` e `Proc_14_11` configuram explicitamente `adCmdStoredProc`. As demais rotinas listadas configuram `adCmdText`.

## 4. Observações relevantes

1. `Proc_14_3` é o único procedimento deste conjunto com três parâmetros `adParamInputOutput`. Isso sugere que os valores podem ser devolvidos/modificados pela execução; a semântica real depende da definição da stored procedure.
2. `Proc_14_4` passa `Cd_Jogador`, `Qt`, `Fl_VendaAntecipada` e `Fl_ProcessandoPreReserva` como `adInteger` de entrada.
3. `Proc_14_8` usa `StatusRodada` como `adTinyInt`, `Fl_Interrompida` e `ID_Rodada` como `adInteger`.
4. Os parâmetros nomeados são adicionados à coleção ADO; não se infere aqui a ordem interna dos parâmetros da stored procedure no servidor.
5. Os tipos ADO observados não substituem a verificação dos tipos SQL reais no esquema.

## 5. Próxima sequência prioritária

- Recuperar os valores concretos enviados a cada parâmetro no chamador.
- Obter as definições das stored procedures no banco/esquema correspondente para confirmar direção, tipo e significado de cada parâmetro.
- Revisar se os campos de flag armazenados como `adInteger` correspondem a `bit`, `int` ou outro tipo SQL.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
