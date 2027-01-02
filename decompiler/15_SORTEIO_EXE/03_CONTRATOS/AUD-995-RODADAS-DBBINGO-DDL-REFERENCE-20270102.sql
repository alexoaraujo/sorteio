-- AUD-995 evidence extract only. NOT a migration. DO NOT execute against any database.
-- Source table DDL: D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tables_dbBingo.sql
-- Source SHA-256: f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50
-- Source type DDL: D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tipos_dbBingo.sql
-- Source type SHA-256: e0c316dd6c478363d5685daaa19022fb120186dd810f5038eb0c4b8d67f5954a
-- Manifest: reconstruction/dbBingo-schema-manifest.json; snapshot_date=2026-12-24
-- SQL Server: Microsoft SQL Server 2008 R2 SP3 (10.50.6220.0)
-- The original source files are UTF-16LE. The excerpts below preserve the SQL statements.
-- This file is a reference extract for static reconciliation, not a complete database schema.

CREATE TABLE [dbo].[Rodadas](
	[ID_Rodada] [int] IDENTITY(1,1) NOT NULL,
	[Dt_IniRodada] [datetime] NOT NULL,
	[Hr_IniRodada] [char](8) NULL,
	[Dt_FimRodada] [datetime] NULL,
	[Hr_FimRodada] [char](8) NULL,
	[Cd_Rodada] [int] NOT NULL,
	[Qt_Jogadores] [int] NOT NULL,
	[Qt_Cartelas] [int] NOT NULL,
	[Qt_BolaMaxima] [int] NOT NULL,
	[Qt_BolaSuperBingo] [int] NOT NULL,
	[CartInicial] [int] NOT NULL,
	[CartFinal] [int] NOT NULL,
	[Vl_Cartela] [money] NOT NULL,
	[Vl_Linha] [money] NOT NULL,
	[Vl_Bingo] [money] NOT NULL,
	[Vl_Acumulado] [money] NOT NULL,
	[Vl_SuperBingo] [money] NOT NULL,
	[Qt_BolasLinha] [int] NOT NULL,
	[Qt_BolasBingo] [int] NOT NULL,
	[StatusRodada] [tinyint] NOT NULL,
	[Fl_Estornada] [dbo].[TP_FLAG] NULL,
	[Cd_UsuEstorno] [char](4) NULL,
	[Vl_Serie] [money] NOT NULL,
	[TipoSerie] [tinyint] NOT NULL,
	[Qt_CartJogador] [int] NOT NULL,
	[Dt_IniSorteio] [datetime] NULL,
	[Tempo_Ini_Rodada] [varchar](10) NULL,
	[Tempo_Fim_Venda] [varchar](10) NULL,
	[Fl_ValorPremioFixo] [dbo].[TP_FLAG] NULL,
	[TipoRodada] [tinyint] NOT NULL,
	[Vl_IR] [money] NULL,
	[Vl_Meta] [money] NULL,
	[Vl_Clube] [money] NULL,
	[Vl_ReceitaBruta] [money] NULL,
	[Status] [int] NULL,
	[Cd_Caixa] [int] NULL,
	[Fl_Interrompida] [dbo].[TP_FLAG] NOT NULL,
	[ID_Programacao] [int] NULL,
 CONSTRAINT [PK_Rodadas] PRIMARY KEY CLUSTERED 
(
	[ID_Rodada] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO

-- All 22 DEFAULT constraints found for dbo.Rodadas in the source snapshot.
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Qt_Jogador]  DEFAULT (0) FOR [Qt_Jogadores]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Qt_Cartelas]  DEFAULT (0) FOR [Qt_Cartelas]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Qt_BolaMaxima]  DEFAULT (0) FOR [Qt_BolaMaxima]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Qt_BolaSuperBingo]  DEFAULT (0) FOR [Qt_BolaSuperBingo]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_CartInicial]  DEFAULT (0) FOR [CartInicial]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_CartFinal]  DEFAULT (0) FOR [CartFinal]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Vl_Cartela]  DEFAULT (0) FOR [Vl_Cartela]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Vl_Linha]  DEFAULT (0) FOR [Vl_Linha]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Vl_Bingo]  DEFAULT (0) FOR [Vl_Bingo]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Vl_Acumulado]  DEFAULT (0) FOR [Vl_Acumulado]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Vl_SuperBingo]  DEFAULT (0) FOR [Vl_SuperBingo]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Qt_BolasLinha]  DEFAULT (0) FOR [Qt_BolasLinha]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Qt_BolasBingo]  DEFAULT (0) FOR [Qt_BolasBingo]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_StatusRodada]  DEFAULT (0) FOR [StatusRodada]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Fl_Estornada]  DEFAULT (0) FOR [Fl_Estornada]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Vl_Serie]  DEFAULT (0) FOR [Vl_Serie]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_TipoSerie]  DEFAULT (1) FOR [TipoSerie]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Qt_CartJogador]  DEFAULT (10) FOR [Qt_CartJogador]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Dt_IniSorteio]  DEFAULT (3 / 30 / 2001) FOR [Dt_IniSorteio]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Fl_ValorPremioFixo]  DEFAULT (0) FOR [Fl_ValorPremioFixo]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_TipoRodada]  DEFAULT (0) FOR [TipoRodada]
GO
ALTER TABLE [dbo].[Rodadas] ADD  CONSTRAINT [DF_Rodadas_Fl_Interrompida]  DEFAULT (0) FOR [Fl_Interrompida]
GO

-- User-defined type used by two Rodadas columns.
CREATE TYPE [dbo].[TP_FLAG] FROM [smallint] NOT NULL
GO
