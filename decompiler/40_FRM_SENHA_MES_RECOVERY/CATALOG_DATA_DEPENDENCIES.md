# Auditoria de dependências de dados da senha mensal

Data: 2026-12-22  
Escopo: proveniência estática e dependências externas; não é implementação de gerador.

## Evidência do acesso ao catálogo

O readback de `basSenhaMes.Proc_8_0` registra a montagem de consulta a `_TabCod` com a chave `Cd_Meta` em `00489E61–00489E76`. O fluxo contém leituras do campo `ULTIMO` em `0048A27A`, `0048A3CA` e `0048A503`. A rotina `Proc_8_6` é chamada antes da consulta (`00489BA8`). Isso demonstra dependência de estado externo, mas não revela schema completo nem valores de uma instalação.

## Associação estática dos slots Variant em Proc_8_0

A revisão do export `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas` permite refinar a proveniência local do BSTR global `004DC188`:

1. A consulta lê `ULTIMO` por meio do objeto de registro. Após a verificação de Null, o valor Variant é transferido para o slot local `var_6C`.
2. Em `0048A495–0048A4A6`, são passados à `rtcMidCharVar` o endereço do destino `var_8C`, o endereço do Variant fonte `var_6C`, o literal `9` e o endereço do Variant `var_7C`, previamente inicializado com `2`. O resultado fica em `var_8C`. A associação funcional exata dos argumentos segue condicionada ao contrato de `rtcMidCharVar`, mas a proveniência do slot fonte é o Variant derivado de `ULTIMO`.
3. Uma leitura posterior de `ULTIMO` alimenta outra chamada `rtcMidCharVar` em `0048A5DA–0048A5F1`, com literal `11` e comprimento Variant `var_AC` inicializado com `2`; o destino é `var_BC`. Esse slot é convertido para BSTR no caminho intermediário de montagem de data (`0048A612–0048A6C7`). Mais adiante, `var_BC` é reutilizado como destino de `rtcRightCharVar` em `0048A79B`, recebendo os dois últimos caracteres de `Year(arg_10)`. Não transportar o conteúdo anterior de `var_BC` para a composição global.
4. A data de `arg_10` é decomposta por `rtcGetMonthOfYear` no Variant `var_6C` e por `rtcGetYear` no Variant `var_AC`. `rtcRightCharVar` grava o sufixo do ano em `var_BC`. As chamadas `Proc_8_4_48F4B0` em `0048A7DB` e `0048A7FE` recebem, respectivamente, os Variants `var_6C` e `var_BC`, com WORD 2, e produzem `var_7C` e `var_CC`.
5. Em `0048A80E–0048A839`, `__vbaVarCat` concatena `var_8C + var_7C`, depois esse resultado com `var_CC`. O resultado é convertido por `__vbaStrVarMove` e movido para a BSTR global `004DC188`.

Portanto, o encadeamento local sustentado pelas instruções é: **fragmento Variant de `ULTIMO` em `var_8C` + saída de `Proc_8_4` para Month(`arg_10`) + saída de `Proc_8_4` para Right(Year(`arg_10`),2)**. Os argumentos exatos de `rtcMidCharVar`, coerções Variant, formatação, locale e conteúdo final continuam sujeitos a readback independente do runtime.

### Correção de interpretações anteriores

A hipótese de que `004DC188` contenha necessariamente o literal `0107` ou quatro componentes `year & month & 0107 & franchise_month` não é sustentada pelo fluxo de concatenação observado em `Proc_8_0`. O slot `var_BC` recebe temporariamente um segundo fragmento de `ULTIMO`, mas é sobrescrito com o sufixo de ano antes da concatenação final. O fluxo de `Cd_Franquia`/nome de mês não deve ser incorporado ao BSTR sem prova de chamada e dataflow.

## Formatação e locale

O helper `Proc_8_4_48F4B0` é chamado duas vezes no fluxo mensal com WORD 2. A releitura da pilha, registrada em `RUNTIME_FORMAT_HELPER_AUDIT_2026-12-22.md`, confirma a cadeia `rtcStringBstr` → `rtcBstrFromFormatVar`: o primeiro runtime recebe um Variant BSTR `"Modulo11"` e o WORD assinado; o BSTR produzido é encaminhado como Variant de formato junto com `arg_C` ao segundo runtime. O literal `"Modulo11"` não é, diretamente, a máscara final. A descrição abreviada histórica `Format$(arg_C, 8)` não deve ser tratada como transcrição completa dos argumentos nativos. `StrZero` permanece no ramo de recuperação de erro. Os resultados nativos ainda não foram capturados. O LCID de thread `0x0416` e os componentes devolvidos pelo adaptador Python são observações do ambiente de execução do script, não do runtime VB6 original.

O adaptador `vb6_format_compat_rev77.py` é hipótese de compatibilidade. Sua saída não valida a transformação de `MSVBVM60`, o BSTR `004DC188` nem qualquer credencial.

## Readback REV82 e instrumentação pendente

O adaptador foi executado com data informada `2026-12-21`, `Cd_Franquia=1` e LCID de thread reportado `0x0416`. Os componentes e a composição candidata impressos são exclusivamente saída do adaptador Python. Não são captura nativa de `004DC188` nem vetor de referência esperado.

A ausência da IDE Visual Basic não bloqueia a investigação estática. A sonda Win32 x86 REV81 pode ser revisada e compilada em VM descartável para observar a fronteira de LCID; ela ainda não captura os VARIANT descriptors, os resultados nativos de `Format$` nem a BSTR global. Nenhum processo original foi instrumentado nesta execução.

## Dependências ainda não disponíveis

1. Definição autorizada do schema de `_TabCod`, incluindo tipo, tamanho e nulabilidade de `ULTIMO`.
2. Linha sintética/sanitizada de desenvolvimento para `Chave='Cd_Meta'`, autorizada pelo responsável pela base.
3. Evidência nativa dos VARIANT descriptors e dos resultados de formatação no mesmo ambiente de teste.
4. Vetores independentes e autorizados para validar coerções e transformações, sem consulta a dados de produção.

## Limite do port Python

Não há gerador de credenciais validado. O scaffold `frmSenhaMes` permanece não autenticador e retorna `smNotConfigured`; não consulta o candidato, não acessa `_TabCod` e não persiste estado. Não foi adicionado código que emita uma credencial para liberar `Sorteio.exe`.

## Integridade

Nenhuma consulta foi executada contra banco; nenhum valor real de `_TabCod.ULTIMO` foi lido; nenhum executável ou arquivo de dados foi alterado.
