# R73 — diagnóstico e correção da execução Qt headless

Data: 2026-12-23  
Branch: `integration/p0-descriptor-clean-20261222`

## Resultado observado

O run `51233888262`, no commit `5be035bc1dcfa8a8f5a3b1e83ef8ef66430926d4`, concluiu com falha exclusivamente na importação do módulo de teste Qt:

```
ImportError: libEGL.so.1: cannot open shared object file: No such file or directory
```

A evidência do log mostra:
- instalação de PySide6: sucesso;
- `compileall`: sucesso;
- testes ADO: sucesso;
- testes do coordenador de rodada: sucesso;
- testes estruturais de SenhaMes: sucesso;
- testes do domínio: sucesso;
- módulo `test_senha_mes_dialog`: não importado devido à biblioteca nativa ausente.

Portanto, essa execução não demonstra falha de lógica no diálogo; demonstra dependência nativa ausente no runner Ubuntu.

## Correção aplicada

O workflow instala antes do PySide6 as bibliotecas de runtime:
- `libegl1`
- `libgl1`
- `libxkbcommon-x11-0`
- `libdbus-1-3`

O ambiente continua usando `QT_QPA_PLATFORM=offscreen`. A alteração foi publicada no commit `e726a56236504b897fd562c6edae62da020ee6d0`.

## Validação pendente

Novo run `51234843548` foi observado como `queued` no momento deste registro. Não declarar homologação até que:
1. o job conclua;
2. os testes de diálogo sejam efetivamente descobertos e executados;
3. todos os testes terminem sem erro.

## Limites

Esta etapa valida apenas ciclo de vida da interface com texto sintético. Não implementa, calcula, testa ou revela qualquer mecanismo de autorização mensal. Nenhum executável ou componente binário legado foi executado ou alterado.
