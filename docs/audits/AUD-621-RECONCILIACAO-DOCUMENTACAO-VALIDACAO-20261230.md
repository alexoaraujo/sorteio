# AUD-621 — Reconciliação da documentação de validação Python e C#
Data: 2026-12-30

## Escopo
Revisão de consistência entre os READMEs/traceability e as evidências posteriores AUD-613, AUD-616 e AUD-619. Foram corrigidas somente afirmações de status/contagem desatualizadas; nenhum código de runtime foi modificado.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `b4073314d1118f7567e42c3c907c95a9004e723b`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Divergências identificadas e corrigidas

### Python README
O README mantinha a contagem estática de 51 métodos `test_*` de AUD-591 como se fosse a árvore atual, e dizia que esses testes não haviam sido executados.
- AUD-591 é uma contagem histórica válida para aquele snapshot.
- AUD-619 registra execução posterior da suíte integral com 61 testes aprovados, 0 falhas/erros, Python 3.14.7.
- Atualizado o texto de instalação, validação isolada e limites para distinguir contagens históricas (50/51) do resultado executado mais recente (61 aprovados).

Arquivo `reconstruction/sorteio_python/README.md`:
- Commits das três atualizações: `1f544d003efe99e3f547f5261e32ca8a4d298765`, `de6971eff60cd798982fa1baecd00c2a917676a6`, `6e7d108597f57a6e3ee4ce6623635c610ff642a0`.
- Blob final: `64a08219325b47aa878a3387b2178d55740181e2`.
- 86 linhas.

### C# README e TRACEABILITY
Ambos ainda afirmavam que a validação ocorrera apenas com runtime .NET 10 e roll-forward, e que não havia runtime .NET 8 nativo.
- AUD-613 documenta corretamente a validação histórica .NET 10/roll-forward.
- AUD-616 posterior comprova SDK 8.0.428, runtime .NET 8.0.34, build Release com 0 avisos/erros e self-test aprovado sem roll-forward.
- Atualizados README e TRACEABILITY para apontar AUD-616 como evidência de referência e preservar AUD-613 como histórico anterior.

Arquivos:
- `reconstruction/sorteio_csharp/README.md`
  - commits: `de14fbe1a341e1041ea22bee0a5e3dda130cfa71`, `35a9f3048493c1cd26d0f70cb1c11fc811379771`.
  - blob final: `0f309034a935afad4b17435751b498c461360bdc`.
  - 80 linhas.
- `reconstruction/sorteio_csharp/TRACEABILITY.md`
  - commit: `b4073314d1118f7567e42c3c907c95a9004e723b`.
  - blob final: `9a1a15b3c269863aca25f9dce1e0fccf46649a89`.
  - 45 linhas.

## Verificação posterior
Readback dos três arquivos confirmou:
- Python README contém a referência aos 61 testes aprovados e distingue contagens históricas.
- C# README e TRACEABILITY mencionam SDK 8.0.428/runtime .NET 8.0.34 nativos.
- A afirmação antiga de que 51 métodos eram a árvore atual foi removida.
- HEAD da branch após as atualizações: `b4073314d1118f7567e42c3c907c95a9004e723b`.
- `main` permaneceu `3486c9400db51205f512681472efee71cd3ae342`.

## Limitações e segurança
Esta etapa foi documental. Não houve execução de build/testes; os resultados citados pertencem às evidências AUD-613/AUD-616/AUD-619. Nenhum SQL/banco/Neon foi acessado. Nenhuma procedure foi executada. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhum código Python, C#, VB6, workflow ou Registry foi alterado.

## Conclusão
Os documentos de entrada agora refletem o estado comprovado mais recente: Python 61/61 testes aprovados em AUD-619 e C# validado em .NET 8 nativo em AUD-616. Os resultados anteriores continuam preservados nos respectivos relatórios históricos, sem serem apresentados como validação atual.
