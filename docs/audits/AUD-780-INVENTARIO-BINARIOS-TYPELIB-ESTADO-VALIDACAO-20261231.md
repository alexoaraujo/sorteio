# AUD-780 — Inventário dos binários TypeLib e estado da validação estática — 2026-12-31

## Escopo

Verificação de existência e identidade Git dos quatro binários ActiveX candidatos à extração de TypeLib. Nenhum binário foi carregado, executado, registrado ou instanciado. Nenhum banco de dados foi acessado.

## Evidência primária

Branch consultada: `reconstruction/vb6-source-parser-20261230`.

| Arquivo | Git blob SHA | Conteúdo Base64 retornado | Resultado |
|---|---|---:|---|
| `Sorteio/tinumb6.ocx` | `68a52a7249c5dffa2e6678adf8854aaef338f1ec` | 333.337 caracteres | Presente |
| `Sorteio/tidate6.ocx` | `acf162cf1daa51bd1e88b72743be0de16b5201bc` | 371.511 caracteres | Presente |
| `Sorteio/titime6.ocx` | `b00c834124a6c091d1c12eea22dbe1de1af0c78d` | 331.950 caracteres | Presente |
| `Sorteio/ssdw3bo.ocx` | `bd35688410c699c0b4c45def08c893efc27fcb65` | 1.217.422 caracteres | Presente |

Os quatro retornos começam com Base64 `TVqQ`, compatível com o prefixo MZ de arquivos PE. Isto é somente uma indicação preliminar do cabeçalho, não valida a estrutura PE nem a presença de recurso TypeLib.

## Ferramenta adicionada

- `tools/vb6_typelib_inventory.py`
- `tools/tests/test_vb6_typelib_inventory.py`
- `tools/README-vb6-typelib-inventory.md`

Blob SHA do parser: `b714f10450f0e3ea8524b4f7d49a81bf588b43dc`.
Blob SHA dos testes: `c9daafb414402338b109d5528f6d0bb2c3140b23`.

O parser é um protótipo de leitura de recursos MSFT por bytes. A implementação de layouts internos (TypeInfo, FUNCDESC, nomes, TYPEDESC, flags e DISPIDs) ainda não foi validada contra estes quatro binários nem contra fixtures binárias independentes. Portanto, os seus resultados não podem ainda ser usados para afirmar nomes de propriedades, DISPIDs ou invkind dos controles.

## Estado da validação

- Presença dos quatro blobs no Git: **CONFIRMADA**.
- Cabeçalho PE completo e mapeamento de recursos: **PENDENTE**.
- Recurso MSFT encontrado: **PENDENTE**.
- Parse TypeInfo e consistência das contagens: **PENDENTE**.
- Testes sintéticos do parser: **CRIADOS, NÃO EXECUTADOS NESTA ETAPA**.
- Suíte completa: **NÃO EXECUTADA NESTA ETAPA**.
- Extração de `ITDBNumber`, `ITDBDate`, `ITDBTime` e `_DSSDBCombo`: **PENDENTE**.
- Resolução dos 15 getters late-bound: **PENDENTE**.

O dispositivo Windows permaneceu conectado, mas o Desktop Commander informou que a franquia mensal foi atingida e pausou novas chamadas. Não foi feita tentativa de contornar o limite. Isso impede copiar e executar a ferramenta no computador remoto nesta etapa.

## Próximos passos técnicos

1. Quando a ferramenta remota voltar a permitir chamadas, executar primeiro os testes sintéticos e py_compile, sem tocar nos OCX.
2. Revisar a implementação de TypeInfo/FUNCDESC contra a especificação MSFT e adicionar fixtures binárias sintéticas independentes.
3. Só então processar os quatro arquivos como bytes, registrando SHA-256 calculado sobre o conteúdo integral e todos os intervalos de recurso.
4. Conferir `function_count_declared` contra o número de membros extraídos, preservar registros não interpretados e rejeitar silenciosamente qualquer parse parcial.
5. Correlacionar IID + DISPID + invkind + assinatura + offset de vtable com cada um dos 15 callsites. A associação a controle deve continuar separada da atribuição de propriedade.

## Conclusão

Os quatro binários necessários existem na branch. A etapa de extração ainda não foi concluída: o parser permanece experimental e sem execução validada. Nenhum membro COM ou getter foi promovido a semântica confirmada. Não houve merge nem alteração dos binários originais.
