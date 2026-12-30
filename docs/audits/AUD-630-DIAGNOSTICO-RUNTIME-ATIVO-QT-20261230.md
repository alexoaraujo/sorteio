# AUD-630 — Diagnóstico de runtime ativo na aplicação Qt
Data: 2026-12-30

## Origem
Branch: `docs/aud-242-form-descriptor-20261228`
Commit validado: `6e8790b5973492df3e988c30ecdac47a3ea4a4a7`
`main`: `3486c9400db51205f512681472efee71cd3ae342`

## Implementação
1. Novo módulo `python_qt/sorteio_qt/runtime_diagnostics.py`, blob `5dd8ff3420b720e4712b56e3d5be90d333053971`, 25 linhas.
   - Dataclass imutável `RuntimeDiagnostics`.
   - Função `collect_runtime_diagnostics()` obtém `platform.python_version()`, `PySide6.__version__` e `qVersion()`.
   - Sem rede, leitura de arquivos, imports de repositórios ou SQL.
2. `python_qt/sorteio_qt/window.py`, blob `8c0b47e4b21a4a4d8b785422b8ab25f3dfe6b706`, 118 linhas.
   - A aba Validação mostra as versões efetivamente carregadas no processo.
   - O rótulo tem objectName `runtimeDiagnostics` e texto selecionável.
   - A contagem Qt foi atualizada para 11 testes aprovados.
3. `python_qt/tests/test_window.py`, blob `05919aef3e6972a3a5ee9dbfc66a1064766ca3b2`, 61 linhas.
   - Novo teste verifica que as três versões não estão vazias e aparecem no rótulo dentro da aba Validação.
   - Mantém verificações das três abas e isolamento dos adapters SQL.
4. `python_qt/README.md`, blob `21e7de148149e7f15142f0d0ed3762f6c0a4b5b1`, 42 linhas.
   - Mantém escopo de shell sem integração SQL; descreve diagnóstico local de runtime.

## Validação executada
Ambiente remoto: `DESKTOP-C84FVAL`; clone de validação `D:\PROJETO-AUDITORIA\_validation_AUD617`; branch local descartável `audit-validation`; sincronizado exatamente com `6e8790b5973492df3e988c30ecdac47a3ea4a4a7`.
- Python 3.14.7 e PySide6 6.12.1.
- `QT_QPA_PLATFORM=offscreen`.
- `PYTHONPATH` apontando para a raiz do repositório e `python_qt`.
- `python -m compileall -q sorteio_qt tests`: sucesso.
- `python -m unittest discover -s tests -v`: **11 testes aprovados, 0 falhas/erros**, 0.031 s, exit 0.
- Os oito testes de inventário ADO e os três testes de janela passaram.
- A suíte foi reexecutada depois do ajuste para garantir que o diagnóstico apareça especificamente na aba Validação.
- `git status --short` final vazio; HEAD local permaneceu `6e8790b5973492df3e988c30ecdac47a3ea4a4a7`.

## Resultados anteriores preservados
- Python headless: AUD-628 registrou 63/63 testes aprovados no commit `aa5e18096004b35b2f59c668125861a0a7199bd9`. Fontes headless não foram alterados nesta etapa.
- C#: AUD-628 registrou build Release e self-test .NET 8.0.428 aprovados após os casos Int32 de AUD-627. Código C# não foi alterado nesta etapa.
- VB6: sem compilação ou validação IDE; shell/DTO continuam sem designer original, FRX ou contratos COM completos.

## Segurança
Nenhuma connection string foi definida na validação Qt. Nenhuma conexão SQL/Neon, procedure ou DML. Nenhum executável legado, `MSVBVM60.DLL`, OCX, ActiveX, Registry ou workflow foi acessado/alterado. `main` e `decompiler` preservadas.

## Conclusão
A aplicação Qt agora identifica dinamicamente as versões do runtime ativo na aba Validação, sem acoplar a GUI a infraestrutura externa. Os 11 testes Qt passaram após a alteração. Python headless e C# mantêm os resultados previamente registrados, pois seus fontes permaneceram inalterados. A compilação VB6 continua pendente por ausência do ambiente/artefatos originais.
