# AUD-803 — Expansão do inventário dos slots IAT pendentes — 2026-12-31

## Objetivo
Fechar a lacuna documental de AUD-802 quanto aos slots IAT VA 00401080, 004012F0, 00401204 e 004012D4, sem atribuir nomes por semelhança de chamada. Esta etapa prepara a extração nominal diretamente do import directory do PE original em GitHub Actions.

## Evidência primária já disponível
Fonte de desmontagem: `audit/dbbingo-origem-2004-20261215/decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`.

| Callsite | Bytes observados | Slot IAT VA | Estado |
|---|---|---:|---|
| 004950C5 | FF 15 80 10 40 00 | 00401080 | chamada indireta confirmada; nome a extrair |
| 00495107 | FF 15 F0 12 40 00 | 004012F0 | chamada indireta confirmada; nome a extrair |
| 00495115 | FF 15 04 12 40 00 | 00401204 | chamada indireta confirmada; nome a extrair |
| 0049632B | FF 15 D4 12 40 00 | 004012D4 | chamada indireta confirmada; nome a extrair |

Os quatro endereços são destinos absolutos codificados nas instruções x86. A desmontagem textual não contém nomes simbólicos para esses slots. Portanto, nomes como `__vbaVarCmpNe`, `__vbaVarCmpEq` e `__vbaR8Var` continuam candidatos, não fatos confirmados.

## Mudança de validação automatizada
O workflow `.github/workflows/vb6-typelib-parser-validation.yml` foi atualizado para solicitar ao parser PE os quatro slots adicionais, além dos quatro imports já confirmados. O passo de validação:
- mantém as quatro verificações nominais existentes;
- exige que os quatro slots pendentes estejam presentes no inventário e pertençam a `MSVBVM60.DLL`;
- imprime no log o nome importado real associado a cada endereço;
- publica o JSON integral no artifact já configurado.

O parser opera exclusivamente sobre bytes do arquivo PE. Nenhum binário é carregado ou executado. A mudança no workflow aciona o GitHub Actions pela regra de paths da branch.

## Limites
Até a execução e leitura do artifact, não registrar os quatro nomes no CSV contratual. A presença no import table confirma apenas a identidade do símbolo importado, não a semântica dos argumentos, retorno, coerções VARIANT ou comportamento em Null/Empty. Para isso será necessária análise estática dos exports correspondentes da MSVBVM60 e de seus callsites.

## Integridade e segurança
- Nenhum EXE/DLL/OCX/TypeLib foi executado ou carregado.
- Nenhum banco foi acessado.
- Nenhuma credencial foi consultada.
- Nenhum código VB6 original foi alterado.
- Nenhum merge foi realizado.

## Próxima etapa
Após o workflow concluir, ler o artifact `vb6-typelib-inventory-*`, registrar os nomes efetivamente encontrados, atualizar o CSV IAT com proveniência e só então iniciar a análise ABI dos wrappers identificados. Se o workflow falhar, corrigir a causa e repetir a validação antes de avançar.

## Resultado da execução — confirmado

- Workflow run: `52968309270`, execução 31, conclusão `success`.
- Job `parser-tests`: sucesso.
- Artifact: `18331053121`, `vb6-typelib-inventory-52968309270-1`.
- SHA-256 do ZIP: `d1605b24e74a8079bb95fd611a105a6726a578d718a6c5c9c3a59138af551452`.
- O JSON de import inventory contém 237 imports, todos de `MSVBVM60.DLL`.
- Os quatro slots foram encontrados e nomeados:

| IAT VA | Nome importado | Confirmação |
|---|---|---|
| 00401080 | `__vbaVarCmpNe` | Confirmado no PE import directory |
| 004012F0 | `__vbaVarCmpEq` | Confirmado no PE import directory |
| 00401204 | `__vbaVarAnd` | Confirmado no PE import directory |
| 004012D4 | `__vbaR8Var` | Confirmado no PE import directory |

O inventário foi inspecionado diretamente do artifact, sem executar/carregar o PE. O CSV `DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv` recebeu quatro linhas com os nomes importados, hash do executável e referência ao run/artifact. Os campos de ordinal/RVA no runtime DLL foram deixados vazios: o import table identifica o nome, mas esta execução não resolveu o ordinal/export VA da DLL de runtime.

### Efeito sobre AUD-802

A auditoria AUD-802 foi atualizada: 004950C5 é agora confirmado como `__vbaVarCmpNe`; 00495107 como `__vbaVarCmpEq`; 00495115 como `__vbaVarAnd`; e 0049632B como `__vbaR8Var`. A confirmação dos nomes importados não determina por si só os contratos completos dos helpers, suas coerções ou regras de Null/Empty. Essa investigação continua estática e separada.

### Validação CI

Todos os passos concluíram com sucesso:
- compilação sintática dos parsers;
- testes focados do parser PE;
- testes de contratos de valores Python;
- build C# .NET 8;
- testes focados TypeLib;
- suíte completa `tools/tests`;
- leitura dos imports de `Sorteio.exe`;
- inspeção bytes-only do thunk 0040C690;
- inventário das quatro OCXs e validação de contagens TypeInfo/funções/variáveis;
- publicação do artifact.

Não houve acesso a banco, execução de binários, ativação COM ou merge.
