# AUD-786 — Validação GitHub Actions do parser TypeLib — 2026-12-31

## Resultado final

`PASS` para a suíte Python, compilação sintática e inventário estático dos quatro OCXs originais, executados no GitHub Actions em runner Ubuntu 24.04 / CPython 3.12.16.

Execução de referência:
- Run: `52946660860`
- Commit testado: `f190cc1ce07c2e96c8510859de09efc8d08b159f`
- Workflow: `.github/workflows/vb6-typelib-parser-validation.yml`
- Resultado: `completed / success`
- URL: https://github.com/alexoaraujo/sorteio/actions/runs/52946660860

Execução adicional:
- Run: `52946657159`
- Commit testado: `19ea4864e99e53aca50ca0c0f6c74bf57eade090`
- Resultado: `completed / success`
- URL: https://github.com/alexoaraujo/sorteio/actions/runs/52946657159

## Etapas validadas

| Etapa | Resultado |
|---|---:|
| `py_compile` do parser e teste | PASS |
| Testes focados `tools.tests.test_vb6_typelib_inventory` | 10/10 PASS |
| Suíte completa `tools/tests` | 25/25 PASS |
| Extração/inventário de quatro OCXs em modo bytes-only | PASS |
| JSON e CSV de saída | PASS |
| Upload do artefato | PASS |

## Inventário produzido

- Binários analisados: 4 — `tinumb6.ocx`, `tidate6.ocx`, `titime6.ocx`, `ssdw3bo.ocx`.
- TypeInfos: 223.
- Registros de função: 930.
- Registros de variável: 988.
- Artefato: `vb6-typelib-inventory-52946660860-1`.
- Artifact ID: `18321953800`.
- Tamanho ZIP: 76,140 bytes.
- SHA-256 ZIP: `3a6427b44c738361377a299dd3797fb52066d7e2a19470f1ceed3f71a58ceaeb`.
- URL: https://github.com/alexoaraujo/sorteio/actions/runs/52946660860/artifacts/18321953800

## Correções encontradas durante a validação

1. Fixture integrada: corrigido o cabeçalho do registro FUNCDESC e o offset do nome do membro. A execução final confirma o teste integrado.
2. Extração PE: corrigida a chamada ao leitor u16 para fornecer offset zero ao buffer de nome de recurso.
3. MSFT: segmentos de tamanho zero agora aceitam offset sentinela, e há teste de regressão dedicado.

As execuções iniciais falharam em cada um desses pontos; as falhas foram preservadas no histórico do Actions e corrigidas antes do PASS final.

## Limites da certificação

- A validação executou somente Python e leitura de bytes em runner Linux.
- Nenhum EXE/DLL/OCX foi carregado, executado, registrado ou instanciado.
- Não houve compilação VB6 nem validação de comportamento COM em Windows.
- Os totais demonstram extração estrutural e consistência com os testes, não equivalência integral das interfaces em runtime.
- Os 15 callsites LateId de `cmdProcessar` permanecem sem propriedade efetivamente confirmada; AUD-785 não é alterada por esta validação.
- Não houve acesso a banco de dados nem execução de SQL.

## Conclusão

O parser MSFT passa a ter validação automatizada reprodutível no GitHub para seus testes unitários e para a extração estática dos quatro OCXs. A etapa de equivalência runtime/COM e a confirmação semântica dos callsites continuam pendentes e devem permanecer separadas do PASS desta auditoria.
