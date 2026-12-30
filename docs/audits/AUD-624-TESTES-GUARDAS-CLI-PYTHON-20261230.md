# AUD-624 — Cobertura das guardas de escrita da CLI Python
Data: 2026-12-30

## Escopo
Adição de testes unitários para as duas barreiras identificadas em AUD-623. O objetivo é provar que a CLI não instancia `SorteioRepository` sem confirmação explícita e não instancia o repositório quando a connection string está ausente.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `b28125e3894f5c107ed57aac17026a4ff307e863`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Alteração
Arquivo: `reconstruction/sorteio_python/tests/test_cli.py`
- Commit da alteração: `0a6234a6ea3b44682f901a376c1125d422d8872a`
- Blob: `b2a4271a19a7c0593ed42fa9eb0975ab47ce5ab6`
- 65 linhas.
- `test_missing_confirmation_blocks_repository_construction`: fornece connection string sintética, omite `--confirm-write`, espera `SystemExit(2)` e afirma `SorteioRepository.assert_not_called()`.
- `test_missing_connection_string_blocks_repository_construction`: fornece `--confirm-write`, limpa o ambiente de teste, espera `SystemExit(2)` e afirma `SorteioRepository.assert_not_called()`.

Os testes usam mocks e não chamam provider nem conexão. O arquivo foi relido após a escrita e os dois testes estão presentes.

## Resultado e limitação
A cobertura estática dos dois gates foi acrescentada. **A suíte não foi executada nesta etapa**, pois a quota operacional do Desktop Commander está esgotada. Portanto, não declarar os testes novos aprovados até execução offline em ambiente Python.
A última execução integral comprovada antes desta alteração permanece AUD-619: 61 testes aprovados no commit indicado naquele relatório. Essa contagem não inclui os dois testes recém-adicionados.

## Segurança
Nenhuma conexão SQL/Neon foi aberta; nenhuma procedure/DML foi executada. Nenhum código de produção foi modificado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhum workflow ou Registry foi alterado.

## Conclusão
As duas barreiras de escrita agora possuem testes unitários dedicados no código-fonte. O resultado de execução permanece pendente; a CLI não foi invocada contra banco real.
