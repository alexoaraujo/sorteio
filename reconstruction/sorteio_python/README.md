# Sorteio em Python — reconstrução incremental

O pacote contém o classificador parcial do frame 0x004D0750 e um adaptador SQL Server para o contrato recuperado de dbo.sp_SORTEIO.

## Instalação e testes

Python 3.10+ e ODBC Driver para SQL Server:

    python -m pip install -e .
    python -m unittest discover -s tests -v

Os testes de contrato não conectam ao banco. pyodbc é importado somente quando uma operação de banco é solicitada.

## Operação SQL protegida

Configure SORTEIO_SQLSERVER_CONNECTION_STRING com uma connection string ODBC válida. Não grave credenciais no repositório.

    python -m sorteio_frame_4d0750 register-ball --round 123 --ball 45 --cancel 0 --confirm-write

A operação chama dbo.sp_SORTEIO, que internamente chama dbo.sp_SORTEIO_Ganhadores. A procedure altera dados de rodada/cartelas e pode registrar ganhadores e prêmios. A confirmação --confirm-write é obrigatória. Não executar contra produção durante a auditoria.

## Contrato observado

Entradas: @Id_Rodada int, @BolaSorteada tinyint, @Cancelar int.

Saídas: @Cd_Jogada int OUTPUT, @Qt_JogadoresParaBater int OUTPUT, @Cartela varchar(255) OUTPUT, @FimRodada smallint OUTPUT.

O adaptador não inventa tabelas, não faz DML direto e não reimplementa regras SQL recuperadas. Usa ODBC/pyodbc; driver e configuração de servidor devem ser fornecidos pelo operador.

## Limites

A conexão, a procedure e qualquer gravação não foram executadas nesta auditoria. Validar em clone isolado com dados sintéticos. O contrato histórico do VB6 usa driver={SQL SERVER} e configurações lidas por GetSetting/SaveSetting; não foram recuperados host/login/senha nem provada a configuração efetiva em produção.

O classificador do frame é independente do adaptador de banco. A ordem aleatória VB6 ainda não foi reproduzida bit a bit.
