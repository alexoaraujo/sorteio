# AUD-787 — Revisão de falhas e endurecimento do workflow TypeLib — 2026-12-31

## Escopo

Revisão do workflow `.github/workflows/vb6-typelib-parser-validation.yml`, do parser `tools/vb6_typelib_inventory.py`, dos testes focados e da documentação `tools/README-vb6-typelib-inventory.md` na branch `reconstruction/vb6-source-parser-20261230`.

## Achado documental

O README ainda afirmava que a fixture integrada não havia sido executada, contradizendo AUD-786 e o run verde `52946660860`. A documentação foi reconciliada com a evidência: 10/10 testes focados, 25/25 testes da suíte, quatro OCXs analisados, 223 TypeInfos, 930 registros de função e 988 registros de variável.

## Correções

1. Atualizado `tools/README-vb6-typelib-inventory.md` com os resultados reais do Actions, limites de validação e links para AUD-780/781/786.
2. Padronizado o nome do workflow para `VB6 TypeLib parser validation`.
3. Incluído o README no filtro `paths` para que alterações na documentação relacionada também executem a validação.
4. Endurecida a verificação de inventário: além de exigir quatro binários e CSV não vazio, o workflow agora verifica, para cada TypeInfo, que as contagens de funções e variáveis parseadas correspondem às contagens declaradas.
5. Mantidos runner Ubuntu 24.04, CPython 3.12, permissões mínimas `contents: read` e análise bytes-only.

## Validação posterior às correções

- Run: [52947364502](https://github.com/alexoaraujo/sorteio/actions/runs/52947364502)
- Workflow: VB6 TypeLib parser validation
- Commit: `8e4cd393da20ab06af6224fa97f621d472c4b767`
- Job `parser-tests`: `completed / success`.
- `py_compile`: PASS.
- Testes focados: 10/10 PASS.
- Suíte completa `tools/tests`: 25/25 PASS.
- Verificação reforçada de igualdade entre contagens declaradas e parseadas: PASS para os 223 TypeInfos.
- Quatro OCXs bytes-only: PASS.
- Totais: 223 TypeInfos, 930 funções, 988 variáveis.
- Artifact: [vb6-typelib-inventory-52947364502-1](https://github.com/alexoaraujo/sorteio/actions/runs/52947364502/artifacts/18322731874)
- Artifact ID: `18322731874`; tamanho: 76,140 bytes; SHA-256: `ee7b2c78c9e972e980a005d6371b7f892650403662c76f52e8117bf548e30c9d`.

## Avisos não bloqueantes

O log registra avisos de depreciação emitidos por dependências Node das actions e pelos módulos `punycode`/`url.parse`. O job concluiu com sucesso. Não houve falha de teste nem falha de extração. A atualização das major versions das actions deve ser tratada separadamente, após verificar compatibilidade e política de suporte do runner.

## Limites preservados

- Nenhum EXE/DLL/OCX foi carregado, executado, registrado ou instanciado.
- Não houve compilação VB6, teste COM/runtime em Windows ou acesso a banco de dados.
- A validação de contagens TypeInfo não confirma equivalência semântica completa das interfaces.
- Os 15 callsites LateId de `cmdProcessar` continuam sem propriedade efetivamente confirmada; não se atribui DISPID/invkind sem evidência de argumentos e ABI.
- Não houve merge.

## Estado da branch

Comparação com `docs/aud-242-form-descriptor-20261228`: `ahead` em 161 commits e `behind` em 0. Nenhuma integração/merge foi realizada.
