# AUD-931 - Cross-branch SQL candidate for sp_SORTEIO and FimRodada semantics

Date: 2027-01-01
Current branch: `reconstruction/vb6-source-parser-20261230`
Candidate SQL branch: `decompiler` at `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`
Catalog audit branch: `audit/dbbingo-origem-2004-20261215` at `676640f6769edf5c572ab3751fb934d3bc69eaf7`.

## 1. Candidate SQL artifacts and provenance

The `decompiler` branch contains these SQL files:

| Path | Bytes | SHA-256 | Git blob |
|---|---:|---|---|
| `decompiler/SQL/scripts/dbo.sp_SORTEIO.StoredProcedure.sql` | 11,144 | `612e559e3a48d45bb033988e8acb910aa05612ac9fea5ab58b8549972023dfc9` | `af78b61a4615bdac3428502ca7d1c13f6d5cc490` |
| `decompiler/SQL/scripts/dbo.sp_SORTEIO_Ganhadores.StoredProcedure.sql` | 11,096 | `7bd370f17e45e03e5ea2d14a54135e0ecae1db654b0c6501624cf69511986ccb` | `b6dab9661aa2141b6ab7c4e8f392bbde166bb8e8` |
| `decompiler/SQL/scripts/schema_dbBingo_2004.sql` | 431,178 | `58e9ad380095b5b29ccb3a1aec01b623346d472a49aed33c6ae2a2520516413d` | `bd9ee06d43ce9c04a6534a5e85ca7847bfb5edb2` |

The two standalone procedure files were added by commit `fe0a47cb6f5e20c94b329853c5ade76a1d67080e` (2026-12-22, message `Add files via upload`, `script 2`). The schema script was added by `7c45d9326eb41e6732e578a57a1ba4f45de79e43` (2026-12-22, `Add files via upload`, `script 3`). Their headers say `USE [dbBingo]` and script date `12/16/2026 15:51:05`.

No source database ID, server export manifest, or signed provenance accompanies these uploads. The database name `dbBingo` differs from the separately audited `dbBingo_Origem_2004` (DBID 8). Therefore these are **candidate/reference SQL bodies**, not yet certified as the exact original definitions used by `Sorteio.exe`.

## 2. Strong structural concordance with dbBingo_Origem_2004 catalog

The catalog audit branch reports `dbBingo_Origem_2004`, SQL Server 2008 R2 SP3 (`10.50.6220.0`), 41 stored procedures, 8 views, 3 scalar functions, 2 inline table-valued functions, 2 rules, and 31 triggers. It records:

- `dbo.sp_SORTEIO`, object_id `5390`, 7 parameters, body status `REEXPORT_REQUIRED_SQLCMD_TRUNCATED`.
- `dbo.sp_SORTEIO_Ganhadores`, object_id `5355`, 6 parameters, body status `REEXPORT_REQUIRED_SQLCMD_TRUNCATED`.
- The PAYLOAD export had 253 chunks, but 107 were truncated/unverifiable; all 85 SQL module bodies (41 procedures, 31 triggers, 8 views, 5 functions) remained partial.

The cross-branch comparison found:

- **41/41** procedure names in `schema_dbBingo_2004.sql` match the 41 procedure names in the `dbBingo_Origem_2004` catalog (37 parameterized + the four catalogued no-parameter procedures).
- **37/37** parameterized procedure signatures match after normalizing SQL type aliases `integer` -> `int` and SQL Server `text` metadata length 16 (text pointer representation).
- The candidate schema contains 8 views, 5 functions, and 2 rules, matching the catalog's counts (3 scalar + 2 inline functions).
- `sp_SORTEIO` matches all seven catalog parameters by name, SQL type, max length and direction: `@Id_Rodada int`, `@BolaSorteada tinyint`, `@Cancelar int`, outputs `@Cd_Jogada int`, `@Qt_JogadoresParaBater int`, `@Cartela varchar(255)`, `@FimRodada smallint`.
- `sp_SORTEIO_Ganhadores` matches all six catalog parameters by name, SQL type, max length and direction: `@ID_Rodada int`, `@BolaNum int`, outputs `@Cd_Jogada int`, `@Qt_JogadoresParaBater int`, `@Cartela varchar(255)`, `@FimRodada smallint`.

The schema script does not include `CREATE TRIGGER` statements (0 found), while the catalog has 31 triggers. It is therefore not a complete database export even though the procedure/function/view/rule inventory and parameter signatures strongly match. This concordance supports a likely common schema/build lineage, but does not resolve the `dbBingo` versus `dbBingo_Origem_2004` source identity.

## 3. Candidate server-side behavior

### `sp_SORTEIO`

The candidate body:

- Computes the next `BolaNum` as count of non-cancelled `BolasRodada` rows for `ID_Rodada` plus one.
- Reads `Rodadas.StatusRodada`.
- If `@Cancelar = 0`, updates `Cartelas` bitmaps and per-line counters using `IndiceBolas.Pos`, then inserts a row into `BolasRodada` with `Fl_Cancelada=0`.
- Otherwise, reverses the bitmap/counters and sets `BolasRodada.Fl_Cancelada=-1` for the selected ball.
- Calls `sp_SORTEIO_Ganhadores` and forwards all four output parameters.

### `sp_SORTEIO_Ganhadores`

The candidate body:

- Uses `StatusRodada=11` for the Bingo branch and `StatusRodada=10` for the Linha branch.
- Returns `Qt_JogadoresParaBater` as the count one short of the relevant prize condition (14 for Bingo, 4 for Linha); when the prize is achieved it sets the output to `-1`, inserts winner rows, and updates the corresponding round prize-ball field.
- Initializes `@FimRodada=0`.
- Only after a prize (`@Fl_BateuJogo=-1`) checks for another `Rodada_Jogadas` row with `Fl_Jogou=0` and `Cd_Jogada<>255`.
  - If such a row exists, it sets `@FimRodada=0` and outputs that `Cd_Jogada`.
  - Otherwise it sets `@FimRodada=-1`, outputs `Cd_Jogada=255`, and sets `Rodadas.StatusRodada=255`.
- The client receives `FimRodada` and, when nonzero, calls `FinalizarRodada` (AUD-917).

Thus, in this candidate body, `FimRodada=-1` is not simply ?there are no more games? in every circumstance: it is set when a prize has been detected and no next unplayed game (excluding sentinel `255`) exists. Without a detected prize, the output remains zero.

## 4. Client compatibility and important conflict

The candidate procedure signatures align with the ADO binder documented in AUD-915/AUD-917:

| Parameter | Client ADO contract | Candidate SQL type | Assessment |
|---|---|---|---|
| `ID_Rodada` | `adInteger`, Input | `int` | match |
| `BolaSorteada` | `adUnsignedTinyInt`, Input | `tinyint` | match |
| `Cancelar` | `adInteger`, Input; initial Variant is `VT_BOOL` | `int` | type match; provider conversion not executed |
| `Cd_Jogada` | `adInteger`, Output; copyback to I2 | `int` Output | match |
| `Qt_JogadoresParaBater` | `adInteger`, Output; copyback to I2 | `int` Output | match |
| `Cartela` | `adVarChar(255)`, Output | `varchar(255)` Output | match |
| `FimRodada` | `adInteger`, Output; `__vbaBoolVar` copyback | `smallint` Output | numeric conversion plausible; no provider test |

The candidate's `@FimRodada` values `0` and `-1` are compatible with VB6 Boolean false/true conventions and the native branch, but the database/provider conversion was not tested.

**Potential cross-artifact inconsistency:** `qryBuscaJogoRodada` in the DSX filters `Rodada_Jogadas.Fl_Jogou=0` (AUD-926). In the candidate `sp_SORTEIO_Ganhadores`, after choosing the next unplayed `@Cd_Jogada`, the final statement updates `Rodada_Jogadas.Fl_Jogou=-1` for that same `@Cd_Jogada`. If both artifacts describe the same version and execution path, this would make the selected next row ineligible for the DSX query on its next read. This may be a legacy logic defect, a stale/different SQL version, or a missing state transition elsewhere; it is not resolved here. Do not silently ?correct? the SQL or assume the candidate body is authoritative.

## 5. Recovery classification

- Client callsite, seven ADO parameters, copyback, and `FimRodada` branch: statically recovered (AUD-915/AUD-917).
- Candidate SQL bodies: available on another branch and strongly concordant with the catalog's 41-procedure inventory and 37 parameter signatures.
- Exact original body for `dbBingo_Origem_2004`: **not certified**; the origin catalog payload explicitly marks both procedure bodies truncated/unverifiable.
- Exact source identity of the candidate SQL (`dbBingo` versus `dbBingo_Origem_2004`): unresolved.
- Server-side transaction, runtime execution success, and provider coercions: not tested.

The candidate SQL is useful for semantic hypotheses and cross-checking, but must not be copied into the reconstructed VB6 source as if it were proven original, nor counted as 100% recovered server-side source.

## Sources

- `origin/decompiler` at `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`: SQL files and schema script listed above.
- `origin/audit/dbbingo-origem-2004-20261215` at `676640f6769edf5c572ab3751fb934d3bc69eaf7`: `DBBINGO_ORIGEM_2004_CATALOGO_AUDIT_20261215.md`, `DBBINGO_ORIGEM_2004_CATALOGO_SUMMARY_20261215.json`, `DBBINGO_ORIGEM_2004_PARAMETERS_20261215.csv`, `DBBINGO_ORIGEM_2004_MODULOS_REEXPORT_PENDENTES_20261215.csv`.
- AUD-915, AUD-916, AUD-917, AUD-926, AUD-928, AUD-903.
