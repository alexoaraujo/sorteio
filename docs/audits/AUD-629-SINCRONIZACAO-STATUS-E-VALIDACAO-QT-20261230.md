# AUD-629 — Sincronização de status e validação final da GUI Qt
Data: 2026-12-30

## Origem
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `92bf7b77aa297f933e2ac28cfeb6bf6861b4e72d`
`main`: `3486c9400db51205f512681472efee71cd3ae342`

## Atualização de interface e documentação
1. `python_qt/sorteio_qt/window.py` — blob `53f89334f36d0ae63142112dddece4e170d1633f`, 102 linhas. A aba Validação deixou de exibir a contagem histórica de 61 testes e agora apresenta 63 testes Python, 10 testes Qt, resultado C# .NET 8 e limitação VB6.
2. `python_qt/README.md` — blob `48e29e8d993537393e4732bcc3611c57537c66f6`, 42 linhas. Atualizado para refletir a instalação editável, execução offscreen e 10/10 testes aprovados em AUD-628.
3. `reconstruction/sorteio_python/README.md` — blob `006497efcb22cd5103375ce410caf0b6a88c08c5`, 91 linhas. AUD-628 e 63 testes aprovados tornam-se a última execução integral registrada; os 61 de AUD-619 ficam como snapshot histórico.
4. `reconstruction/sorteio_csharp/README.md` — blob `b62c73d7401d0a6ea6c536988db7538b141c8996`, 85 linhas. Registra que AUD-628 executou o self-test após os casos Int32 de AUD-627.

Todos os quatro arquivos foram relidos após escrita e os hashes/contagens confirmados.

## Validação da alteração Qt
A cópia isolada foi sincronizada com o commit `92bf7b77aa297f933e2ac28cfeb6bf6861b4e72d`, em branch local descartável `audit-validation`.
- Python `3.14.7`, PySide6 `6.12.1`.
- `QT_QPA_PLATFORM=offscreen`.
- `PYTHONPATH` incluiu a raiz do repositório e `python_qt`.
- `python -m compileall -q sorteio_qt tests`: sucesso.
- `python -m unittest discover -s tests -v`: **10/10 testes aprovados**, 0 falhas/erros, 0.026 s, exit 0.
- Os oito testes do inventário ADO e os dois testes da janela passaram.
- A alteração validada na janela foi somente a atualização do texto de status; os testes estruturais passaram novamente após a alteração.

## Validações relacionadas
AUD-628 registra, no commit anterior `aa5e18096004b35b2f59c668125861a0a7199bd9`:
- Python headless: 63/63 testes, compileall sucesso.
- C#: build Release .NET 8.0.428, 0 avisos/0 erros, self-test exit 0.
- Qt: 10/10 testes, PySide6 6.12.1.
Nesta etapa somente o módulo Qt e documentação foram alterados; código headless Python e código C# não foram modificados depois do commit validado em AUD-628.

## Limpeza e segurança
Artefatos gerados da execução Qt foram removidos. `git status --short` na cópia isolada ficou vazio e HEAD permaneceu `92bf7b77aa297f933e2ac28cfeb6bf6861b4e72d`. Nenhuma connection string foi definida; nenhum SQL/Neon, procedure ou DML foi executado. Nenhum binário legado, MSVBVM60.DLL, OCX ou ActiveX foi carregado. VB6 continua sem compilação/IDE validada.

## Conclusão
A tela Qt e os READMEs agora refletem o estado de validação atual, sem contagens obsoletas. A suíte Qt foi reexecutada após a alteração da tela e passou integralmente. Os resultados Python headless e C# permanecem válidos para os respectivos fontes inalterados desde AUD-628.
