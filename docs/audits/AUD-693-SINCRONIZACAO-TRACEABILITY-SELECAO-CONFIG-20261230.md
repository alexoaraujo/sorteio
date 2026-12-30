# AUD-693 — Sincronização: seleção de configuração

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Arquivos sincronizados

- VB6 `reconstruction/sorteio_vb6/TRACEABILITY.md`: blob `45d3d8bd8fa9122653b83642d56fe9b34bdc2fe4`, 175 linhas.
- C# `reconstruction/sorteio_csharp/TRACEABILITY.md`: blob `2783b40ab8b95d1c9d102838c659b17bee5dca04`, 108 linhas.
- Python `reconstruction/sorteio_python/TRACEABILITY.md`: blob `3c05e183d133e9ff3e9f4721e7feda0f83613518`, 85 linhas.

As três atualizações foram realizadas individualmente, cada uma com preflight do HEAD e blob, branch explícita e readback integral exato.

## Limites sincronizados

- A tela de seleção consulta `Programacao` por data e apresenta `Dt`, `Cd_Rodada`, `ID_Programacao` e `Fl_Cancelou`.
- A confirmação delega o efeito final a slot COM `+2B4h` não identificado.
- O DELETE da programação diária está evidenciado por intervalo de datas; INSERT encontrado em outro procedimento não foi associado ao mesmo fluxo.
- Não foram inferidos efeitos de persistência, semântica dos estados ou transação.
- Nenhuma implementação funcional foi alterada.

## Integridade

HEAD após sincronização: `81175fcc8e62ef8a1639d8c695de8d0df125ef25`.

Sem merge, cherry-pick, reset, force-push, SQL ou acesso ao banco. Branches `main` e `decompiler` preservadas.
