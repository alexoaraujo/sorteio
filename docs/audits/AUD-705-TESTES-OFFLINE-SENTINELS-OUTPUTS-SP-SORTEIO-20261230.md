# AUD-705 — Testes offline para sentinels dos outputs de sp_SORTEIO

Data: 2026-12-30  
Branch: docs/aud-242-form-descriptor-20261228

## Alterações

- C# `Sorteio.Frame4D0750.Tests/Program.cs`: ampliado para validar `Cd_Jogada=11`, `Qt_JogadoresParaBater=-1`, `Cartela=""`, `FimRodada=0` (false) e `FimRodada=-1` (true), além dos casos anteriores.
- Python `tests/test_repository_contract.py`: adicionado caso com saída fake `Row(11, -1, "", -1)` e asserts para os quatro campos; caso ordinário agora verifica `FimRodada=0` como false.
- Nenhum adapter funcional ou assinatura de método foi alterado.

## Integridade

- C# harness: blob `8bcaf3abe44b66553253b2c30a825812e96cfd1b`, 101 linhas.
- Python tests: blob `9a9f1e1b347a5327fb3336cfbc2d2b2a7d1ccbe7`, 128 linhas.
- VB6 traceability: blob `4a181c08fb4810be62b7658f8fd808020afc5303`, 193 linhas.
- C# traceability: blob `6d7dae72ff7dfbfb617aa3f96541511b2181002a`, 126 linhas.
- Python traceability: blob `301a46ccd0df42d618f72e4cf7cdc1e4b87895bf`, 103 linhas.

Os arquivos foram relidos após escrita e o conteúdo exato foi confirmado. Os testes não foram executados nesta etapa; nenhuma conclusão PASS é afirmada. Sem SQL Server, banco, binários ou controles legados.
