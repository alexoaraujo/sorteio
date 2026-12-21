# R70 — consolidação das portas e testes do coordenador

Data: 2026-12-21  
Branch: `decompiler`

## Objetivo

Consolidar os contratos de infraestrutura do protótipo Python, tornar os testes compatíveis com importação como pacote e acrescentar testes isolados para o coordenador de rodadas.

## Alterações publicadas

1. `decompiler/python_qt/ports.py`
   - Passa a ser a fonte canônica de `AuthorizationPort`, `ClockPort` e `RoundRepository`.
   - Corrige import para pacote relativo.
   - Mantém `DrawRepository` como protocolo compatível, derivado do contrato de rodada.
2. `decompiler/python_qt/ports_v2.py`
   - Reduzido a reexportação temporária dos três contratos canônicos, evitando duas definições divergentes.
3. `decompiler/python_qt/round_coordinator.py`
   - Importa contratos diretamente de `ports.py`.
   - Mantém autorização legítima como dependência obrigatória e anterior à preparação da rodada.
4. `README.md`
   - Documenta a estrutura atual, limites e comando único de execução a partir da raiz.
5. Testes existentes
   - Ajustados para importar `python_qt.*` com `PYTHONPATH=decompiler`.
6. `tests/test_round_coordinator.py`
   - Fakes em memória para relógio, autorização e repositório.
   - Casos para autorização negada sem escrita, início, sorteio, pausa/retomada/cancelamento, pré-condição inválida, falha de preparação e finalização.
   - Não acessa SQL Server, COM, VB6, executável ou autorização real.
7. Workflow `.github/workflows/python-qt-prototype-tests.yml`
   - Compila a árvore Python e executa os testes a partir da raiz do repositório, com `PYTHONPATH=decompiler`.

## Verificação estática

- A branch foi consultada antes das alterações; o HEAD inicial era `2fe200d1c1715820f86811e8151db009652c24b3`.
- As alterações foram aceitas pelo GitHub Contents API em commits sequenciais.
- O último commit de código/testes publicado nesta etapa é `1af54d55370531a294e38ab3def02fa476492e90`.
- A consulta de execuções do workflow para esse commit retornou lista vazia. Portanto, não há execução CI confirmada e não se declara que os testes passaram.
- Os testes são especificações executáveis, mas permanecem pendentes de execução em Python 3.11.
- Nenhum banco, procedure, executável ou tela de autorização foi executado.

## Revisão do extrator SQL

O script `decompiler/11_SQL/EXTRAIR_CONTRATOS_PROCEDURES_READONLY.sql` consulta catálogos (`sys.procedures`, `sys.parameters`, `sys.tables`, `sys.columns`, índices, FKs e triggers) e não invoca procedures nem contém DML/DDL de alteração.

Compatibilidade com SQL Server 2008 R2 foi considerada na inspeção dos catálogos utilizados. A execução efetiva ainda depende de uma cópia isolada da base e de permissão de leitura de metadados. Em SQL Server, metadados de definição podem não estar visíveis sem `VIEW DEFINITION`; definições protegidas/encrypted não serão recuperadas. A coluna `default_value` não deve ser interpretada como prova de defaults T-SQL efetivos: para parâmetros T-SQL, o catálogo pode não expor o valor padrão como texto.

## Pendências que permanecem

- Executar workflow e corrigir eventuais falhas reais.
- Executar testes em ambiente local Python 3.11.
- Confirmar contratos com os corpos T-SQL reais da mesma versão da base.
- Definir idempotência, timeouts ambíguos, transações e recuperação antes de implementar repositório SQL.
- Testar PySide6 e temporizadores em ambiente gráfico.
- Validar transições com evidência de servidor antes de homologação.

## Próxima etapa sugerida — R71

Executar os testes em CI, cobrir falhas de execução/finalização e adicionar validação de domínio para valores de bola e resultados do servidor, sem inventar regras ainda não confirmadas pelo legado. Continuar a extração read-only de contratos SQL somente quando houver cópia isolada da base correspondente.
