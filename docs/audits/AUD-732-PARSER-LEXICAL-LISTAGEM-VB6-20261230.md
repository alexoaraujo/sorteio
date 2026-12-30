# AUD-732 — Parser lexical de listagens do VB Decompiler

Data: 2026-12-30
Branch: `reconstruction/vb6-source-parser-20261230`
Base: `docs/aud-242-form-descriptor-20261228`

## Objetivo

Criar a primeira ferramenta executável e conservadora para transformar a listagem nativa do VB Decompiler em inventário estruturado por objeto e procedimento, sem confundir pseudocódigo com fonte VB6 original.

## Artefatos adicionados

- `tools/vb6_listing_parser.py`: parser Python usando somente biblioteca padrão.
- `tools/tests/test_vb6_listing_parser.py`: testes unitários para objetos, procedimentos, endereços, labels e ausência de endereço.
- `tools/README-vb6-listing-parser.md`: instruções e limites.

## Extrações suportadas

- Cabeçalhos `Object:`.
- Assinaturas `Sub`, `Function` e propriedades Get/Let/Set com modificadores usuais.
- Endereço nativo comentado no fim da assinatura.
- Labels lexicais `loc_XXXXXXXX:`.
- Tokens de chamadas com parênteses e nomes de temporários `var_XX`.
- Saídas JSON, CSV e Markdown.

## Limites deliberados

O parser não recupera código-fonte VB6 canônico, declarações de controles, designer FRM, dados FRX, referências COM/typelib, dispatch real de eventos, tipos ou semântica de instruções nativas. Não cria stubs e não altera os artefatos originais. Chamadas e labels são observações lexicais, não prova de fluxo de execução.

## Validação

- Os três arquivos foram relidos pela API GitHub na branch de trabalho e seus blobs foram confirmados.
- O teste de importação foi corrigido para adicionar o diretório `tools` ao caminho do módulo durante `unittest discover -s tools/tests`.
- **Os testes ainda não foram executados neste ambiente**; portanto, não registrar aprovação de testes até execução real em ambiente Python.
- Nenhum EXE/DLL/OCX foi executado/carregado; nenhuma conexão SQL foi aberta; nenhum build VB6 foi iniciado.

## Próxima etapa

Executar os testes unitários em ambiente Python isolado; depois executar o parser sobre `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` e comparar contagens com os inventários existentes. Qualquer divergência deve ser registrada, sem inferir código ausente.

## Execução real sobre REV32_AQ

A ferramenta foi executada em Python 3.14.7 no computador Windows conectado, usando uma cópia temporária do blob versionado `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` (SHA-1 Git blob `9ce69a0ca503c17f12af5dd7d2d695f462d77e68`; 994.443 caracteres). Resultado:

| Métrica | Resultado |
|---|---:|
| Objetos | 18 |
| Procedimentos | 142 |
| Labels `loc_...` | 23.906 |
| Procedimentos sem endereço nativo comentado na assinatura | 83 |

O conjunto dos 18 objetos coincide nominalmente com o inventário descrito na AUD-449. A contagem de 142 procedimentos é a segmentação produzida por este parser para este arquivo específico; não deve ser interpretada como total comprovado de procedimentos do executável. Os 83 sem endereço refletem assinaturas de procedimentos auxiliares cujo nome pode incorporar endereço ou não conter endereço comentado, e não significam ausência de localização nativa.

Os dois testes unitários foram executados novamente após correção do fixture: **2 aprovados, 0 falhas**. O relatório e CSV foram gerados em diretório temporário local; os arquivos-fonte do repositório não foram alterados.

## Próxima etapa técnica

Adicionar um parser secundário para separar endereços incorporados em nomes como `Proc_15_18_4B0730`, criar índices de referência cruzada por objeto/endereço e distinguir tokens de chamada de palavras-chave/constructos. Em seguida, cruzar os resultados com inventários VA, MethodLinks e ADO sem transformar correlação lexical em prova de execução.

## Revisão v2 — endereços incorporados aos nomes dos procedimentos

A primeira execução deixou 83 procedimentos sem endereço porque o VB Decompiler incorpora endereços em nomes como `Proc_15_18_4B0730`, em vez de usar comentário na assinatura. O parser foi corrigido para extrair esses endereços separadamente e registrar a proveniência (`signature_comment` ou `procedure_name`). Também foi criado `address_index` para busca reversa e filtrados tokens que são palavras-chave de fluxo, não chamadas.

Nova execução do mesmo arquivo, mesmo blob de origem:

| Métrica | Resultado v2 |
|---|---:|
| Objetos | 18 |
| Procedimentos | 142 |
| Labels | 23.906 |
| Endereços vindos de comentário | 59 |
| Endereços extraídos do nome do procedimento | 83 |
| Procedimentos sem endereço lexical | 0 |
| Endereços nativos únicos no índice | 142 |

A extração dos 83 endereços dos nomes é uma heurística sintática e não comprova que cada valor seja um entrypoint nativo executável; exige correlação independente com o inventário de VA e disassembly. A contagem anterior de 83 sem endereço fica preservada como resultado histórico da v1, não como estado atual.

Testes unitários v2: **3 aprovados, 0 falhas**. A ferramenta foi executada novamente sobre a listagem completa e gerou JSON/CSV/Markdown no diretório temporário local.
