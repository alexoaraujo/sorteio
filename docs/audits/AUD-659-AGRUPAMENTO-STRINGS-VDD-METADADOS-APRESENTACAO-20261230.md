# AUD-659 — Agrupamento de strings VDD e evidência de metadados de apresentação (2026-12-30)

## Fonte e método

- Arquivo: `Sorteio/decompile/Sorteio.vdd`
- Blob: `106a6ccb43e27048530cf7dbfcd9096cf6715b0e`
- Comprimento: 1.382.096 bytes.
- Decodificação base64 para bytes em memória, sem gravar ou executar o artefato.
- Scanner de strings ASCII imprimíveis e UTF-16LE (duas paridades), com offsets absolutos e comprimento mínimo 4.
- Segmentação exploratória por janelas de 64 KiB; não representa fronteiras de registros do formato.

## Resultado da varredura

- 13.600 sequências ASCII com pelo menos quatro caracteres.
- 11 sequências UTF-16LE detectadas na varredura alinhada em cada paridade; algumas ocorrências podem coincidir dependendo do alinhamento e da região.
- 71 strings ASCII selecionadas por palavras-chave de formulários, controles, consultas, campos e eventos.
- As strings relevantes aparecem em agrupamentos distintos do arquivo, incluindo regiões próximas a 16–27 KiB, 279–346 KiB, 555–611 KiB, 766–801 KiB, 938–1.148 KiB e 1.321–1.378 KiB.

## Novas evidências UTF-16LE

Foram detectadas strings UTF-16LE com estes offsets absolutos:

| Offset | String |
|---:|---|
| 21.796 | `#.##0,00` |
| 21.983 | `Caption:` |
| 22.892 | `##,##0.00` |
| 23.061 | `#.##0,00` |
| 23.248 | `Caption:` |
| 23.996 | `{F2}` |
| 24.157 | `##,##0.00` |
| 25.261 | `{F2}` |
| 26.558 | `{F4}` |
| 26.689 | `@@@@` |
| 279.081 | `##,##0.00` |
| 279.284 | `#.##0,00` |
| 279.471 | `Caption` |
| 280.356 | `0.00` |
| 280.380 | `##,##0.00` |
| 280.549 | `#.##0,00` |
| 280.736 | `Caption:` |
| 281.484 | `{F2}` |
| 281.645 | `##,##0.00` |
| 281.820 | `#0,00` |
| 282.003 | `aption:` |

Os padrões de formatação decimal e as strings `Caption` constituem evidência de metadados textuais de apresentação no VDD. A ocorrência de padrões com ponto e vírgula decimal não deve ser interpretada como configuração regional ativa: podem ser máscaras armazenadas, exemplos ou dados de objetos diferentes. As strings `{F2}` e `{F4}` também não são atribuídas a propriedades específicas sem estrutura de registro.

## Correlação espacial preliminar

1. Os padrões UTF-16LE de apresentação entre 21.796 e 26.689 aparecem na mesma região geral em que a varredura ASCII identificou `frmConfigGeralRodada`, `Vl_Cartela`, `Vl_Linha` e `qryCadConfigGeralRodada).
2. O segundo agrupamento, entre 279.081 e 282.003, coincide aproximadamente com a região em que aparecem `Qt_BolaMaxima`, `Vl_Linha`, `qryCadConfigGeralRodada` e fragmentos de `cmdOK`/eventos de campo.
3. Esta proximidade é compatível com metadados de apresentação/controles associados aos formulários, mas não identifica qual string pertence a qual controle ou propriedade.
4. A presença de strings UTF-16LE e ASCII no mesmo contêiner demonstra que uma varredura ASCII isolada é incompleta.

## Limites

- Não foram identificados cabeçalhos de registro, comprimentos, tabelas de offsets, ponteiros relativos ou checksum.
- Não foi estabelecido se os dados são propriedades VB6, recursos de designer, trechos de código, strings auxiliares do decompilador ou conteúdo misto.
- Não é seguro produzir FRM/FRX/VBP, atribuir máscaras a controles ou configurar `Caption` a partir da mera proximidade.
- A segmentação de 64 KiB é apenas instrumento de inspeção; não representa unidades do VDD.

## Próximas ações seguras

1. Extrair janelas hexadecimais pequenas ao redor de cada string relevante e procurar padrões repetidos de comprimento/terminadores.
2. Comparar offsets e strings com a listagem `Sorteio.bas` e os nomes de propriedades/eventos já identificados.
3. Procurar referências cruzadas a máscaras e captions nos textos dos formulários sem inferir ligações por posição isolada.
4. Somente desenvolver parser quando houver evidência de estrutura repetível e validação por mais de um registro conhecido.

## Segurança

Nenhum executável/IDE/DLL/OCX/ActiveX/typelib foi carregado; nenhuma chave Registry alterada; nenhum SQL/conexão/banco executado; nenhum artefato fonte foi alterado; nenhum build ou teste dinâmico alegado.
