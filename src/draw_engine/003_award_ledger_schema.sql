USE [Sorteio_Validation_20261224];
GO
IF DB_NAME() <> 'Sorteio_Validation_20261224' RAISERROR('Wrong database',16,1);
GO
IF OBJECT_ID('dbo.RebuildAwardBatch','U') IS NULL
BEGIN
 CREATE TABLE dbo.RebuildAwardBatch(
  BatchKey uniqueidentifier NOT NULL,
  RoundId uniqueidentifier NOT NULL,
  PhaseKey varchar(16) NOT NULL,
  TotalAmount decimal(19,4) NOT NULL,
  WinnerCount int NOT NULL,
  ShareAmount decimal(19,4) NOT NULL,
  RemainderAmount decimal(19,4) NOT NULL,
  CreatedAt datetime NOT NULL CONSTRAINT DF_RebuildAwardBatch_Created DEFAULT(GETDATE()),
  CONSTRAINT PK_RebuildAwardBatch PRIMARY KEY(BatchKey),
  CONSTRAINT FK_RebuildAwardBatch_Round FOREIGN KEY(RoundId) REFERENCES dbo.RebuildDrawRound(RoundId),
  CONSTRAINT CK_RebuildAwardBatch_Winners CHECK(WinnerCount>0),
  CONSTRAINT CK_RebuildAwardBatch_Phase CHECK(LEN(PhaseKey)>0)
 );
END;
GO
IF OBJECT_ID('dbo.RebuildAwardEntry','U') IS NULL
BEGIN
 CREATE TABLE dbo.RebuildAwardEntry(
  BatchKey uniqueidentifier NOT NULL,
  WinnerKey uniqueidentifier NOT NULL,
  Amount decimal(19,4) NOT NULL,
  CreatedAt datetime NOT NULL CONSTRAINT DF_RebuildAwardEntry_Created DEFAULT(GETDATE()),
  CONSTRAINT PK_RebuildAwardEntry PRIMARY KEY(BatchKey,WinnerKey),
  CONSTRAINT FK_RebuildAwardEntry_Batch FOREIGN KEY(BatchKey) REFERENCES dbo.RebuildAwardBatch(BatchKey),
  CONSTRAINT CK_RebuildAwardEntry_Amount CHECK(Amount>=0)
 );
END;
GO
