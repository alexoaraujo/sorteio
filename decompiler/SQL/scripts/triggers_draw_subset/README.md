# Core draw-trigger source subset

The four definitions in this directory were extracted read-only from dbBingo_Origem_2004 on 2026-12-23. Their original SHA-256 values and normalized-source hashes are recorded in trigger_inventory_dbBingo_2004.json. The combined installation script is ../triggers_draw_subset_dbBingo.sql and explicitly selects the authorized dbBingo test copy.

Included core round/card triggers:

- tr_NovaRodada — fires on Rodadas INSERT and initializes round/card state.
- tr_CompraMeta — fires on Rodadas UPDATE and contains status-dependent accumulation/purchase branches.
- tr_Qt_BolasTotal — fires on Cartelas UPDATE and recalculates Qt_BolasTotal.
- tr_CartelasAUX — fires on Rodadas UPDATE when the status crosses 255 and snapshots Cartelas.

All 31 original trigger definitions are preserved under ../triggers_original/. A names-only dependency scan identifies seven triggers that touch draw/card/round/winner/prize objects. Three additional downstream triggers are not included in this four-trigger test subset: tr_AtualizaVendidas, tr_Premiacao, and tr_SacaPremiacao. Six definitions reference external dbVideoBingo objects. Four definitions contain credential-related terms only as SQL identifiers/column names; no credential or connection-string string literals or long high-entropy literal candidates were found.

Never execute these scripts against dbBingo_Origem_2004. Use only a disposable dbBingo test copy and remove the triggers after a test.