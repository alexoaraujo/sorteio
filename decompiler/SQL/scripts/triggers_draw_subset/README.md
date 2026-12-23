# Draw-relevant trigger source subset

The four definitions in this directory were extracted read-only from dbBingo_Origem_2004 on 2026-12-23. Their SHA-256 values are recorded in trigger_inventory_dbBingo_2004.json. The combined installation script is ../triggers_draw_subset_dbBingo.sql and explicitly selects the authorized dbBingo test copy.

Included triggers:

- tr_NovaRodada — fires on Rodadas INSERT and initializes round/card state.
- tr_CompraMeta — fires on Rodadas UPDATE and contains status-dependent accumulation/purchase branches.
- tr_Qt_BolasTotal — fires on Cartelas UPDATE and recalculates Qt_BolasTotal.
- tr_CartelasAUX — fires on Rodadas UPDATE when the status crosses 255 and snapshots Cartelas.

Only these four draw-relevant definitions are published as SQL source. The other 27 trigger definitions were extracted and hashed locally, but are not included here pending separate review of credential-related keywords and external database dependencies. The JSON inventory preserves their names, parents, options, hashes, and review flags without publishing their source text.

Never execute these scripts against dbBingo_Origem_2004. Use only a disposable dbBingo test copy and remove the triggers after a test.