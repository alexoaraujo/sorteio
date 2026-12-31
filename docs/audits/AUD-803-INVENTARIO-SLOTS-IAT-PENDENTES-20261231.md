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
