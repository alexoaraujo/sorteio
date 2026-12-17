# REV16 — análise cruzada de 15_SORTEIO_EXE/02_CODIGO

Data: 2026-12-17
Branch: decompiler
Escopo: leitura estática de fontes recuperadas; nenhum binário foi executado, nenhum objeto ADO foi instanciado e nenhuma consulta foi enviada a banco.

## 1. Escopo verificado

Diretório analisado:
decompiler/vb decompiler/REFERENCIAS/15_SORTEIO_EXE/02_CODIGO

Grupos efetivamente lidos:
- ADO: BINDERS_CORPOS_E_ERROS.md, BINDER_CACHE_AND_ERRORS.md, basQryBingoContratos.bas, basAdoCopybacksRecuperados.bas, basRetornosADORecuperados.bas, basFinalizaRodadaRecuperado.bas, basBindersConsultaRecuperados.bas, basBindersComandoRecuperados.bas.
- Inicialização: MAIN_RECONSTRUCAO.md.
- SQL: ROTINAS_SQL/PROCEDIMENTOS_RECONSTRUCAO.md.
- Sorteio: REVISAO_PRIORITARIA_ESTADO.md e INICIA_FINALIZA_RODADA.md.
- DataEnvironment: REVISAO_DE_CALL_GRAPH.md.

A árvore contém também módulos de formulários, rotinas, catálogos DSX e revisões adicionais. Esta revisão não afirma auditoria linha a linha de cada arquivo do diretório inteiro.

## 2. Inicialização e conexão — correlação com REV15

MAIN_RECONSTRUCAO.md registra que Main (004ACC40) chama IniVarConexao (00485DD0), configura o provider SQLOLEDB, verifica falha de conexão e encerra em caso de erro; em seguida chama Dt_Servidor (004A1DE0), lê a data do servidor para o global 004DC284, consulta CadFranquia e guarda Cd_Franquia em 004DC280.

Isso complementa REV15:
- REV15 recuperou o armazenamento e a montagem da string de conexão no Registro pela IniVarConexao.
- REV16 liga a inicialização a um caminho de abertura/validação de conexão no Main.
- O provider SQLOLEDB é identificado no documento de reconstrução; não foi verificada a cadeia completa de propriedades da conexão nem a autenticação efetiva.
- O nome de servidor e o banco padrão identificados em IniVarConexao são defaults de configuração, não prova de endpoint atualmente operacional.
- Nenhum segredo ou string integral de conexão é reproduzido.

Status: fluxo estático de inicialização/conexão melhor correlacionado; conexão em runtime ainda não testada.

## 3. Contratos ADO recuperados

basQryBingoContratos.bas consolida 16 entradas por VA, com texto SQL ou nome de procedure, tipo de operação e parâmetros. A classificação TipoComando=4 identifica os comandos como stored procedures no adaptador reconstruído; TipoComando=1 identifica comandos textuais; TipoComando=0 representa Recordset.Open com texto SQL. A fonte comenta expressamente que TipoComando=0 não é CommandTypeEnum recuperado.

### 3.1 Stored procedures identificadas e contratos de parâmetros

| VA | Procedure | Parâmetros recuperados | Estado do corpo T-SQL |
|---|---|---|---|
| 0049EF10 | sp_SORTEIO | ID_Rodada, BolaSorteada, Fl_Cancelar (entrada); Cd_Jogada, Qt_JogadoresParaBater, Cartela, FimRodada (saída) | Não recuperado |
| 004A11E0 | sp_NovaRodada | Cd_Rodada, Dt_IniSorteio (entrada) | Não recuperado |
| 004A3EE0 | sp_FinalizaRodada | ID_Rodada (entrada) | Não recuperado |
| 004A4860 | sp_AtuInfoRodada_Config | Data, Id_Programacao, Cd_Rodada (InputOutput) | Não recuperado |
| 004A5D70 | sp_EfetivaCompraCartelas | Cd_Jogador, Qt, Fl_VendaAntecipada, Fl_ProcessandoPreReserva | Não recuperado |
| 004AA570 | sp_InterrompeRodada | ID_Rodada | Não recuperado |
| 004AAF50 | sp_RestartaVendaRodada | ID_Rodada | Não recuperado |
| 004AB930 | sp_AtuTempoRodada | ID_Rodada | Não recuperado |
| 004A9530 | Atualização textual de Rodadas | StatusRodada, Fl_Interrompida, ID_Rodada | Texto SQL recuperado |

A matriz de parâmetros é evidência de contratos ADO/call-sites e não recupera a implementação armazenada no SQL Server. Os quatro parâmetros Output de sp_SORTEIO têm copybacks em VA identificados no código e em basAdoCopybacksRecuperados.bas. sp_AtuInfoRodada_Config tem três parâmetros InputOutput com copybacks.

### 3.2 Consultas SQL textuais recuperadas

| VA / Binder | SQL ou operação |
|---|---|
| 004A1DE0 / Dt_Servidor | SELECT getDate() as Dt_Atual |
| 004A25E0 / rsPausa | Consulta de Rodadas_Pausadas com LEFT JOIN Usuarios e filtro ID_Rodada |
| 004A3230 / sp_AtualizaSituacaoProgramacao | UPDATE Programacao SET Situacao = ? WHERE Data = ? |
| 004A7190 / rsAcompProgramacao | SELECT TOP 8 de Programacao, com joins para descrições de tipo/situação |
| 004A7BA0 / VerStatusRodada | SELECT de StatusRodada por ID_Rodada e getDate() |
| 004A8C20 / rsQtJogadorRodada | COUNT(DISTINCT Cd_Jogador) em Cartelas não nulo |
| 004AC310 / rsInfoRodadaAtual | SELECT TOP 1 da rodada mais recente |

Observação: rsPausa, rsAcompProgramacao e outros textos são strings reconstruídas a partir de referências e fluxo; a presença no módulo não significa que foram executados nesta revisão.

## 4. Ciclo de sorteio — evidência e limites

### 4.1 sp_SORTEIO

O binder 0049EF10 é identificado como sp_SORTEIO, CommandType 4, com sete parâmetros. Quatro são Output e recebem copyback. O índice ADO documenta dois caminhos de Execute (criação ou reutilização de Command) e handlers de erro associados. Não se pode inferir a semântica dos valores de saída nem o algoritmo do sorteio sem o corpo T-SQL ou execução controlada com dados de teste.

### 4.2 Nova rodada

O binder 004A11E0 cria/reutiliza Command sp_NovaRodada, preenche Cd_Rodada e Dt_IniSorteio e executa. A chamada no fluxo de IniciaRodada está condicionada a arg_C=0 e ao retorno verdadeiro do slot +7C0. A semântica de negócio desse slot ainda não está nomeada com segurança.

### 4.3 Finalização e prêmios

O binder 004A3EE0 executa sp_FinalizaRodada com ID_Rodada. O fluxo cliente também percorre ganhadores e prepara um UPDATE em Jogador.Premios por jogador; o módulo recuperado é montagem offline, não execução. Há inserção em Rodada_EmailGanhador pelo Command +B4 quando um membro tardio +3AC retorna não zero; o significado do membro/condição permanece não resolvido.

O corpo T-SQL de sp_FinalizaRodada, sp_NovaRodada e sp_Creditos continua não recuperado. Serviço de email também permanece pendente. Não há prova de transação atômica, idempotência, crédito exatamente uma vez ou consistência entre a procedure e o UPDATE cliente.

## 5. DataEnvironment e contratos DSX

REVISAO_DE_CALL_GRAPH.md descreve um grafo conservador, com critérios restritos de CALL e slots COM, e explicita que não é CFG completo nem cobre callbacks, aliases e todas as chamadas indiretas. Para a rotina 004D1D50, o grafo liga FinalizarRodada a sp_FinalizaRodada, Dt_Servidor, VerHorarioSorteio e IniciaRodada, mas não prova os ramos realizáveis em todas as condições.

O relatório também distingue DSX 057A e binder 004A4860: apesar de nomes próximos, os contratos de parâmetros são diferentes. Não unificar os dois por semelhança textual.

Os comandos de designer e os comandos runtime têm coberturas distintas. Os documentos registram comandos ainda pendentes e não autorizam afirmar que todos os comandos DSX estejam reconstruídos.

## 6. Impacto na análise de conexão e senha

A evidência de 02_CODIGO é coerente com a arquitetura recuperada:
1. IniVarConexao lê/grava configuração no Registro.
2. Main prepara/verifica a conexão e seleciona SQLOLEDB.
3. Os binders usam conexão injetada em ActiveConnection e criam/reutilizam Commands/Recordsets.
4. As operações ADO expõem nomes de procedures, SQL textual, parâmetros, direções e alguns copybacks.

Ainda não está demonstrado:
- O valor efetivo do servidor/banco em uma instalação original.
- Se o segredo no Registro está cifrado em todos os caminhos e se a conversão é byte a byte idêntica ao runtime VB6.
- A abertura bem-sucedida de conexão com SQL Server real.
- Os corpos T-SQL das procedures.
- A integridade transacional e a semântica de negócio das operações.

Não usar meta.ini auxiliar como fonte; a configuração comprovada continua sendo o fluxo GetSetting/SaveSetting do Registro, conforme REV15.

## 7. Correções e cautelas para reconstrução

- Os módulos bas*Recuperado.bas são adaptadores offline, em muitos casos com dependências de mocks; não são automaticamente substitutos executáveis do código de produção.
- Não executar os adaptadores contra banco de produção. Eles explicitamente evitam instanciar ADO real.
- TipoComando=0 no contrato é marcador local de Recordset.Open, não enum ADO.
- Os nomes de procedures não fornecem os corpos T-SQL.
- CALL graph, tabelas de slots e parâmetros são evidências parciais, não CFG/execução completa.
- Preservar endereços VA e proveniência por módulo para não fundir contratos semelhantes.

## 8. Estado consolidado

| Alvo | Situação após REV16 |
|---|---|
| Registro e montagem de conexão em IniVarConexao | Confirmado estaticamente (REV15) |
| Main chama IniVarConexao e prepara provider SQLOLEDB | Confirmado no índice de reconstrução |
| Dt_Servidor consulta GETDATE | SQL textual recuperado |
| Contratos ADO de procedures e parâmetros | Recuperados parcialmente por VA |
| SQL textual de consultas/updates listados | Recuperado estaticamente |
| Corpos T-SQL de procedures centrais | Pendente |
| Conexão SQL real | Não testada |
| Autenticação e compatibilidade CRIPTO em runtime | Pendente |
| Fluxos transacionais/idempotência | Não demonstrados |
| Execução dos testes de equivalência | Não demonstrada nesta revisão |

Marco 05 permanece PARTIAL. Marco 06 permanece BLOCKED.

## 9. Próxima sequência técnica prioritária

P0:
1. Recuperar o corpo T-SQL de sp_SORTEIO, sp_NovaRodada, sp_FinalizaRodada, sp_Creditos e procedures auxiliares a partir de backups, scripts, MDF/LDF, DACPAC, dumps ou instância autorizada.
2. Correlacionar os nomes dos parâmetros ADO com sys.parameters/definições reais, sem assumir que os nomes do binder equivalem aos nomes no servidor.
3. Rastrear a abertura da conexão em Main até a chamada COM/ADO e recuperar propriedades efetivas do provider, sem publicar segredos.
4. Resolver o significado do slot +7C0 e do membro tardio +3AC no ciclo de nova rodada/fila de email.
5. Executar testes apenas em VM isolada, com cópia de banco descartável e mocks para os adaptadores offline.

P1:
6. Fechar a cobertura dos comandos DSX pendentes e correlacionar cada comando a binder/call-site ou classificar como não localizado.
7. Recuperar handlers VBGuard/Resume e copybacks por procedimento antes de declarar equivalência.
8. Construir testes de contrato para parâmetros ADO, cache, Recordset e tratamento de Null/Variant, sem depender de banco de produção.
