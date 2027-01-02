-- AUD-996 evidence extract only. NOT a migration. DO NOT execute against any database.
-- Source: D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tables_dbBingo.sql
-- Source SHA-256: f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50
-- Manifest: reconstruction/dbBingo-schema-manifest.json; snapshot_date=2026-12-24
-- Exact UTF-16LE source statements transcribed to UTF-8 evidence fixture.
-- No primary key or unique constraint appears in this CREATE TABLE block.

CREATE TABLE [dbo].[Rodada_Config](
	[Vl_Cartela] [money] NULL,
	[Vl_Serie] [money] NULL,
	[Vl_Linha] [money] NULL,
	[Vl_Bingo] [money] NULL,
	[Vl_Acumulado] [money] NULL,
	[Vl_SuperBingo] [money] NULL,
	[Qt_BolaMaxima] [smallint] NULL,
	[TipoSerie] [tinyint] NULL,
	[Qt_CartJogador] [int] NULL,
	[Fl_ValorPremioFixo] [dbo].[TP_FLAG] NOT NULL,
	[TipoRodada] [tinyint] NOT NULL,
	[Fl_HabilitarPreVenda] [dbo].[TP_FLAG] NOT NULL,
	[Dt_ProxTurno] [datetime] NULL,
	[Dt_IniProxSorteio] [datetime] NULL
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Rodada_Config] ADD  CONSTRAINT [DF_Rodada_Config_Fl_ValorPremioFixo]  DEFAULT (0) FOR [Fl_ValorPremioFixo]
GO
ALTER TABLE [dbo].[Rodada_Config] ADD  CONSTRAINT [DF_Rodada_Config_TipoRodada]  DEFAULT (0) FOR [TipoRodada]
GO
ALTER TABLE [dbo].[Rodada_Config] ADD  CONSTRAINT [DF_Rodada_Config_Fl_HabilitarPreVenda]  DEFAULT (0) FOR [Fl_HabilitarPreVenda]
GO
