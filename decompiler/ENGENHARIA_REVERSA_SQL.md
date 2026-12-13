# Engenharia reversa SQL — primeira passagem

## Fonte

Strings UTF-16LE extraídas de `Sorteio.exe`. Elas demonstram que os comandos e nomes estão incorporados ao cliente, mas não provam que cada comando foi executado em todas as sessões.

## Objetos identificados

Tabelas e objetos referenciados incluem `Programacao`, `DiaUtil`, `BolasRodada`, `Rodadas_Pausadas`, `Usuarios`, `Rodadas`, `GanhadoresRodada`, `Jogador`, `Cartelas`, `Rodada_Jogadas`, `CadJogada`, `PreVenda_Config`, `Rodada_Config`, `PreVenda`, `PreReserva`, `CadFranquia`, `ParamEmpresa`, `Associado` e `Rodada_EmailGanhador`.

## Stored procedures referenciadas

Entre os nomes encontrados estão `sp_SORTEIO`, `dbo.sp_BolaSorteada`, `dbo.sp_NovaRodada`, `dbo.sp_Provaveis`, `dbo.sp_CompraCartelas`, `dbo.sp_IniciaVenda`, `dbo.sp_Chat`, `dbo.sp_AtuInfoRodada_Config`, `sp_PausaRodada`, `sp_FinalizaRodada` e `sp_Creditos`.

## Lacunas

Não há schema, DDL, backup, procedures, triggers, views ou índices no arquivo de origem. Os parâmetros e os efeitos das procedures não podem ser considerados recuperados até obter os scripts ou um backup autorizado do banco.
