# AUD-626 — Testes estruturais da janela Python Qt
Data: 2026-12-30

## Escopo
Adição de testes para a camada PySide6 criada em AUD-625. Cobertura pretendida: abas documentadas e isolamento da janela em relação aos adapters SQL.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `487c452c8982abf21e9fc2eac675711d106ee053`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Alterações
1. `python_qt/tests/test_window.py`
   - Commit: `4379d70aca078734b345d2268d911d1fcc4d8627`
   - Blob: `5ce4d79a7d982561f76088f80951a597f9c00b04`
   - 45 linhas.
   - Testa existência e rótulos das três abas, título da janela e ausência de imports diretos de módulos de repository/pyodbc/SqlClient em `window.py`.
   - Define `QT_QPA_PLATFORM=offscreen` para permitir execução em ambiente sem display.
2. `python_qt/README.md`
   - Commit: `487c452c8982abf21e9fc2eac675711d106ee053`
   - Blob: `52f16ae9c5c9b9c1a42c65ee0a491530d75e92b8`
   - Documenta comando `python -m unittest discover -s tests -v` e o escopo dos testes.

## Validação
Readback GitHub confirmou o teste e a documentação. **Nenhum teste Qt foi executado nesta etapa**: a quota operacional do Desktop Commander permanece esgotada e a disponibilidade de PySide6 no ambiente remoto não foi confirmada. O uso de `offscreen` é configuração do teste, não evidência de execução bem-sucedida.

## Segurança
Os testes não criam conexão nem invocam procedure. Nenhum SQL/Neon foi acessado; nenhum DML foi executado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhum código VB6 ou C# foi modificado.

## Conclusão
A camada Qt agora possui testes estruturais automatizados para serem executados quando houver ambiente PySide6 disponível. O shell continua deliberadamente sem ações de negócio ou integração SQL. A aprovação em runtime permanece pendente.
