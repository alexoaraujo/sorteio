# AUD-523 — Leitura estática dos pseudocódigos dos destinos de ProcCallEngine

Data: 2026-12-30
Branch: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Examinar pseudocódigos já preservados para os destinos resolvidos de ProcCallEngine. A leitura é somente de arquivos .c exportados pelo Ghidra no run histórico; não houve nova decompilação.

## Arquivos encontrados

- pseudocode/fd009.c no shard 0.
- pseudocode/ceef9.c e pseudocode/d6381.c no shard 12.
- pseudocode/cddb3.c no shard 1.
- pseudocode/da28a.c no shard 2.

Os nomes automáticos são derivados do RVA e não descrevem por si só a função.

## Observações por destino

### FUN_660fd009 — destino fd009

O pseudocódigo:
- recebe param_1, param_2 e param_3;
- seleciona um endereço de código entre LAB_660e3bbe e FUN_660e3b6b conforme comparação de param_1 com DAT_66101deb;
- grava vários valores em posições de param_2;
- grava ExceptionList em param_2[0] e atualiza ExceptionList para param_2.

A forma é compatível com manipulação de estado de exceção/registro de tratamento, mas a classificação semântica exata não foi validada nesta auditoria.

### FUN_660ceef9 — destino ceef9

O pseudocódigo:
- consulta DAT_6610f170;
- percorre resultados de FUN_660cf576;
- testa o bit 0x08 em um byte do registro;
- quando o bit está ativo, realiza uma chamada indireta por uma estrutura apontada;
- chama FUN_660cef4c e FUN_660ce8c2 com parâmetros derivados.

A chamada indireta e os campos acessados não foram classificados como interface COM ou callback de formulário; não atribuir esse significado.

### FUN_660d6381 — destino d6381

O pseudocódigo:
- consulta TLS via TlsGetValue(DAT_6610ee7c);
- chama FUN_6600b17c com campos derivados de param_1 e do contexto TLS;
- lê campos em estruturas indexadas por um ushort;
- escreve resultados em param_2 e param_3;
- pode atualizar *param_1 com outro campo da estrutura.

Isso demonstra acesso a estado TLS e estruturas internas, mas não identifica o layout completo nem a finalidade de negócio.

### FUN_660cddb3 — destino cddb3

O pseudocódigo:
- obtém estado via TlsGetValue;
- compara unaff_retaddr com 0x9c68;
- consulta FUN_6600a11f;
- testa bits de um campo e pode chamar FUN_660ce3f5 e FUN_6600ae08;
- chama FUN_660cdce2 e FUN_660cdd35, com anotação do decompilador de que a última chamada não retorna.

Não inferir que o valor 0x9c68 seja identificador de evento ou dispatch ID; não há evidência independente para isso.

### FUN_660da28a — destino da28a

O pseudocódigo é um wrapper simples que chama FUN_660da29f(param_1, 0x7fff) e retorna. A semântica de FUN_660da29f não foi estabelecida nesta etapa.

## Correlação com ProcCallEngine

Os destinos acima correspondem a seis transferências de fluxo registradas no shard 0:
- fd13e e feb23 -> fd009;
- fea67 -> ceef9;
- fea80 -> d6381;
- feb37 -> cddb3;
- feb6f -> da28a.

Os pseudocódigos estão disponíveis porque essas funções foram classificadas como candidate, enquanto ProcCallEngine permanece unavailable. Isso permite conhecer parte dos destinos, mas não o papel dos parâmetros/estado da função chamadora nem os destinos dos fluxos computados em feb02 e feb4c.

## Limites

- Pseudocódigos .c foram lidos como texto; não executados.
- Não houve nova análise ou abertura do projeto Ghidra.
- Nenhum workflow foi repetido.
- Nenhum PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em decompiler ou main.

## Próximas ações seguras

1. Ler os pseudocódigos e fluxos dos callers de MethCallEngine/ProcCallEngine, caso existam nos shards.
2. Inspecionar os destinos dos blocos computados em ProcCallEngine, se algum artefato estático existente permitir resolução.
3. Mapear os callers e dados usados pelos cinco destinos sem inferir contratos de API pelos nomes.
4. Preservar separadamente as conclusões sobre runtime interno e sobre a aplicação VB6; a presença de TLS/ExceptionList não estabelece uma relação com eventos de formulário.

## Conclusão

Os pseudocódigos dos destinos resolvidos de ProcCallEngine revelam manipulação de estado TLS, exceções, estruturas e chamadas indiretas, mas não fornecem evidência suficiente para atribuir semântica VB6/COM/eventos. ProcCallEngine continua indisponível e seus fluxos computados continuam sem destino resolvido.
