# R69 — integração contínua para o protótipo Python

Data: 2026-12-21  
Branch: `decompiler`

## Workflow criado

`.github/workflows/python-qt-prototype-tests.yml` executa, em push/PR para a branch `decompiler` quando arquivos do protótipo mudarem:
1. Python 3.11;
2. `compileall` no pacote `decompiler/python_qt`;
3. `unittest discover` na pasta `tests`.

A suíte não importa o adaptador Qt, portanto não exige PySide6 para os testes unitários do domínio/contrato ADO. A etapa compileall valida sintaxe sem importar dependências externas.

## Estado de execução

A consulta ao GitHub Actions para o commit do workflow não retornou execução associada. Portanto, o workflow está versionado, mas **não há resultado de CI** a declarar. Não afirmar que os testes passaram.

## Próximo desbloqueio

A execução depende de um evento de push/PR reconhecido pelo GitHub Actions. Depois disso, verificar o resultado do job e corrigir falhas de import/sintaxe. A homologação SQL continua separada e exige catálogo/procedures da base correspondente.
