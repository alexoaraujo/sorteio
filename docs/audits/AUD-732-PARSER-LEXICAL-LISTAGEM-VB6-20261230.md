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
