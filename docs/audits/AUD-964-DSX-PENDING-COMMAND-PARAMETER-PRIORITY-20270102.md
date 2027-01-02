# AUD-964 - DSX pending CommDispIds: parameter inventory and investigation priority

Date: 2027-01-02
Branch: `reconstruction/vb6-source-parser-20261230`

## 1. Scope

Reconciles the 23 DSX command records with no confirmed native `CommDispId` callsite (AUD-955/AUD-956) against the 79 parameter records extracted from the byte-identical `decompiler` branch DSX (AUD-956). This is an inventory/priority pass; it does not claim that a command is unused or that candidate parameter types/directions are runtime-confirmed.

## 2. Counts

- DSX command records: 34.
- Commands with native Comm callsites: 11.
- Commands without native Comm callsites: 23.
- Pending commands with one or more DSX parameter records: 17.
- Pending commands with no DSX parameter records in the recovered inventory: 6.
- Parameter records across the full DSX inventory: 79 in 22 command groups.
- The 23 pending commands partition into 2 dynamic ADO CommandText matches, 3 ADO-binder SQL/context relations without Comm callsite, and 18 with no direct reference in the scanned corpus.

## 3. Parameter-bearing pending commands

| Command | CommDispId | Records | Candidate parameter names | Coverage |
|---|---:|---:|---|---|
| `qryAtuConfigRodada` | `0x556` | 13 | `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `TipoSerie`, `Qt_CartJogador`, `Fl_ValorPremioFixo`, `TipoRodada`, `Dt_IniSorteio`, `ID_Rodada` | no direct reference |
| `qryAtuConfigGeralRodada` | `0x4E8` | 11 | `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `TipoSerie`, `Qt_CartJogador`, `Fl_ValorPremioFixo`, `TipoRodada` | no direct reference |
| `qryAtuConfigRodadRES` | `0x46D` | 10 | `Param1`–`Param10` | no direct reference |
| `qryAtuConfigGeralPreVenda` | `0x4E6` | 9 | `Param1`–`Param9` | no direct reference |
| `qryInserirGanhadorRodada` | `0x4E4` | 4 | `Param1`–`Param4` | no direct reference |
| `sp_BolaSorteada` | `0x3F9` | 4 | `RETURN_VALUE`, `Id_Rodada`, `@BolaSorteada`, `Cancelar` | no direct reference |
| `sp_ProvaveisCartelas_OLD` | `0x4F7` | 3 | `RETURN_VALUE`, `StatusRodada`, `Cd_Jogador` | no direct reference |
| `sp_VenderCartelasPreVenda` | `0x510` | 3 | `RETURN_VALUE`, `Cd_Jogador`, `Qt` | binder relation; target-name mismatch remains |
| `qryAtuStatusRodada` | `0x46F` | 3 | `StatusRodada`, `Fl_Interrompida`, `ID_Rodada` | binder SQL text exact; no Comm callsite |
| `sp_Chat` | `0x560` | 2 | `RETURN_VALUE`, `Cd_Sala` | no direct reference |
| `qryVerBolaSorteada` | `0x42B` | 2 | `Param1`, `Param2` | no direct reference |
| `qryVerStatusRodada` | `0x478` | 1 | `pID_Rodada` | binder SQL substring; result shape differs |
| `qryBuscaConfigRodada` | `0x45A` | 1 | `Param1` | no direct reference |
| `qryCadJogoRodadaAtual` | `0x4CD` | 1 | `pID_Rodada` | no direct reference |
| `qryAchaVlArrecRodada` | `0x528` | 1 | `pId_Rodada` | no direct reference |
| `sp_NovaRodada` | `0x3F3` | 3 | `RETURN_VALUE`, `Dt_IniRodada`, `Dt_IniSorteio` | dynamic ADO CommandText; binder signature diverges |
| `sp_AtuInfoRodada_Config` | `0x57A` | 2 | `RETURN_VALUE`, `Dt` | dynamic ADO CommandText; binder signature diverges |

The remaining six pending commands have zero parameter records in the extracted inventory: `qryCadConfigGeralPreVenda`, `qryBuscaVlConfigRodadaGeral`, `qryCadTipoJogada`, `qrySeleJogadorPreVenda`, `qryExcluirJogadorPreVenda`, and `qrySeleTodasCartelas`. This means only that the extracted DSX parameter-record scan did not associate records with those commands; it does not establish parameterless runtime behavior.

## 4. Priority interpretation

1. **Highest parameterized configuration candidates:** `qryAtuConfigRodada` (13), `qryAtuConfigGeralRodada` (11), `qryAtuConfigRodadRES` (10), and `qryAtuConfigGeralPreVenda` (9). Their parameter lists provide concrete field-name anchors for searching missing forms/modules and hidden binders, but the `ParamN` entries remain opaque.
2. **Status and lifecycle:** `qryAtuStatusRodada` (3) and `qryVerStatusRodada` (1) have related ADO binder SQL, but no DSX Comm callsites; preserve the distinctions in AUD-956.
3. **Stored procedure contracts:** `sp_BolaSorteada`, `qryInserirGanhadorRodada`, `sp_ProvaveisCartelas_OLD`, `sp_VenderCartelasPreVenda`, `sp_Chat` need authoritative server procedure provenance and native caller evidence. The DSX target names must not be normalized to similarly named binder procedures.
4. **Dynamic ADO paths:** `sp_NovaRodada` and `sp_AtuInfoRodada_Config` are positively observed as `CommandText` literals in dynamic ADO binders, but those binders' parameter signatures differ from the DSX records; they are not proof of DataEnvironment CommDispId invocation.
5. **Zero-record commands:** inspect original DSX record boundaries and command text before assuming these six have no parameters.

## 5. Method and limitations

The parameter CSV originates from the byte-identical DSX blob documented in AUD-956: `cb29b8f2043ce0500117d80394c4c1df02243f5a`. Candidate fields `direction_candidate`, `type_candidate`, and `raw_size` are preserved in the source CSV but not promoted to confirmed ADO/SQL signatures. The new CSV joins command names, CommDispIds, RsDispIds, parameter counts/names, coverage class and binder VA without rewriting the source records.

No database, provider, COM object, executable, or DataEnvironment was activated. No SQL was executed. Absence of a callsite in the scanned corpus is not proof of unused code.

## Sources

- `AUD-941-DATAENVIRONMENT-DSX-COMMAND-INVENTORY-20270101.csv`
- `AUD-955-DSX-COMMAND-DISPID-NATIVE-CALLSITE-CROSSWALK-20270101.csv`
- `AUD-956-DSX-COMMAND-COVERAGE-MATRIX-20270101.csv`
- `AUD-956-DECOMPILER-BRANCH-DSX-PARAMETER-RECORDS-20270101.csv`
- `AUD-956-CROSS-BRANCH-DSX-PARAMETER-AND-ADO-BINDER-RECONCILIATION-20270101.md`
