# R64 — reconciliação dos contratos ADO com o schema disponível

Data: 2026-12-21  
Branch: `decompiler`  
Método: leitura de relatórios de contrato ADO, CSV de parâmetros e inventário read-only do MDF/schema. Nenhuma conexão ao SQL Server foi aberta e nenhuma procedure foi executada.

## 1. Contrato por bola — `sp_SORTEIO`

O CSV `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv` registra sete parâmetros:

| Parâmetro | Tipo ADO | Direção | Observação |
|---|---|---|---|
| ID_Rodada | adInteger | Input | ID da rodada |
| BolaSorteada | adUnsignedTinyInt | Input | bola atual |
| Fl_Cancelar | adInteger | Input | o cliente fornece um Variant Boolean; conversão no provider/SQL não testada |
| Cd_Jogada | adInteger | Output | o cliente converte para inteiro de 16 bits |
| Qt_JogadoresParaBater | adInteger | Output | o cliente converte para inteiro de 16 bits |
| Cartela | adVarChar(255) | Output | BSTR copiado de volta |
| FimRodada | adInteger | Output | o cliente converte para Boolean |

A combinação de tipos ADO e copyback foi recuperada estaticamente. Ainda não é contrato completo do servidor: faltam tipos SQL físicos, nulabilidade, precisão, comportamento NULL, limites, semântica e corpo T-SQL.

## 2. Schema de MDF disponível

O relatório `17_BASE_CONHECIMENTO/DBBINGO_MDF_SCHEMA_AUDIT.md` identifica um MDF SQL Server 2008 R2 (versão interna 661), 177 tabelas e 1.279 colunas. O inventário registra:
- 0 páginas de dados de usuário e estimativa de 0 linhas;
- 0 índices não-heap;
- 0 views e 0 procedures de usuário no catálogo exportado;
- nenhum dado de usuário foi exportado;
- o arquivo de log separado foi referenciado, mas não fornecido;
- nenhuma operação ATTACH/recovery/DBCC foi executada.

O fingerprint normalizado do schema foi comparado com o Neon e resultou em correspondência exata de nomes, ordem e tipos normalizados para 177 tabelas/1.279 colunas. Essa correspondência de schema não prova que o MDF seja o banco operacional correspondente ao build do executável, nem fornece procedures ou dados.

## 3. Tabelas e colunas relevantes presentes no subset

O arquivo `dbbingo_mdf_dsx_schema.json` contém apenas nomes de colunas para nove tabelas relevantes:

- `Rodadas`: identificador, datas/horas, status, flags, contadores, parâmetros de rodada e valores monetários.
- `Rodada_Config`: preços, prêmios, limite de bolas, tipo de série/rodada e datas de próximo turno.
- `BolasRodada`: Chave, ID_Rodada, BolaNum, BolaSorteada, Fl_Cancelada.
- `GanhadoresRodada`: ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela, Fl_Cancelada, Vl_Premio.
- `Rodada_Jogadas`: ID_Rodada, Cd_Jogada, Ordem, Fl_Jogou.
- `Cartelas`: identificador, 16 posições de bola, indicadores/contadores de linhas e jogador.
- `CadJogada`: código e descrição da jogada.
- `PreVenda` e `PreVenda_Config`: pré-venda e valores/configuração.

O JSON é explicitamente um subset de nomes de colunas; não o tratar como DDL completo. Os tipos/nullability/constraints devem ser obtidos do catálogo original correspondente.

## 4. Fronteira cliente/servidor

O cliente prepara e executa `sp_SORTEIO`, mas o material disponível não contém o corpo T-SQL. O MDF consultado também não exporta procedures. Portanto, continuam desconhecidos:
- quais tabelas são gravadas pela procedure;
- como são gerados Chave e BolaNum;
- como Fl_Cancelar é convertido e aplicado;
- como são calculados Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada;
- se há transação, rollback, locks, idempotência ou proteção concorrente.

A tabela `BolasRodada` no schema não é prova de que `sp_SORTEIO` a atualize; os parâmetros do cliente não incluem Chave nem BolaNum.

## 5. Consequência para a implementação Python/Qt

Não implementar SQL hipotético para simular `sp_SORTEIO`. Manter `RoundRepository` como interface abstrata. O adaptador real deve aguardar:
1. backup/restauração consistente da mesma versão;
2. definição T-SQL das procedures;
3. DDL integral e constraints/triggers;
4. teste de contrato em cópia descartável, com dados sintéticos;
5. validação de parâmetros Input/Output e semântica de NULL/erro/timeout.

## 6. Evidência necessária para desbloqueio

Prioridade:
- backup `.BAK` correspondente ao ambiente e build;
- ou MDF e LDF correspondentes, copiados e restaurados em instância isolada compatível;
- ou scripts históricos de instalação/upgrade contendo CREATE/ALTER PROCEDURE;
- export read-only de `sys.sql_modules`, parâmetros, triggers, índices e constraints a partir de uma restauração isolada.

Não anexar/reparar os arquivos originais nem executar os scripts de inspeção em produção.

## 7. Resultado

**R64: contrato cliente recuperado; persistência server-side BLOQUEADA.**

O contrato ADO e um subset de schema são evidência suficiente para definir interfaces e preparar testes, mas não para escrever um adaptador SQL funcional ou afirmar equivalência operacional. R63 permanece scaffold não validado. A próxima etapa R65 deve reconciliar a sequência de consumo/estado com as evidências de chamada do PE e especificar a camada de timers Qt sem executar operações de sorteio.
