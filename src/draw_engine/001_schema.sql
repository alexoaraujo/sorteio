/*
  Isolated draw-engine schema.
  Target: Sorteio_Validation_20261224 ONLY.
  SQL Server 2008 R2 compatible. No legacy tables are modified.
*/
USE [Sorteio_Validation_20261224];
GO
IF OBJECT_ID('dbo.RebuildDrawProjection','U') IS NULL
BEGIN
  CREATE TABLE dbo.RebuildDrawProjection (
    RoundId uniqueidentifier NOT NULL,
    SeqIndex tinyint NOT NULL,
    Ball tinyint NOT NULL,
    IsActive bit NOT NULL CONSTRAINT DF_RebuildDrawProjection_Active DEFAULT(1),
    CONSTRAINT PK_RebuildDrawProjection PRIMARY KEY (RoundId, SeqIndex),
    CONSTRAINT CK_RebuildDrawProjection_Ball CHECK (Ball BETWEEN 1 AND 90)
  );
END;
GO
IF OBJECT_ID('dbo.RebuildDrawEvent','U') IS NULL
BEGIN
  CREATE TABLE dbo.RebuildDrawEvent (
    IdempotencyKey uniqueidentifier NOT NULL,
    RoundId uniqueidentifier NOT NULL,
    SeqIndex tinyint NOT NULL,
    Ball tinyint NOT NULL,
    EventState varchar(10) NOT NULL,
    CreatedAt datetime NOT NULL CONSTRAINT DF_RebuildDrawEvent_Created DEFAULT(GETDATE()),
    CancelledAt datetime NULL,
    CONSTRAINT PK_RebuildDrawEvent PRIMARY KEY (IdempotencyKey),
    CONSTRAINT UQ_RebuildDrawEvent_RoundIndex UNIQUE (RoundId, SeqIndex),
    CONSTRAINT CK_RebuildDrawEvent_Ball CHECK (Ball BETWEEN 1 AND 90),
    CONSTRAINT CK_RebuildDrawEvent_State CHECK (EventState IN ('ACTIVE','CANCELLED'))
  );
END;
GO
IF OBJECT_ID('dbo.RebuildDrawSequence','U') IS NULL
BEGIN
  CREATE TABLE dbo.RebuildDrawSequence (
    RoundId uniqueidentifier NOT NULL,
    SeqIndex tinyint NOT NULL,
    Ball tinyint NOT NULL,
    CONSTRAINT PK_RebuildDrawSequence PRIMARY KEY (RoundId, SeqIndex),
    CONSTRAINT UQ_RebuildDrawSequence_Ball UNIQUE (RoundId, Ball),
    CONSTRAINT CK_RebuildDrawSequence_Index CHECK (SeqIndex BETWEEN 0 AND 89),
    CONSTRAINT CK_RebuildDrawSequence_Ball CHECK (Ball BETWEEN 1 AND 90)
  );
END;
GO
IF OBJECT_ID('dbo.RebuildDrawRound','U') IS NULL
BEGIN
  CREATE TABLE dbo.RebuildDrawRound (
    RoundId uniqueidentifier NOT NULL,
    RoundState varchar(10) NOT NULL,
    NextIndex tinyint NOT NULL,
    SequenceHash varbinary(32) NOT NULL,
    CreatedAt datetime NOT NULL CONSTRAINT DF_RebuildDrawRound_Created DEFAULT(GETDATE()),
    CONSTRAINT PK_RebuildDrawRound PRIMARY KEY (RoundId),
    CONSTRAINT CK_RebuildDrawRound_State CHECK (RoundState IN ('ACTIVE','COMPLETE','CANCELLED')),
    CONSTRAINT CK_RebuildDrawRound_NextIndex CHECK (NextIndex BETWEEN 0 AND 90)
  );
END;
GO
/* Guard against accidental targeting of any other database. */
IF DB_NAME() <> 'Sorteio_Validation_20261224'
  RAISERROR('Refusing to install isolated draw schema outside validation database.',16,1);
GO

/* Referential integrity: every event/projection must match a persisted sequence slot. */
IF NOT EXISTS (SELECT 1 FROM sys.key_constraints WHERE name='UQ_RebuildDrawSequence_SlotBall')
  ALTER TABLE dbo.RebuildDrawSequence ADD CONSTRAINT UQ_RebuildDrawSequence_SlotBall UNIQUE (RoundId,SeqIndex,Ball);
GO
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_RebuildDrawSequence_Round')
  ALTER TABLE dbo.RebuildDrawSequence ADD CONSTRAINT FK_RebuildDrawSequence_Round
  FOREIGN KEY (RoundId) REFERENCES dbo.RebuildDrawRound(RoundId);
GO
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_RebuildDrawEvent_Sequence')
  ALTER TABLE dbo.RebuildDrawEvent ADD CONSTRAINT FK_RebuildDrawEvent_Sequence
  FOREIGN KEY (RoundId,SeqIndex,Ball) REFERENCES dbo.RebuildDrawSequence(RoundId,SeqIndex,Ball);
GO
IF NOT EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name='FK_RebuildDrawProjection_Sequence')
  ALTER TABLE dbo.RebuildDrawProjection ADD CONSTRAINT FK_RebuildDrawProjection_Sequence
  FOREIGN KEY (RoundId,SeqIndex,Ball) REFERENCES dbo.RebuildDrawSequence(RoundId,SeqIndex,Ball);
GO

/* Atomic audit trail: one DRAW and at most one CANCEL record per event. */
IF OBJECT_ID('dbo.RebuildDrawAudit','U') IS NULL
BEGIN
  CREATE TABLE dbo.RebuildDrawAudit (
    AuditId bigint IDENTITY(1,1) NOT NULL,
    IdempotencyKey uniqueidentifier NOT NULL,
    RoundId uniqueidentifier NOT NULL,
    SeqIndex tinyint NOT NULL,
    Ball tinyint NOT NULL,
    ActionType varchar(10) NOT NULL,
    CreatedAt datetime NOT NULL CONSTRAINT DF_RebuildDrawAudit_Created DEFAULT(GETDATE()),
    CONSTRAINT PK_RebuildDrawAudit PRIMARY KEY (AuditId),
    CONSTRAINT UQ_RebuildDrawAudit_EventAction UNIQUE (IdempotencyKey,ActionType),
    CONSTRAINT CK_RebuildDrawAudit_Action CHECK (ActionType IN ('DRAW','CANCEL')),
    CONSTRAINT FK_RebuildDrawAudit_Event FOREIGN KEY (IdempotencyKey)
      REFERENCES dbo.RebuildDrawEvent(IdempotencyKey)
  );
END;
GO
