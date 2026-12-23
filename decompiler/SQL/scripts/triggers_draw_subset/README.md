# Draw-relevant trigger source subset

The four definitions in this directory were extracted read-only from dbBingo_Origem_2004 on 2026-12-23. Their original SHA-256 values and normalized-source hashes are recorded in trigger_inventory_dbBingo_2004.json. The combined installation script is ../triggers_draw_subset_dbBingo.sql and explicitly selects the authorized dbBingo test copy.

Included core round/card triggers:

- tr_NovaRodada — fires on Rodadas INSERT and initializes round/card state.
- tr_CompraMeta — fires on Rodadas UPDATE and contains status-dependent accumulation/purchase branches.
- tr_Qt_BolasTotal — fires on Cartelas UPDATE and recalculates Qt_BolasTotal.
- tr_CartelasAUX — fires on Rodadas UPDATE when the status crosses 255 and snapshots Cartelas.

A names-only dependency scan of all 31 original trigger definitions identifies seven triggers that touch draw, card, round, winner, or prize tables. Three additional downstream triggers are not included as SQL source yet: tr_AtualizaVendidas (credential-keyword flag), tr_Premiacao, and tr_SacaPremiacao (prize/credit side effects). Four triggers in the full inventory contain credential-related keywords, and six reference external database names. The other 27 definitions remain unpublished pending separate dependency and sensitive-literal review. The JSON inventory preserves their names, parents, options, hashes, and review flags without publishing source text.

Never execute these scripts against dbBingo_Origem_2004. Use only a disposable dbBingo test copy and remove the triggers after a test.