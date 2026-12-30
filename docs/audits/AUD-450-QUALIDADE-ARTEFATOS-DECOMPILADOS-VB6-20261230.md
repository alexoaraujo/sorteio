# AUD-450 — Qualidade dos artefatos decompilados VB6

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Arquivos examinados

- `Sorteio/decompile/Sorteio.bas`: 976.972 caracteres, 24.574 linhas.
- `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`: 994.443 caracteres, 24.966 linhas.
- Ambos declaram no cabeçalho que são listagens criadas por VB Decompiler v8.3.538, aplicação compilada em Native Code, compiler version 8988.
- Ambos começam com seções `Object: ...` e corpos com rótulos `loc_...`, temporários `var_...` e chamadas reconstruídas a partir de endereços nativos.

## Verificações estruturais

Na amostra examinada, os arquivos não têm cabeçalhos de formulário VB6 `VERSION 5.00 / Begin VB.Form`, atributos `Attribute VB_Name`, nem seções de designer/controles necessárias para importar diretamente formulários no IDE. O conteúdo é uma listagem de pseudocódigo decompilado, não um arquivo-fonte VB6 canônico apesar da extensão `.bas`.

O índice `Sorteio.txt` identifica 18 nomes de objetos e procedimentos/endereço. O nome de objeto, sozinho, não reconstrói classe, formulário, typelib, propriedades, eventos, controles ou referências.

## Decisão

Não importar os arquivos `.bas` diretamente para `SorteioReconstrucao.vbp`, não renomeá-los para `.frm` e não gerar stubs que simulem controles/eventos ausentes. Tal operação produziria um projeto aparentemente mais completo, mas não compilável/funcional e com risco de atribuir semântica incorreta.

O projeto VB6 permanece como shell neutro. A reconstrução deve ser incremental: recuperar declarações e contratos por objeto, documentar a proveniência, e então escrever módulos/formulários VB6 nativos validados. Referências COM/ActiveX seguem bloqueadas até identificação independente.

## Resultado verificável

A inspeção foi feita lendo os arquivos versionados por meio da API GitHub e examinando cabeçalhos, estrutura, nomes de objetos e padrões de pseudocódigo. Nenhum binário foi executado; nenhuma DLL/OCX foi carregada; nenhum build VB6 ou teste foi executado; nenhuma conexão SQL foi aberta.
