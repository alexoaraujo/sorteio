# AUD-628 — Validação integrada Python, Qt e C# após AUD-627
Data: 2026-12-30

## Origem e isolamento
Branch validada: `docs/aud-242-form-descriptor-20261228`
Commit exato testado: `aa5e18096004b35b2f59c668125861a0a7199bd9`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`
Ambiente: `DESKTOP-C84FVAL`, cópia de validação isolada em `D:\PROJETO-AUDITORIA\_validation_AUD617`.
O clone foi sincronizado por fetch com a branch autorizada e checkout em branch local descartável `audit-validation`. Nenhuma gravação Git foi feita nessa cópia.

## Python headless
- Python `3.14.7`.
- `python -m compileall -q src tests`: exit 0.
- `python -m unittest discover -s tests -v`: **63 testes, 63 aprovados, 0 falhas/erros**, 0.024 s, exit 0.
- Os dois testes AUD-624 passaram:
  - ausência de `--confirm-write` impede instanciação do repositório;
  - ausência de connection string impede instanciação do repositório mesmo com confirmação.
- `SORTEIO_SQLSERVER_CONNECTION_STRING` foi removida do escopo Process antes da execução.

## Python Qt / PySide6
- PySide6 `6.12.1` detectado.
- `pip install -e . --no-deps` em `python_qt`: sucesso.
- `python -m compileall -q sorteio_qt tests`: exit 0.
- Primeira execução de discovery encontrou erro de importação em `test_ado_inventory`, pois o diretório pai do namespace `python_qt` não estava em `PYTHONPATH`. Os dois testes específicos da janela passaram nessa primeira execução.
- Corrigido somente o ambiente de execução, definindo `PYTHONPATH=<raiz do clone>;<raiz do clone>\python_qt`; nenhum fonte foi modificado para mascarar o problema.
- Reexecução completa: **10 testes, 10 aprovados, 0 falhas/erros**, 0.022 s, exit 0.
- Os testes cobriram o inventário ADO (8 casos), as três abas da janela e a ausência de imports diretos de adapters SQL em `window.py`.
- `QT_QPA_PLATFORM=offscreen`.
- Instalação e testes foram realizados sem dependências SQL e sem conexão.

## C# / .NET 8
- SDKs detectados: `8.0.428` e `10.0.405`.
- Build `Release` do projeto `net8.0`: sucesso, 0 warnings, 0 errors, 6.87 s, exit 0.
- Self-test com `--self-test`: exit 0; saída `OK: 6 casos de classificação + conversões VB6 + mapeamento RNG Single + LCG MSVBVM60 + sequência 90 bolas.`.
- A execução incluiu os novos casos de fronteira Int32 incorporados em AUD-627, pois o commit validado é `aa5e18096004b35b2f59c668125861a0a7199bd9`.

## Limpeza e integridade
- Removidos somente artefatos gerados na cópia isolada: `__pycache__`, `egg-info`, `bin` e `obj`.
- `git status --short` final vazio.
- HEAD local final permaneceu `aa5e18096004b35b2f59c668125861a0a7199bd9`.
- Nenhum arquivo-fonte foi alterado durante a validação.

## Limitações
- VB6 não compilado: ambiente/IDE VB6 não foi executado; shell continua limitado aos fontes recuperados.
- Testes Python e Qt são testes automatizados em ambiente Python 3.14.7/PySide6 6.12.1, não equivalência visual/funcional completa com o formulário VB6 original.
- C# validado no SDK .NET 8.0.428, além de runtime .NET 8 instalado anteriormente; nenhum teste acessou banco.

## Segurança
Nenhuma connection string foi usada. Nenhuma conexão SQL/Neon foi aberta; nenhuma procedure ou DML foi executado. Nenhum executável legado, `MSVBVM60.DLL`, OCX ou ActiveX foi carregado. Registry, workflows, `main` e a branch `decompiler` não foram alterados.

## Conclusão
Após AUD-627, foram executados com sucesso os 63 testes Python headless, os 10 testes da suíte Python Qt e o build/self-test C# .NET 8. O único erro observado na primeira tentativa Qt foi de configuração de caminho de importação e foi resolvido ajustando `PYTHONPATH`, com a suíte completa aprovada na repetição. O shell VB6 permanece não compilado e limitado ao que a evidência recuperada sustenta.
