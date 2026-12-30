USE [Sorteio_Validation_20261224];
GO
IF DB_NAME() <> 'Sorteio_Validation_20261224' RAISERROR('Wrong database',16,1);
GO
IF OBJECT_ID('dbo.RebuildTicket','U') IS NULL
BEGIN
 CREATE TABLE dbo.RebuildTicket(
  RoundId uniqueidentifier NOT NULL,
  TicketId uniqueidentifier NOT NULL,
  IsAssigned bit NOT NULL,
  CreatedAt datetime NOT NULL CONSTRAINT DF_RebuildTicket_Created DEFAULT(GETDATE()),
  CONSTRAINT PK_RebuildTicket PRIMARY KEY(RoundId,TicketId),
  CONSTRAINT FK_RebuildTicket_Round FOREIGN KEY(RoundId) REFERENCES dbo.RebuildDrawRound(RoundId)
 );
END;
GO
IF OBJECT_ID('dbo.RebuildTicketPosition','U') IS NULL
BEGIN
 CREATE TABLE dbo.RebuildTicketPosition(
  RoundId uniqueidentifier NOT NULL,
  TicketId uniqueidentifier NOT NULL,
  Ball tinyint NOT NULL,
  Position tinyint NOT NULL,
  CONSTRAINT PK_RebuildTicketPosition PRIMARY KEY(RoundId,TicketId,Ball),
  CONSTRAINT UQ_RebuildTicketPosition_Position UNIQUE(RoundId,TicketId,Position),
  CONSTRAINT CK_RebuildTicketPosition_Ball CHECK(Ball BETWEEN 1 AND 90),
  CONSTRAINT CK_RebuildTicketPosition_Position CHECK(Position BETWEEN 1 AND 15),
  CONSTRAINT FK_RebuildTicketPosition_Ticket FOREIGN KEY(RoundId,TicketId) REFERENCES dbo.RebuildTicket(RoundId,TicketId)
 );
END;
GO
IF OBJECT_ID('dbo.RebuildTicketProjection','U') IS NULL
BEGIN
 CREATE TABLE dbo.RebuildTicketProjection(
  RoundId uniqueidentifier NOT NULL,
  TicketId uniqueidentifier NOT NULL,
  SorteadoMask int NOT NULL,
  QtBolasLinha1 tinyint NOT NULL,
  QtBolasLinha2 tinyint NOT NULL,
  QtBolasLinha3 tinyint NOT NULL,
  QtBolasTotal tinyint NOT NULL,
  QtBolasLinhaProvavel tinyint NOT NULL,
  QtLinhasFechadas tinyint NOT NULL,
  UpdatedAt datetime NOT NULL CONSTRAINT DF_RebuildTicketProjection_Updated DEFAULT(GETDATE()),
  CONSTRAINT PK_RebuildTicketProjection PRIMARY KEY(RoundId,TicketId),
  CONSTRAINT CK_RebuildTicketProjection_Mask CHECK(SorteadoMask BETWEEN 0 AND 32767),
  CONSTRAINT CK_RebuildTicketProjection_Counts CHECK(QtBolasLinha1<=5 AND QtBolasLinha2<=5 AND QtBolasLinha3<=5 AND QtBolasTotal<=15 AND QtBolasLinhaProvavel<=5 AND QtLinhasFechadas<=3),
  CONSTRAINT FK_RebuildTicketProjection_Ticket FOREIGN KEY(RoundId,TicketId) REFERENCES dbo.RebuildTicket(RoundId,TicketId)
 );
END;
GO
