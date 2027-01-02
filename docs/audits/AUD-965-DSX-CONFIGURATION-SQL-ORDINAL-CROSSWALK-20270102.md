# AUD-965 - DSX configuration command SQL/parameter ordinal crosswalk

Date: 2027-01-02
Branch: `reconstruction/vb6-source-parser-20261230`
Reference branch: `origin/decompiler` (DSX blob SHA-1 `cb29b8f2043ce0500117d80394c4c1df02243f5a`)

## Scope and result

This audit deepens AUD-964 for the four parameter-heavy configuration commands. It joins the embedded DSX SQL text, placeholder count/order, and serialized parameter records. It does **not** recover a native caller or prove runtime binding.

The four commands have exact SQL/placeholder cardinality agreement with their DSX parameter-record counts:

| CommDispId | Command | SQL placeholders | DSX parameter records | SQL target sequence |
|---|---|---:|---:|---|
| `0x46D` | `qryAtuConfigRodadRES` | 10 | 10 | nine `Rodadas` assignments, then `ID_Rodada` predicate |
| `0x4E6` | `qryAtuConfigGeralPreVenda` | 9 | 9 | nine `PreVenda_Config` assignments |
| `0x4E8` | `qryAtuConfigGeralRodada` | 11 | 11 | eleven `Rodada_Config` assignments |
| `0x556` | `qryAtuConfigRodada` | 13 | 13 | twelve `Rodadas` assignments, then `ID_Rodada` predicate |

## Ordinal reconciliation

- `qryAtuConfigGeralRodada` and `qryAtuConfigRodada` preserve semantic parameter names in the serialized records. Those names match the SQL assignment order; the final `ID_Rodada` is the WHERE parameter in the latter.
- `qryAtuConfigRodadRES` and `qryAtuConfigGeralPreVenda` preserve only `Param1..Param10` / `Param1..Param9`. Their ordinal SQL targets can be stated from the ordered placeholders, but the original parameter names cannot be recovered from those labels alone. The ordinal-to-column mapping is therefore `SQL_ORDINAL_ONLY`, not a recovered original parameter name.
- Parameter records also preserve numeric direction/type/size candidates. This audit carries the serialized type-code and size fields without converting them to runtime ADO types or asserting provider behavior.

## Binder/callsite status

`DSX_INDIRETAS_BINDERS.csv` contains five indirect binder correlations: `0x478` -> `004A7BA0`, `0x3F3` -> `004A11E0`, `0x46F` -> `004A9530`, and two `0x57A` sites -> `004A4860`. None is one of the four configuration commands above. The native crosswalk files retain these four configuration commands as `pending_designer_call` / `no_corroborated_site_in_current_scan`. SQL/ordinal agreement does not change that classification.

The recovered `frmConfigGeralRodada` listing contains field reads/assignments for values such as `Vl_Cartela`, `Vl_Serie`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `Qt_CartJogador` and `TipoSerie`. This is compatible form/configuration context, but no verified native call from that form to CommDispId `0x4E8` or `0x556` was found in the inspected crosswalk. Do not infer a hidden dispatch target from matching field names.

## Reproducible source artifacts

- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DSX_COMANDOS_COMPLETO.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DSX_PARAMETROS_COMPLETO.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DSX_PARAMETROS_REGISTROS.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DSX_INDIRETAS_BINDERS.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DSX_COMANDOS_XREF_CANDIDATOS.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DSX_PENDENTES_EVENTSINK_V3.csv`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DSX_SEM_RECORDSET_V2.csv`

## Limitations

No DSX/DSR/PE source bytes were changed. No database, SQL, COM, provider, or executable was activated. No command was promoted to confirmed runtime use. The SQL strings are static embedded client metadata; no SQL execution or database schema validation was performed. `ParamN` labels remain opaque. Candidate type/direction/size metadata is not a confirmed runtime signature. Absence of a direct callsite in the scanned corpus does not prove dead code.

### Addendum AUD-978 — qryAtuConfigGeralRodada manual path

O handler cmdAtualizar_UnknownEvent_9 (0047BCB0) constrói UPDATE Rodada_Config e executa por ADODB.Connection.Execute em 0047CC08. As 11 colunas/ordinais do DSX qryAtuConfigGeralRodada (0x4E8) coincidem exatamente com as primeiras 11 atribuições do SQL manual; este acrescenta Fl_HabilitarPreVenda e Dt_ProxTurno. A correlação é manual_connection_execute_column_superset_match, não chamada direta do Command designer. Ver AUD-978.
