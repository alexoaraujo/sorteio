# AUD-451 — Reconciliação do argumento cancelar nos CLIs

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Evidência

- Contrato observado nos adaptadores: `@Cancelar int`.
- Python `__main__.py`: `--cancel`, `type=int`; o repositório valida que o valor seja inteiro, sem restringir a 0/1.
- C# `Program.cs`: `int.Parse(...)` e encaminhamento para `RegisterBallAsync(..., int cancelar, ...)`; sem restrição a 0/1.
- A ajuda do CLI C# dizia `cancelar-0-ou-1`, embora o parser aceitasse qualquer Int32. A documentação estava mais restritiva que o código e que a assinatura SQL observada.

## Correção

Ajustada somente a mensagem de uso C# para `<cancelar-int>`. Não foi imposta validação 0/1 porque o domínio de negócio permitido não está demonstrado pelo contrato SQL disponível. O valor continua sujeito ao intervalo Int32 do parser C# e ao tipo `int` em Python.

## Outros controles observados

- Python usa argparse com inteiros; validação de faixa de `id_rodada` e `bola_sorteada` está no repositório.
- C# usa `int.Parse` para rodada e cancelar e `byte.Parse` para bola, portanto o tipo já restringe a bola a 0..255.
- Ambos exigem confirmação explícita de escrita e variável de ambiente de conexão.
- C# encaminha CancellationToken e trata Ctrl+C; Python é síncrono e não oferece cancelamento cooperativo nessa chamada.
- Ambos os CLIs omitem Cartela da saída textual após as correções anteriores.

## Readback

- `Program.cs`: blob `48aaf11f6ba851c702cec3f62c4baf1cba12b112`, 180 linhas.
- Correção de documentação foi relida pela API GitHub.

## Limites

Não foram executados os CLIs, `--self-test`, testes Python, build C# ou operação SQL. Não houve conexão a banco. Nenhuma regra de negócio foi alterada.
