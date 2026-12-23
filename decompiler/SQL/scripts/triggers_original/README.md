# Original trigger definitions

All 31 active trigger definitions were extracted from dbBingo_Origem_2004 using read-only sys.triggers/sys.sql_modules queries on 2026-12-23. Each file preserves the source definition, ANSI_NULLS and QUOTED_IDENTIFIER options, original SHA-256, and an explicit USE dbBingo guard so it targets only the authorized test copy. Do not execute these files against dbBingo_Origem_2004.

The source review found no credential/connection-string keywords inside string literals, no long high-entropy non-space string-literal candidates, and no dynamic SQL trigger definitions. Four definitions contain credential-related terms only as SQL identifiers/column names. Six definitions reference external dbVideoBingo objects and may not be runnable without that database.

Only the four core round/card triggers in ../triggers_draw_subset_dbBingo.sql were installed and tested together with dbo.sp_SORTEIO. Three additional draw-related triggers (tr_AtualizaVendidas, tr_Premiacao, tr_SacaPremiacao) require separate side-effect and dependency tests. The files here are source preservation, not approval to install all triggers at once.
