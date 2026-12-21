# Análise incremental — GeraSenhaMetaNEW (REV33)

Data: 2026-12-21

## Escopo
Análise estática do executável `Sorteio/Sorteio.exe` (PE32, image base 0x400000), correlacionada com `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`. Esta nota complementa o BAS; não substitui nem altera pseudocódigo cuja reconstrução ainda contém variáveis/expressões corrompidas.

## Confirmações adicionadas

### Vetores
- Em 0048DE20 e 0048DE31 são declarados dois arrays locais de 20 inteiros: `var_40(19)` e `var_5C(19)`.
- O laço 0048E0A4–0048E20D extrai segmentos de dois caracteres da entrada, converte-os para inteiro e alimenta uma estrutura indexada. Há um ramo especial quando o valor do segmento é zero e uma condição de limite envolvendo 9.
- O laço 0048E725–0048E867 grava inteiros em estrutura indexada e incrementa o valor de peso. O valor inicial visível é 2 e o teste de limite é 9.
- Ainda não foi provado qual dos dois descritores corresponde a cada endereço-base nativo; por isso, a associação nominal entre `var_40`/`var_5C` e os ponteiros em [ebp-50h]/[ebp-34h] permanece provisória.

### Multiplicação
Em 0048E94B–0048E96F, os índices são carregados de [ebp-20h] e [ebp-1E4h], os ponteiros-base de [ebp-50h] e [ebp-34h], e os elementos de 16 bits são multiplicados:
`imul cx,[esi+eax*2]`.
O produto é salvo em [ebp-0ACh]. Isso comprova multiplicação de elementos dos dois vetores, mas não determina sozinho a regra completa de indexação nem a fórmula final.

### Acumulação numérica
Os blocos 0048EA31–0048EB5B, 0048EB5F–0048ED0C, 0048ED10–0048EEA9 e 0048EEF0–0048F0EF repetem o padrão:
1. extração de fragmentos por `rtcMidCharVar`;
2. conversão de BSTR para valor numérico por `rtcR8ValFromBstr`;
3. carregamento dos dois valores em registradores x87;
4. soma em ponto flutuante (`dc 85 ...`, instrução x87 FADD);
5. armazenamento do resultado intermediário em [ebp-14h].

A leitura estática mostra grupos de extração nas posições 1–2, 3–4, 5 e 9–10, e 11–12 da string/variável de origem conforme os argumentos preparados para Mid$. A atribuição exata de cada argumento a `arg_C` ou ao buffer temporário deve ser conferida com os VARIANTs da chamada, pois o BAS REV32 tem expressões de pilha mal reconstruídas. Não assumir ainda uma fórmula fechada baseada apenas nesses offsets.

## Estado de confiança
- Dois arrays de 20 inteiros: confirmado pela declaração BAS.
- Extração em blocos de dois caracteres e conversões: confirmado.
- Pesos iniciando em 2 e limite 9: confirmado no fluxo nativo.
- Multiplicação entre elementos dos arrays: confirmado.
- Soma x87 de pares numéricos e armazenamento em acumulador intermediário: confirmado pelo padrão de instruções.
- Identidade exata dos arrays, indexação completa, significado do acumulador e resultado final: pendentes.

## Próximas verificações
1. Mapear SAFEARRAY/VARIANT descriptors para identificar definitivamente os dois vetores e seus índices.
2. Resolver a origem dos argumentos de Mid$ nos quatro grupos x87.
3. Rastrear [ebp-14h] até a validação Modulo11 e a saída da rotina.
4. Encontrar os call sites de GeraSenhaMetaNEW e provar se recebem diretamente o campo `Ultimo` de `_TabCod`.
5. Só então implementar uma reprodução e testar contra valores conhecidos; nenhum valor de senha deve ser considerado recuperado sem comparação independente.

## Atualização de rastreamento da origem de Ultimo

A rotina `Proc_8_0_489B40` confirma o seguinte fluxo no BAS:
- 00489BA8 chama `Proc_8_6_48FEA0` antes da consulta;
- 00489E61–00489E76 monta a consulta para `_TabCod` com `Chave = 'Cd_Meta'`;
- 0048A27A, 0048A3CA, 0048A503 e outros pontos acessam o campo `ULTIMO` do objeto/recordset;
- 0048A9EE–0048AA12 chama `Proc_8_1_48D1E0` usando o Variant/BSTR associado ao endereço `004DC18C`;
- 0048AC39–0048AC5D repete o uso de `Proc_8_1_48D1E0` com outros argumentos.

Isso confirma que `Ultimo` é lido no fluxo da chave `Cd_Meta` e que a transformação de `Proc_8_1_48D1E0` participa desse caminho. **Não confirma**, porém, que o campo bruto `Ultimo` seja passado diretamente como `arg_C` de `Proc_8_3_48DDD0`: não apareceu uma chamada direta identificável a essa rotina no pseudocódigo consultado, e a busca por referência absoluta 0x0048DDD0 no EXE não encontrou correspondência literal. A chamada pode ser indireta ou mediada por dispatch/ponteiro, mas isso ainda precisa ser demonstrado.

## Próxima pendência imediata
Rastrear o fluxo de dados entre o retorno de `Proc_8_1_48D1E0`, os Variant/BSTR temporários e o eventual chamador de `Proc_8_3_48DDD0`. Em paralelo, mapear a soma x87 de [ebp-14h] até o trecho final em 0048F0F0–0048F36C. Não equiparar automaticamente o valor decodificado, o valor XOR intermediário e a senha gerada.

## REV34 — chamador direto identificado

A busca integral no BAS REV32 encontrou uma chamada direta:
- `Proc_8_2_48D730`, em `0048D794`, chama `Proc_0048DDD0`, endereço da `Proc_8_3_48DDD0` (`GeraSenhaMetaNEW`).
- O pseudocódigo representa a chamada como `Proc_0048DDD0(var_58, edx, ecx)`.
- Em seguida, `0048D79D` representa `var_58 = 0`; em `0048D7D0`, o fluxo testa `word ptr var_34 > 0`, chama `basSenhaMes.VTable_000006FC` e abre `frmSenhaMes`.
- Em caso de falha, incrementa `var_34` e repete a tentativa; ao esgotar, exibe `Senha INCORRETA.` e encerra.

Isso fecha a relação estrutural entre o fluxo de solicitação da senha mensal e `GeraSenhaMetaNEW`: a rotina é invocada por `Proc_8_2_48D730`, não diretamente pelos pontos de leitura do recordset em `Proc_8_0_489B40`.

### Limite da conclusão
A representação dos argumentos e retorno no BAS é inconsistente (uso de `var_58`, registradores `edx/ecx`, reset de `var_58` logo após a chamada e teste separado de `var_34`). Portanto, ainda não está provado qual string chega a `arg_C), nem se `var_58` é argumento ByRef, temporário/retorno ou artefato da reconstrução. A próxima etapa é inspecionar a convenção de chamada nativa em `0048D784–0048D7D5` e o prólogo de `0048DDD0`, identificando a pilha de argumentos e os VARIANT descriptors. Não inferir que o campo `Ultimo` seja passado diretamente.

## Atualização de fluxo de autenticação
O fluxo de `Proc_8_2_48D730` usa o resultado de `GeraSenhaMetaNEW` em uma verificação iterativa e, após sucesso, invoca `basSenhaMes.VTable_000006FC` e abre `frmSenhaMes`. O ramo de falha apresenta `Senha INCORRETA.` e termina a aplicação.

## REV35 — convenção de chamada nativa

Inspeção dos bytes do PE em `0048D780–0048D7B8` confirmou a sequência nativa do call site:
```asm
0048D78D  lea eax,[ebp-58h]
0048D790  push eax
0048D791  call 0048DDD0
0048D796  lea ecx,[ebp-58h]
0048D799  push ecx
0048D79A  call dword ptr [00401040]
```
(Ajuste: o alvo direto do CALL em `0048D791` é `0048DDD0`; o segundo CALL é rotina da VB runtime.)

Isso prova que o chamador passa o endereço do slot local `[ebp-58h]` para `GeraSenhaMetaNEW`, e não o endereço de um campo do recordset diretamente. No prólogo da rotina `0048DDD0`, o primeiro argumento explícito é recebido em `[ebp+0Ch]`, coerente com um parâmetro Variant/BSTR passado por referência no modelo VB6.

### Resultado do rastreamento
- Chamador direto: `Proc_8_2_48D730`.
- Argumento entregue: endereço do local `[ebp-58h]` do chamador.
- Tipo/valor contido nesse local antes da chamada: ainda não determinado.
- Ligação direta entre esse local e `Ultimo` de `_TabCod`: ainda não provada.

A representação BAS `Proc_0048DDD0(var_58, edx, ecx)` omite a semântica de ponteiro; o assembly corrige isso: é passado o endereço de `var_58`. O segundo CALL da VB runtime imediatamente depois não deve ser confundido com a chamada de geração.

## Próxima verificação
Rastrear todas as escritas em `[ebp-58h]` no frame de `Proc_8_2_48D730` antes de `0048D791`, e identificar se esse Variant recebe conteúdo por inicialização local, retorno de outra rotina, ou cópia do campo `Ultimo`. Também conferir a rotina IAT em `00401040` para interpretar a limpeza/cópia pós-chamada sem depender do pseudocódigo.


## REV36 — correção dos offsets do call site e mapeamento da runtime

Releitura dos bytes do PE corrigiu os offsets do call site em `Proc_8_2_48D730`:

```asm
0048D790  8D 45 A8             lea eax,[ebp-58h]
0048D793  50                   push eax
0048D794  E8 37 06 00 00       call 0048DDD0
0048D799  8D 4D A8             lea ecx,[ebp-58h]
0048D79C  51                   push ecx
0048D79D  FF 15 40 10 40 00    call dword ptr [00401040]
```

A IAT do PE identifica `[00401040]` como `MSVBVM60!__vbaStrVarMove`. Portanto, o segundo call é uma operação de movimentação de valor string/Variant da runtime VB6, não uma chamada a algoritmo criptográfico. O endereço `[00401358]` mapeia para `MSVBVM60!__vbaStrMove`.

O slot local passado à rotina é `[ebp-58h]` (deslocamento `A8h`), por endereço. A inspeção do bloco inicial da rotina chamadora não encontrou uma atribuição explícita a esse slot antes do call direto; assim, não há evidência para dizer que ele contém `Ultimo`, a chave XOR, ou qualquer entrada concreta. A hipótese de que seja um slot de saída/temporário gerido pela runtime é plausível, mas ainda não está demonstrada: a rotina chamada usa `arg_C` em operações de leitura de string (`Len`, `Mid$`, conversões numéricas), o que exige esclarecer como o valor chega ao slot antes da leitura.

O corpo de `Proc_8_3_48DDD0` termina em `0048F36C` com saída de Sub e limpeza de runtime; não foi localizada no BAS uma atribuição inequívoca que associe o valor de retorno a `Ultimo`. A rotina executa duas chamadas a `Proc_8_5_48F850` (Modulo11), mas seus retornos e a cadeia de entrada ainda precisam ser rastreados no assembly, sem confiar nos pseudônimos de variáveis gerados pelo decompilador.

**Estado REV36:** endereços do call site corrigidos; IAT de `00401040` e `00401358` identificada; conteúdo/origem efetiva do argumento `arg_C` continua pendente. Nenhuma senha foi validada ou recuperada nesta etapa.


## REV37 — resolução dos argumentos de GeraSenhaMetaNEW

A leitura da pilha no call site `0048D794` resolve a ambiguidade dos argumentos. Antes da chamada, a sequência é:

```asm
0048D78C  68 88 C1 4D 00       push 004DC188
0048D791  8D 45 A8             lea eax,[ebp-58h]
0048D794  50                   push eax
0048D795  E8 37 06 00 00       call 0048DDD0
```

Como a chamada x86 empilha os argumentos da direita para a esquerda, no prólogo de `0048DDD0`:
- `[ebp+08h]` recebe o endereço do slot local `[ebp-58h]` do chamador;
- `[ebp+0Ch]` recebe o endereço global `004DC188`.

O próprio assembly da rotina confirma que o valor em `[ebp+0Ch]` é usado como entrada: ele é copiado para um temporário e submetido a operações equivalentes a `Len`, `Mid$` e conversões numéricas. Portanto, a entrada textual efetiva de `GeraSenhaMetaNEW` é a string global `004DC188`, e não o slot local `[ebp-58h]`. O slot local é um argumento ByRef separado, provavelmente saída/retorno, embora a semântica final desse parâmetro ainda dependa da análise dos stores feitos pela rotina.

A busca de referências absolutas a `004DC188` no executável encontrou dois locais relevantes: `0048A83A` (escrita/movimentação para a global via `__vbaStrMove`) e `0048D78C` (leitura/passagem como argumento). O pseudocódigo da rotina chamadora mostra que, imediatamente antes da região de escrita, ela calcula mês e ano a partir de `arg_10`, aplica `Proc_0048F4B0` a valores formatados e concatena strings. Isso sugere que a global é construída no fluxo de montagem de uma referência temporal, mas ainda não se deve afirmar seu formato ou conteúdo exato sem decodificar integralmente a sequência de concatenação e o destino de cada temporário.

**Conclusão confirmada REV37:** a origem imediata do texto consumido por `GeraSenhaMetaNEW` é `004DC188`; a rotina chamadora constrói essa string pouco antes do call, na região `0048A7xx–0048A83A`, usando dados derivados de `arg_10` (mês/ano). A origem de `arg_10` e o conteúdo exato da string permanecem pendentes. Nenhuma senha foi validada nesta etapa.


## REV38 — cadeia de construção de 004DC188 e origem temporal

### Call site corrigido
A sequência nativa efetiva em `Proc_8_2_48D730` é:
```asm
0048D78C  68 88 C1 4D 00       push 004DC188
0048D791  8D 45 A8             lea eax,[ebp-58h]
0048D794  50                   push eax
0048D795  E8 37 06 00 00       call 0048DDD0
```
Assim, `[ebp+08h]` da rotina chamada recebe o endereço do slot local `[ebp-58h]`; `[ebp+0Ch]` recebe o ponteiro da global BSTR `004DC188`. Esta sequência prevalece sobre os offsets incorretos registrados em REV35/REV36. O segundo call de runtime em `0048D79D` é independente.

### Construção da entrada textual
O BAS da rotina `Proc_8_0_489B40` e o trecho nativo `0048A739–0048A85A` demonstram:
1. `arg_10` é copiado para dois temporários Variant;
2. são executados `Month(arg_10)` e `Year(arg_10)`;
3. o ano é reduzido a dois caracteres por `Right$(...,2)`;
4. mês e dois últimos dígitos do ano são enviados separadamente a `Proc_0048F4B0`;
5. os resultados são concatenados e movimentados para a global `004DC188`.

A gravação final usa helpers de movimentação de Variant/string e BSTR. Portanto, a entrada de GeraSenhaMetaNEW deriva de uma referência temporal mês/ano. Ainda não se conhece o valor efetivo de `arg_10`, nem o texto final da global.

### Limite da reconstrução de Proc_0048F4B0
O BAS mostra o literal `0041CCE8 = "Modulo11"`, `String$(...,8)`, `Format$(arg_C,8)` e referência ao helper `StrZero` no módulo `basSenhaMes`. O literal "Modulo11" é contexto/descritor, não o formato numérico. A largura 8 sugere formatação/preenchimento, mas a direção do preenchimento e o tratamento de sinais/decimais ainda não estão provados. Não implementar uma equivalência definitiva até rastrear argumentos e retorno nativos.

### Estado REV38
Confirmado: global de entrada `004DC188`; componentes mês e dois últimos dígitos do ano derivados de `arg_10`; passagem dos dois componentes por `Proc_0048F4B0`; concatenação e gravação na global; offsets do call site corrigidos.

Pendente: localizar o chamador que fornece `arg_10` (não presumir data atual); obter o BSTR final; reconstruir `Proc_0048F4B0`/ `StrZero`; rastrear retorno ByRef e Modulo11 até a validação.

Nenhuma senha foi calculada ou validada nesta revisão.


## REV39 — chamador de Proc_8_0_489B40 localizado

A busca integral por referências a `Proc_8_0_489B40` encontrou um call site em `004AD7B5`, no procedimento chamador do fluxo principal:

```vb
loc_004AD78D: var_2C = "0107"
loc_004AD797: ecx = var_44
loc_004AD7A2: var_28 = var_2C
loc_004AD7B5: Proc_00489B40(var_2C, edx, var_28)
```

No modelo de argumentos reconstruído pelo BAS, o terceiro argumento da chamada corresponde ao parâmetro `arg_10` (offset `[ebp+10h]`) de `Proc_8_0_489B40`. O valor atribuído a `var_28` imediatamente antes da chamada vem de `var_2C`, que recebe o literal string `"0107"`.

**Nova conclusão, com ressalva de coerção VB6:** o valor fornecido ao parâmetro temporal não deve ser presumido como a data atual do sistema. O call site fornece o texto literal `"0107"` por meio do terceiro argumento. Dentro de `Proc_8_0_489B40`, esse Variant é usado em `Month(arg_10)` e `Year(arg_10)`, de modo que a runtime VB6 precisa convertê-lo segundo as regras de coerção de data/número e a configuração regional efetiva. Ainda não se deve interpretar `0107` como uma data específica (por exemplo, 01/07 ou 01/2007) sem reproduzir a coerção real do runtime e confirmar o subtipo Variant transmitido no call site.

### Próxima verificação
1. Inspecionar o assembly de `004AD78D–004AD7B5` para confirmar se `"0107"` é passado como BSTR/Variant ou convertido antes da chamada.
2. Determinar a coerção efetiva de `Month` e `Year` aplicada a esse valor.
3. Aplicar os resultados à reconstrução de `Proc_0048F4B0` e então calcular o conteúdo concreto de `004DC188`.

Nenhum resultado de senha foi validado.


## REV40 — correção da origem de arg_10 e fluxo normal de formatação

### Correção da conclusão REV39: "0107" não é arg_10

A inspeção dos bytes do call site em `004AD78D–004AD7C0` mostra a preparação dos argumentos:

```asm
; trecho final antes da chamada
004AD7A9  68 84 C2 4D 00       push 004DC284
004AD7AE  8D 45 D4             lea eax,[ebp-2Ch]
004AD7B1  50                   push eax
004AD7B2  8D 4D D8             lea ecx,[ebp-28h]
004AD7B5  51                   push ecx
004AD7B6  E8 86 C3 FD FF       call 00489B40
```

A convenção x86 (argumentos empilhados da direita para a esquerda) implica:
- primeiro argumento: endereço do local `[ebp-28h]`;
- segundo argumento: endereço do local `[ebp-2Ch]`;
- terceiro argumento, correspondente a `arg_10`: endereço global `004DC284`.

O BAS mostra `var_2C = "0107"` e a cópia desse valor para `var_28`, mas ambos são os dois primeiros argumentos ByRef. Portanto, a afirmação REV39 de que `"0107"` era o valor de `arg_10` está corrigida e deve ser desconsiderada.

### Natureza provável de 004DC284

As referências no BAS mostram que `004DC284` é também usado como valor numérico de precisão dupla:
- em `004B8543`, é referenciado na rotina de tratamento de estado/data;
- em `004B8563` e `004B8594`, o código compara valores com o conteúdo de `004DC284` por instruções x87 `FCOMP real8 ptr [004DC284]`;
- em `004B8616–004B866A`, a mesma global participa de uma chamada `DateDiff` e de comparação temporal;
- no trecho `004B8417–004B8515`, o fluxo consulta a propriedade identificada como `"Dt"` e converte um Variant para data com `__vbaDateVar`.

Isso é consistente com `004DC284` armazenar um valor de data VB/OLE Automation (serial Double), ou um valor temporal numericamente compatível. O uso como data deve ser confirmado pela escrita efetiva na global e pelo descritor Variant; não assumir ainda qual dia/mês/ano ela representa. O ponto importante é que `GeraSenhaMetaNEW` recebe essa referência temporal, não o literal `"0107"`.

### Proc_0048F4B0: caminho normal e fallback

A leitura do assembly `0048F4B0–0048F812` esclarece o fluxo:
- `0048F57C` prepara e chama a função de runtime VB6 correspondente a `Format$(arg_C, 8)`;
- em `0048F58C–0048F5AE`, o resultado é encaminhado e a execução salta diretamente para o epílogo normal;
- o bloco `0048F5B3–0048F790`, que resolve dinamicamente o nome `StrZero` no módulo `basSenhaMes`, é alcançado pelo caminho de tratamento de erro, não pelo caminho normal após a chamada de `Format$`;
- a rotina termina com limpeza dos temporários e retorno ByRef/Variant.

Logo, a hipótese de que `StrZero` seja o algoritmo principal de preenchimento estava incorreta: **o caminho normal usa `Format$(arg_C, 8)`**. `StrZero` é uma alternativa/fallback invocada no ramo de erro. O formato exato passado à runtime está representado pelo Variant literal numérico `8` no BAS; a semântica de coerção e o texto produzido dependem da implementação VB6 de `Format$` e do tipo real do argumento.

### Estado após REV40

Confirmado:
- `arg_10` recebe o endereço de `004DC284`, não o literal `"0107"`;
- `"0107"` ocupa os dois primeiros argumentos locais da chamada;
- `004DC284` é tratado em outros trechos como valor numérico Double e participa de operações de data/DateDiff;
- `Proc_0048F4B0` usa `Format$(arg_C,8)` no caminho normal;
- `StrZero` pertence ao ramo alternativo de tratamento de erro.

Pendente:
- localizar a escrita/atribuição efetiva de `004DC284` e determinar seu valor em execução;
- confirmar o subtipo e o conteúdo de `arg_10` na entrada de `Proc_8_0_489B40`;
- reproduzir exatamente `Format$(...,8)` no runtime VB6 para os dois componentes;
- obter o BSTR final em `004DC188` e prosseguir com o algoritmo de GeraSenhaMetaNEW.

A conclusão REV39 sobre `"0107"` como terceiro argumento está formalmente substituída por esta revisão. Nenhuma senha foi calculada ou validada.


## REV41 — atualização temporal da global 004DC284 localizada

A busca de referências revelou que `004DC284` é atualizada no evento `frmSorteioRandomico.tmrRelogio_Timer` (início em `004B7730`). O pseudocódigo registra:

```vb
loc_004B7824: var_78 = &H4DC284
loc_004B782B: var_80 = &H4007
loc_004B7850: call __vbaDateVar(DateAdd(..., var_2C, ...))
...
loc_004B78AF: var_78 = &H4DC284
loc_004B78B6: var_80 = &H4007
loc_004B78EA: txtDt_Atual.Text = Format$(&H4007, 8)
```

O fluxo nativo prepara `004DC284` como destino Variant/Date para o resultado de `DateAdd`, e depois usa o mesmo valor para atualizar o texto exibido em `txtDt_Atual`. Outras rotinas comparam esse valor por Double e o passam a operações de data, coerente com serial OLE Automation.

Combinando REV40 e REV41:
- `Proc_8_0_489B40` recebe `004DC284` como terceiro argumento ByRef/Variant;
- `004DC284` é mantida pelo timer de relógio/data da tela `frmSorteioRandomico`;
- o valor temporal usado por `Month` e `Year` não é o literal `"0107"`;
- `"0107"` continua sendo um dos argumentos locais de outra finalidade no call site;
- o valor efetivo depende do resultado de `DateAdd` e do Variant `var_2C` que alimenta essa chamada.

O decompilador corrompeu os argumentos da chamada `DateAdd` (inclusive a representação do intervalo), então ainda não se pode afirmar se o timer aplica algum ajuste ao instante recebido nem qual valor exato de data é armazenado. É necessário resolver a pilha de argumentos nativa de `004B7824–004B7850` e identificar a origem de `var_2C`.

### Estado REV41
Confirmada a rotina que atualiza a global temporal: `tmrRelogio_Timer`. A origem imediata é um resultado de `DateAdd`; a origem de sua data-base e o intervalo/quantidade permanecem pendentes. A reconstrução de `Format$(...,8)` também ainda exige confirmar o conteúdo do Variant de formato e o resultado concreto no runtime VB6.

Nenhuma senha foi calculada ou validada.


## REV42 — confirmação nativa do incremento do relógio e limites da reconstrução (2026-12-21)

### Evidência no código nativo de `tmrRelogio_Timer`

Foi reextraído o PE `Sorteio.exe` (909.312 bytes) e convertido o RVA para offsets de arquivo, evitando depender apenas do pseudocódigo do decompilador. No bloco `004B7824–004B7860`, a sequência efetiva é:

```asm
004B7824  C7 45 88 84 C2 4D 00   mov [ebp-78h],004DC284
004B782B  C7 45 80 07 40 00 00   mov [ebp-80h],004007h
004B7833  8D 55 80               lea edx,[ebp-80h]
004B7836  52                     push edx
004B7837  68 00 00 F0 3F         push 1.0 (Double)
004B783C  6A 00                  push 0
004B783E  68 3C 89 41 00         push 0041893Ch
004B7843  8D 45 C0               lea eax,[ebp-40h]
004B7846  50                     push eax
004B7847  FF 15 A0 10 40 00      call dword ptr [004010A0]
004B784D  8D 4D C0               lea ecx,[ebp-40h]
004B7850  FF 15 78 12 40 00      call dword ptr [00401278]
004B7856  DD 1D 84 C2 4D 00      fstp qword ptr [004DC284]
```

O resultado da chamada é convertido/transferido e gravado como Double em `004DC284`. Isso confirma o papel de destino temporal do global. A instrução `push 1.0` é um argumento numérico efetivo da operação. O ponteiro `0041893C` e o helper `[004010A0]` ainda exigem resolução inequívoca da tabela de imports/descritor de strings para identificar a unidade de intervalo e a assinatura completa; por isso, não se registra como fato fechado que o incremento seja de um segundo, embora o procedimento também formate o valor como `HH:MM:SS`.

### Origem de `var_2C`

O pseudocódigo mostra `Set var_2C = var_2C` após chamadas COM de propriedade do objeto do formulário e desabilita o timer antes da atualização. Essa linha é uma reconstrução imperfeita de uma chamada de propriedade/Variant e não prova que `var_2C` seja `Now`, a data do sistema ou um valor constante. A data-base exata e a semântica de `0041893C` permanecem pendentes.

### Conclusão operacional

- Confirmado: `004DC284` recebe o resultado temporal da rotina chamada em `004B7847`.
- Confirmado: o argumento numérico imediato é Double `1.0`.
- Confirmado: o mesmo global é posteriormente formatado para exibição em `txtDt_Atual` com o padrão textual `HH:MM:SS`.
- Não confirmado: unidade do intervalo, data-base inicial, e se o valor temporal usado por `GeraSenhaMetaNEW` é exatamente o mesmo estado exibido ao usuário em todos os fluxos.
- Consequência: ainda não há base suficiente para brute force ou para afirmar uma senha mensal recuperada.


## REV43 — resolução da chamada DateAdd e intervalo efetivo (2026-12-21)

A tabela de imports PE foi percorrida diretamente. O slot IAT `004010A0` importa `MSVBVM60.DLL` por ordinal `661`; o ordinal 661 é `rtcDateAdd`. Portanto, a chamada em `004B7847` não é um helper genérico: é efetivamente a função VB6 `DateAdd(Interval, Number, Date)`. Referências técnicas para a identificação do ordinal: documentação/reversing de VB6 e tabela de exports do MSVBVM60. <https://sandsprite.com/vb-reversing/EnigmaGroup_VB%20function%20description%20for%20reversing.pdf> <https://strontic.github.io/xcyclopedia/library/msvbvm60.dll-9618E4752B19CE24EFD729C662C8DB1E.html>

A pilha preparada imediatamente antes da chamada contém:
- endereço de resultado `[ebp-40h]`;
- ponteiro para a string de intervalo em `0041893C`;
- os dois DWORDs `00000000h` e `3FF00000h`, que juntos codificam o Double IEEE-754 `1.0`;
- endereço do argumento Date em `[ebp-80h]`.

A string em `0041893C` começa com o caractere UTF-16 `s`, compatível com o intervalo VB `"s"` (segundos). Assim, a operação efetiva é `DateAdd("s", 1#, data_base)`: incrementa a data-base em um segundo. O retorno é passado por `__vbaDateVar` e gravado como Double em `004DC284`. A rotina formata depois o mesmo valor para `txtDt_Atual` com `HH:MM:SS`.

### Correção do status REV42

REV42 deixou a unidade em aberto por falta de identificação do ordinal. Essa dúvida está resolvida: `004010A0 = MSVBVM60!rtcDateAdd` ordinal 661 e o intervalo é `"s"`; o incremento é de um segundo. Continua pendente identificar de onde vem a data-base entregue em `[ebp-80h]` e o caminho exato que popula `var_2C`/a referência temporal antes do timer. Não se deve inferir `Now` sem essa rastreabilidade.


## REV44 — rastreamento do valor-base no timer (2026-12-21)

### Sequência nativa anterior a DateAdd

A reextração do intervalo `004B7780–004B7860` confirma a seguinte sequência:

```asm
004B77A0  mov edx,[ebp+08h]       ; Me
004B77A3  mov eax,[edx]          ; vtable de Me
004B77A5  mov ecx,[ebp+08h]      ; Me
004B77A8  push ecx
004B77A9  call dword ptr [eax+314h]
004B77AF  push eax
004B77B0  lea edx,[ebp-2Ch]
004B77B3  push edx
004B77B4  call dword ptr [004010FCh]
004B77BA  mov [ebp-0B8h],eax
...
004B7814  lea ecx,[ebp-2Ch]
004B7817  call dword ptr [004013ACh]
...
004B7833  lea edx,[ebp-80h]
004B7836  push edx
004B7837  push 1.0
004B783C  push 0
004B783E  push 0041893Ch
004B7843  lea eax,[ebp-40h]
004B7846  push eax
004B7847  call dword ptr [004010A0] ; rtcDateAdd
```

O valor usado como data-base por `DateAdd` é o Variant local `var_2C`, previamente preenchido com o retorno de uma chamada virtual de `Me` (slot de vtable +`314h`). O resultado dessa chamada é copiado para o Variant local por um helper de runtime. O pseudocódigo `Set var_2C = var_2C` não identifica o nome da propriedade nem seu tipo concreto.

### O que está e não está provado

- Confirmado: a data-base não é criada por uma chamada direta a `Now` dentro do bloco nativo analisado; ela vem de um método virtual do objeto `Me`.
- Confirmado: o Variant obtido desse método é passado a `DateAdd("s", 1#, ...)`.
- Confirmado: o resultado é gravado no Double global `004DC284`.
- Pendente: identificar o método associado ao slot de vtable `+314h`, a interface/classe concreta de `Me`, e a cadeia que inicializa o valor retornado.
- Pendente: provar se esse valor é a propriedade `Dt` encontrada na rotina `004B84xx` ou outro membro temporal.

### Próximo alvo técnico

Cruzar a tabela de métodos/vtable do formulário `frmSorteioRandomico` e as referências à propriedade `Dt` com o slot `+314h`. A rotina `004B84xx` acessa um membro chamado `Dt` e o converte para Date; é uma pista de correlação, não prova de identidade com o getter do timer. Até esse cruzamento, não atribuir a data-base a `Now`, `Date` ou `Dt` por inferência.


## REV45 — correlação entre os globais temporais e os timers de sorteio (2026-12-21)

Foi ampliado o rastreamento para `tmrIniSorteio_Timer` (`004B8C80`) e para a rotina de relógio/controle que contém o acesso ao membro `Dt`.

### Evidência em tmrIniSorteio_Timer

O pseudocódigo decompilado mostra, em `004B8D97–004B8DD0`, uma chamada `DateDiff` cujo argumento de data inclui `004DC284`. O timer também prepara `004DC288` em outro argumento de data no bloco `004B8F0D–004B8F64`. Em seguida, calcula diferenças temporais e usa esses resultados para controlar o início/atraso do sorteio. Isso demonstra que `004DC284` e `004DC288` participam do controle temporal do sorteio, e não apenas da exibição de relógio.

### Evidência do membro Dt

Na rotina em torno de `004B8417`, o programa resolve dinamicamente o nome de membro `"Dt"` e converte o valor retornado para Date (armazenado como real8). A mesma rotina compara datas contra `004DC284` e chama `DateDiff` usando esse global. A proximidade funcional torna plausível que `Dt` seja um valor de data da rodada/configuração, mas não demonstra que seja o mesmo getter virtual chamado pelo timer em `004B77A9`.

### Conclusão revisada

- Confirmado: `004DC284` é atualizado por `DateAdd("s",1#,var_2C)` no timer do relógio.
- Confirmado: `004DC284` é reutilizado por `tmrIniSorteio_Timer` e pela rotina de verificação temporal que acessa o membro `Dt`.
- Confirmado: `004DC288` é outro global temporal utilizado junto com `004DC284` no controle de início do sorteio.
- Pendente: valor inicial de `004DC284`, origem de `004DC288`, identidade do método virtual no slot `+314h`, e relação de identidade (ou não) com o membro `Dt`.
- Não concluir que `Dt` seja a data-base do relógio ou que os globais sejam entradas diretas de `GeraSenhaMetaNEW` sem rastrear os respectivos stores e consumidores.

### Próxima investigação

Rastrear todos os stores para `004DC284` e `004DC288`, além dos consumidores de `004DC188`, e identificar o construtor/loader que inicializa os valores temporais. Priorizar os caminhos de inicialização do formulário e da configuração de rodada, sem executar brute force enquanto o caminho de dados da senha não estiver fechado.


## REV46 — inventário de referências cruzadas dos globais temporais (2026-12-21)

Foi feita varredura byte a byte do PE por referências absolutas aos endereços 004DC284, 004DC288 e 004DC188. O inventário confirma que 004DC188 continua restrito, no código nativo localizado, à construção em 0048A83A e à passagem para GeraSenhaMetaNEW em 0048D78C. Não apareceu uma segunda cadeia independente que justifique tratá-lo como buffer temporal global.

### Referências de 004DC284 / 004DC288

- 004B7827 e 004B7858: o timer grava em 004DC284 o resultado de DateAdd("s", 1#, var_2C).
- 004B78B2: há outro bloco no mesmo timer que prepara a mesma global como destino de conversão/atribuição temporal; a semântica final deve ser lida com o restante do bloco, não classificada como inicialização independente.
- 004B7D68: outro store fstp real8 em 004DC284, dentro do handler tmrHora_Timer (004B7C50). Isso prova que o valor também é atualizado por um segundo timer.
- 004B7E03 e 004B7E3C: o handler tmrHora_Timer prepara 004DC284 como argumento de operações de data/hora; não são stores do global.
- 004B3DAF e 004B3DB8: código do evento cmdProgramacao_UnknownEvent_9 copia os globais para campos do objeto ([eax+44h] e [edx+48h]). É propagação, não origem.
- 004B853F, 004B8565 e 004B8596: a rotina que acessa o membro Dt copia 004DC284 e 004DC288 para temporários e os compara.
- 004B8F09, 004B8DA7 e 004B861C: tmrIniSorteio_Timer lê ambos os globais para cálculos temporais.
- 004B9E84 e 004BA135: tmrSorteio_Timer também lê os dois globais e os transfere para campos do objeto/temporários.
- 004D6DFC: Proc_15_46_4D6DA0 lê os dois valores para alimentar operações subsequentes.

### Papel de Proc_15_46_4D6DA0

O corpo de Proc_15_46_4D6DA0 (004D6DA0) chama Proc_14_3_4A4860 e Proc_14_5_4A7190 passando referências aos globais temporais. A rotina segue manipulando controles/objetos do formulário e membros de programação/rodada, incluindo ID_Programacao e Cd_Rodada. Portanto, é um integrador de estado visual/da programação que consome os horários; não há evidência suficiente de que seja o inicializador primário dos dois valores.

### Conclusão da REV46

- Confirmado: 004DC284 possui pelo menos dois pontos de atualização temporizada: tmrRelogio_Timer e tmrHora_Timer.
- Confirmado: 004DC288 é consumido em conjunto com 004DC284 por timers e rotinas de programação/rodada.
- Confirmado: cmdProgramacao_UnknownEvent_9 propaga ambos para campos de objeto.
- Confirmado: Proc_15_46_4D6DA0 é consumidor/integrador e não pode ser declarado como origem dos valores.
- Pendente: stores iniciais de 004DC288, inicialização antes da primeira execução dos timers, origem concreta do getter virtual [vtable+314h], e vínculo entre esse getter e o membro Dt.
- Pendente: verificar se os dois valores temporais são entradas de GeraSenhaMetaNEW; os xrefs atuais não demonstram esse vínculo.

A investigação da senha permanece sem brute force: os parâmetros de data/hora, a normalização numérica e a coerção VB6 ainda precisam ser determinados com exatidão.


## REV47 — origem alternativa de 004DC284 e estado inicial de 004DC288 (2026-12-21)

### Atualização pelo timer tmrHora_Timer

A reanálise do bloco nativo `004B7D5A–004B7D68` confirmou a chamada a `Proc_004A1DE0` com os argumentos efetivos provenientes de `Me` (campos/flags em offsets `+34h` e `+38h`) e, em seguida, a gravação do retorno x87 em `004DC284` (`fstp real8 ptr [004DC284]`). Portanto, o valor não é uma cópia simples de `Now`: ele é produzido por uma rotina própria que recebe parâmetros de estado do formulário.

O mesmo procedimento aparece em outros caminhos, inclusive na rotina de controle em torno de `004D33FA` e no bloco `004B86E8`, mostrando que `Proc_004A1DE0` é um conversor/calculador de valor temporal reutilizado pelo fluxo de programação e de sorteio. O corpo nativo inicia em `004A1DE0`; a análise preliminar mostra chamadas a métodos de objeto em offsets variados e construção de argumentos Variant, mas ainda não autoriza nomear sua fórmula como Date, Now ou DateAdd sem terminar a decodificação do corpo.

### Estado de 004DC288

A varredura do PE encontrou seis referências absolutas a `004DC288`, todas em instruções de leitura (por exemplo `mov eax,[004DC288]` em `004B9E8C`, `004BA13D` e `004D6E05`). Não foi localizado store direto por endereço absoluto. O conteúdo inicial no arquivo PE, no segmento `.data`, é zero (bytes `00 00 00 00 00 00 00 00` para o Double em `004DC288`).

Isso permite afirmar apenas que o valor inicial da imagem é `0.0` e que os usos localizados o leem. Ainda não prova que o global permaneça zero durante a execução: ele pode ser alterado por escrita indireta, por alias/Variant, por inicialização do runtime ou por uma referência que não contenha o endereço absoluto literal.

### Implicação para o rastreamento

- Confirmado: `tmrHora_Timer` grava em `004DC284` o retorno de `Proc_004A1DE0`.
- Confirmado: `Proc_004A1DE0` é chamada também por outras rotinas do fluxo de sorteio/programação.
- Confirmado: `004DC288` começa com Double zero na imagem PE; os seis xrefs literais identificados são leituras.
- Pendente: reconstrução completa de `Proc_004A1DE0`, com mapeamento dos argumentos e membros lidos.
- Pendente: provar ou excluir escritas indiretas em `004DC288` e identificar o papel temporal do valor.
- Pendente: relação entre os globais e os parâmetros reais de `GeraSenhaMetaNEW`; ainda não há evidência de ligação direta.

A busca de senha não deve avançar por brute force nesta fase. O caminho temporal ainda está em reconstrução e não foi demonstrado que seja entrada da rotina de geração da senha mensal.


## REV48 — Proc_13_0_4A1DE0 identificada como resolvedora de data do servidor (2026-12-21)

A leitura integral do pseudocódigo entre 004A1DE0 e 004A25B1 resolveu a principal ambiguidade da REV47: Proc_004A1DE0 não é apenas uma função matemática de conversão do relógio local. Ela consulta a data/hora do banco de dados e tem um caminho alternativo de leitura de campo do objeto de consulta.

### Evidência direta no código reconstruído

- `004A209C`: monta a instrução SQL literal `Select getDate() as Dt_Atual`.
- `004A211A`: executa a operação por chamada virtual do objeto de acesso a dados.
- `004A2245–004A2298`: obtém o campo `Dt_Atual` do recordset/objeto criado.
- `004A233A–004A2340`: converte o Variant obtido para Date (`__vbaDateVar`) e grava o resultado Double no temporário de retorno `var_28`.
- Caminho alternativo iniciado em `004A2364`: procura o campo `Dt_Servidor` no objeto `qryBINGO` e segue pelo fluxo de leitura/erro correspondente.

Portanto, o valor retornado por `Proc_004A1DE0` é um serial de data/hora OLE Automation convertido a partir do valor `Dt_Atual` obtido por `GETDATE()` no SQL Server, ou pelo caminho alternativo `qryBINGO.Dt_Servidor` quando o primeiro caminho não é usado/obtido. A rotina não é uma simples soma ou formatação de horário.

### Relação com os timers

- `tmrHora_Timer` chama `Proc_004A1DE0` com dois valores Word lidos de `Me+34h` e `Me+38h`, além de `Me`; o retorno é gravado em `004DC284`.
- `tmrRelogio_Timer` lê um Variant/Date base obtido de membro virtual de `Me` e executa `DateAdd("s",1#,base)`, atualizando `004DC284` a cada segundo.
- O valor `004DC284` é assim um relógio baseado em horário de servidor, e não há evidência de que seja `Now()` local.
- `004DC288` continua com inicialização estática zero observada no PE; sua semântica permanece pendente.

### Implicação para GeraSenhaMetaNEW

A rotina mensal recebe `004DC188`, construído em outro fluxo com mês/ano de referência. A descoberta de que `004DC284` é horário de servidor melhora a compreensão do estado temporal global, mas não demonstra que `004DC284` ou `004DC288` sejam argumentos da senha mensal. Não misturar `Dt_Atual` do servidor com o mês/ano usado para gerar `004DC188` sem rastrear um fluxo de dados que conecte ambos.

### Estado da reconstrução

- Confirmado: `Proc_004A1DE0` consulta `GETDATE()` no SQL Server e converte `Dt_Atual` para Date/Double.
- Confirmado: existe caminho alternativo envolvendo `qryBINGO.Dt_Servidor`.
- Confirmado: `tmrHora_Timer` usa o retorno para atualizar `004DC284`.
- Confirmado: o relógio global não deve ser modelado como `Now()` local.
- Pendente: mapear exatamente as condições dos dois caminhos e o significado dos dois parâmetros Word; identificar a origem e semântica de `004DC288`; comprovar qualquer influência desses valores na senha mensal.

Nenhum brute force foi executado: a nova evidência não fecha os argumentos de `GeraSenhaMetaNEW` nem a chave efetiva da validação mensal.


## REV49 — Parâmetros de Proc_004A1DE0 não influenciam a seleção da data (2026-12-21)

A revisão do corpo nativo completo `004A1DE0–004A25B1`, incluindo a busca por referências aos argumentos de entrada na pilha, esclareceu as chamadas aparentemente inconsistentes observadas na REV48.

### Parâmetros ignorados

As chamadas encontradas em `tmrHora_Timer`, `tmrIniSorteio_Timer`, `Proc_15_45_4D64C0` e outros fluxos passam valores diferentes (campos WORD, `Me`, flags Booleanas e constantes `1,1`). No corpo nativo da rotina não há leitura direta dos argumentos recebidos em `[ebp+08h]`, `[ebp+0Ch]` ou `[ebp+10h]`. A lógica de seleção da data depende de estado global e de objetos acessados pela rotina, não desses valores passados pelos chamadores.

Assim, as chamadas com argumentos diferentes não significam que existam modos de data controlados por esses argumentos. O pseudocódigo do decompilador atribui parâmetros aos callsites, mas a rotina os ignora.

### Fluxo de decisão confirmado

1. Em `004A1E3A–004A1E51`, a rotina lê o objeto global `004DC138`, acessa o membro em `+24h` e testa se o objeto está disponível.
2. Se disponível, cria o objeto de consulta, configura os parâmetros/propriedades de execução e executa `Select getDate() as Dt_Atual` por chamada virtual em `004A211A`.
3. Em `004A2245–004A2340`, obtém `Dt_Atual`, converte o Variant para Date e grava o Double de retorno em `var_28`.
4. Se o objeto global não estiver disponível, desvia em `004A2179` para obter `Dt_Servidor` do objeto `qryBINGO`, via `Proc_004D89D0`; o fluxo valida o resultado e trata erros antes de encerrar.

O ramo primário é, portanto, a consulta SQL `GETDATE()` quando o objeto global de acesso a dados está disponível. O ramo alternativo lê `qryBINGO.Dt_Servidor`. Não é um seletor baseado nos dois primeiros argumentos da chamada.

### Callers e contexto

- `tmrHora_Timer` (`004B7D61`) chama a função depois de testar campos em `Me+34h` e `Me+38h`; esses testes pertencem ao chamador e controlam se a chamada ocorre, mas os campos não são consumidos pela rotina como argumentos.
- `tmrIniSorteio_Timer` (`004D33FA`) usa o retorno Double em uma comparação temporal.
- `Proc_15_45_4D64C0` (`004D651B`) usa o retorno em `DateDiff` e em lógica de atualização de `Dt_ProxTurno`.
- Há também chamada com `1,1` em `004D3444`, sem que esses valores alterem a lógica interna da rotina.

### Implicações e limites

- Confirmado: a rotina é uma função sem parâmetros efetivos, apesar de os callsites empilharem argumentos.
- Confirmado: a disponibilidade do objeto global `004DC138+24h` seleciona o ramo `GETDATE()` versus `qryBINGO.Dt_Servidor`.
- Confirmado: o valor retornado é convertido para Date/Double OLE Automation.
- Pendente: identificar a classe concreta e o ciclo de vida do objeto global `004DC138`; mapear a inicialização de `qryBINGO.Dt_Servidor`; determinar se há algum fluxo indireto que leve esse horário ao código de senha mensal.
- Pendente: reconstruir a origem exata de `004DC188` e a rotina que concatena os componentes mês/ano antes de `GeraSenhaMetaNEW`.

Esta revisão não altera a conclusão sobre a senha mensal: ainda não existe prova de que `004DC284` ou `004DC288` participem da entrada criptográfica. Nenhuma senha foi validada e não foi executada força bruta.


## REV50 — Ligação comprovada entre horário SQL, `004DC188` e `GeraSenhaMetaNEW` (2026-12-21)

Esta revisão fecha um elo de fluxo de dados que permanecia pendente. A função `Proc_8_0_489B40` é a única chamada nativa direta encontrada para o endereço `00489B40` (callsite `004AD7B5`). Nesse callsite, o terceiro argumento efetivo é o global `004DC284`.

### Cadeia de dados confirmada

1. `tmrHora_Timer` chama `Proc_004A1DE0`; a função obtém `GETDATE()` do SQL Server ou, no ramo alternativo, `qryBINGO.Dt_Servidor`; o chamador grava o retorno em `004DC284`.
2. Em `004AD7A9–004AD7B6`, o chamador de `Proc_8_0_489B40` empilha os dois locais ByRef `[ebp-28h]` e `[ebp-2Ch]` e, como terceiro argumento, o endereço `004DC284`.
3. Dentro de `Proc_8_0_489B40`, os blocos `0048A743–0048A785` extraem `Month(arg_10)` e `Year(arg_10)`; em `0048A79B`, extraem os dois últimos caracteres do ano (`Right$(...,2)`).
4. Os dois componentes passam por `Proc_0048F4B0` em `0048A7DB` e `0048A7FE`; em seguida são concatenados e a string resultante é movida para o global `004DC188` em `0048A830–0048A843`.
5. Mais tarde, em `0048D78C–0048D794`, `004DC188` é passado como segundo argumento de `GeraSenhaMetaNEW` (`Proc_8_3_48DDD0`).

Logo, a entrada de data usada para formar `004DC188` deriva do horário do servidor (`004DC284`), e não de uma data local arbitrária. O componente de ano é explicitamente reduzido aos dois últimos dígitos antes da formatação. O helper `Proc_0048F4B0` é usado para formatar os componentes; o detalhe exato da máscara/zero-padding deve continuar sendo tratado conforme a análise de seu corpo nativo, sem assumir uma string final específica além do fluxo de concatenação.

### Importante: separação dos argumentos

O `004DC284` é o terceiro argumento de `Proc_8_0_489B40` (`arg_10`). Os locais `[ebp-28h]` e `[ebp-2Ch]` são os dois primeiros argumentos ByRef; o literal `0107` observado no pseudocódigo pertence a um desses locais, não substitui o terceiro argumento. Esta distinção preserva a correção introduzida na REV40.

### Impacto para a recuperação

- Confirmado: horário de servidor → `004DC284` → `Proc_8_0_489B40.arg_10`.
- Confirmado: `Month(arg_10)` e `Right$(CStr(Year(arg_10)),2)` alimentam os componentes usados para construir `004DC188`.
- Confirmado: `004DC188` é passado diretamente para `GeraSenhaMetaNEW`.
- Consequência: para reproduzir o valor real de `GeraSenhaMetaNEW`, é necessário usar o mês e o ano efetivos do horário de servidor que alimentou `004DC284` no momento da geração, e não simplesmente a data atual do computador nem uma data inferida.
- Pendente: decodificar exatamente a máscara e as coerções de `Proc_0048F4B0`; determinar se o campo de data do servidor foi capturado no instante do cálculo ou atualizado por timer antes da chamada; reconstruir o cálculo completo de `GeraSenhaMetaNEW` e validar a senha resultante contra o comportamento original.

A conexão temporal com a entrada da senha está agora comprovada estaticamente. Ainda não há senha mensal recuperada/validada e não foi executada força bruta.


## REV51 — Rotina auxiliar de formatação `Proc_8_4_48F4B0`

### Evidência nativa
- Corpo analisado em `0048F4B0–0048F812`.
- O pseudocódigo reconstruído registra no caminho normal:
  - `String$(word ptr [ecx], 8)` em `0048F54D`; o ponteiro vem do argumento ByRef `arg_10` (slot `[ebp+10h]`), e o segundo parâmetro é o literal numérico 8.
  - `Format$(arg_C, 8)` em `0048F57C`; o valor formatado vem do segundo argumento e o segundo parâmetro é o literal numérico 8.
- O caminho normal salta para a saída em `0048F5AE`; a procura dinâmica por `StrZero` em `basSenhaMes` começa na ramificação de erro, a partir de `0048F5B3`. Portanto, não há evidência de que `StrZero` seja o formatador do caminho normal.
- A constante em `0041CCE8` contém o texto `Modulo11` e aparece na preparação de contexto/erro da rotina; não há prova de que seja a máscara usada pelo `Format$` normal.
- A import table confirma que o executável usa MSVBVM60 e que os pontos de chamada são wrappers/runtime VB6. O ordinal 650 é invocado no trecho associado ao `Format$`; não atribuir-lhe um nome de exportação sem resolver a tabela de ordinais da versão exata da DLL.

### Conclusão e limites
- Confirmadas as duas expressões do pseudocódigo: `String$(arg_10, 8)` e `Format$(arg_C, 8)`.
- O literal `8` não deve ser reinterpretado como uma máscara de oito zeros. O significado exato depende da coerção VB6 do segundo argumento para o tipo esperado pelo runtime e ainda precisa de validação.
- O valor de `arg_10` em cada chamada, e a relação entre o resultado de `String$` e o resultado de `Format$`, ainda precisam ser fechados a partir dos callsites e dos temporários Variant.
- Assim, a forma final da string mensal/ano ainda não está provada. A cadeia temporal estabelecida na REV50 permanece válida, mas não se deve declarar zero-padding nem um formato textual exato.

### Próxima pendência
1. Reconstruir integralmente a pilha de argumentos nos dois callsites de `Proc_8_4_48F4B0` (`0048A7DB` e `0048A7FE`).
2. Resolver a coerção Variant e o contrato do runtime para os parâmetros de `String$` e `Format$` nessa versão do MSVBVM60.
3. Só então fechar o valor textual de `004DC188` e prosseguir para a fórmula matemática de `GeraSenhaMetaNEW`.


## REV52 — Identificação dos exports runtime usados pela rotina auxiliar

A tabela pública de exports do `MSVBVM60.DLL` permitiu resolver os dois ordinais que aparecem no corpo nativo de `Proc_8_4_48F4B0`:

- IAT `00401234` importa ordinal 606, identificado como `rtcStringBstr`. É o runtime chamado no bloco reconstruído como `String$(word ptr [ecx], 8)`.
- IAT `00401374` importa ordinal 650, identificado como `rtcBstrFromFormatVar`. É o runtime chamado no bloco reconstruído como `Format$(arg_C, 8)`.
- A distinção é importante: o primeiro runtime constrói BSTR por repetição; o segundo produz BSTR a partir de valor Variant e parâmetro de formato. Não são chamadas a `StrZero`.
- A identificação dos ordinais confirma a natureza das duas operações, mas não autoriza inferir que o inteiro 8 equivale à máscara `00000000`. É necessário decodificar a estrutura Variant passada e a assinatura/ordem de parâmetros da versão efetiva do runtime.

Fonte de nomenclatura dos exports: STRONTIC xCyclopedia, tabela de exports do MSVBVM60, linhas que identificam `rtcBstrFromFormatVar = 650` e `rtcStringBstr = 606`.


## REV53 — Argumentos efetivos nos dois callsites de `Proc_8_4_48F4B0`

### Callsite 1 — componente mês (`0048A7DB`)
- `0048A743–0048A75E` invoca `Month(arg_10)`; o resultado é armazenado no temporário Variant associado a `var_170`.
- `0048A7B9` prepara o contexto de formatação e `0048A7DB` chama `Proc_8_4_48F4B0` com os argumentos reconstruídos no BAS como `(8, var_170, 2)`.
- Na convenção nativa da rotina auxiliar, o segundo argumento é o valor a formatar (`arg_C`) e o terceiro fornece o inteiro 2 lido por palavra em `[ecx]` para a operação `String$`.

### Callsite 2 — componente ano (`0048A7FE`)
- `0048A767–0048A785` invoca `Year(arg_10)`.
- `0048A79B` aplica `Right$(...,2)`, guardando o resultado no temporário `var_BC`.
- `0048A7FE` chama a mesma rotina com os argumentos reconstruídos como `(var_BC, var_174, var_CC)`; a preparação nativa do terceiro argumento contém o inteiro 2. Assim, o valor a formatar é o ano reduzido a dois caracteres, não o ano integral.

### Interpretação da constante de formato — evidência e ressalva
- O corpo da rotina auxiliar inicializa um Variant com endereço `0041CCE8` e tag `8` (VT_BSTR); a string armazenada nesse endereço é `Modulo11`.
- A chamada ao runtime ordinal 606 (`rtcStringBstr`) combina o comprimento 2 com esse Variant BSTR. Como a função VB6 `String$` repete o primeiro caractere de uma string fornecida, a máscara candidata é `MM` (duas ocorrências de `M`).
- O resultado é então usado pelo runtime ordinal 650 (`rtcBstrFromFormatVar`), correspondente a `Format$`, junto ao valor mês/ano.
- A interpretação `MM` é fortemente indicada pela estrutura Variant e pelo contrato de `String$`, mas a saída textual efetiva de `Format$` ainda depende das regras de formatação VB6 e do tipo efetivo do Variant (especialmente o tratamento do ano reduzido a dois dígitos). Não afirmar ainda que a saída é `01`, `12` ou qualquer valor concreto sem execução/validação do runtime.

### Estado atualizado
- Confirmado: mês vem de `Month(arg_10)`; ano vem de `Right$(Year(arg_10),2)`; ambos passam pela rotina auxiliar com comprimento 2.
- Confirmado: o padrão-base usado por `String$` deriva da primeira letra da BSTR `Modulo11`, resultando em `MM` como máscara candidata.
- Pendente: simular/validar a formatação VB6 para os valores Variant concretos e determinar a concatenação final gravada em `004DC188`.


## REV54 — Máscara de formatação fechada; sem inferência prematura do resultado

### Construção da máscara no binário
- `0048F50B` aponta para a BSTR em `0041CCE8`, cujo conteúdo é `Modulo11`.
- `0048F515` inicializa o comprimento com 8; o runtime ordinal 606 (`rtcStringBstr`) produz a BSTR `MMMMMMMM` pela operação VB6 equivalente a `String$(8, "Modulo11")` (String usa o primeiro caractere do argumento de texto).
- O segundo passo lê o inteiro de 16 bits apontado por `arg_10`; nos dois callsites esse comprimento é 2. A segunda operação `String$(2, "MMMMMMMM")` resulta exatamente em `MM`.
- Portanto, a máscara entregue à chamada de formatação é `MM`, e não oito zeros, `Modulo11` literal, nem chamada a `StrZero`.

### O que `MM` significa — limite de conclusão
- A referência de Visual Basic documenta `mm` como mês com dois dígitos (01–12) quando a expressão é tratada como data. Fonte: Microsoft Learn, Format Function: https://learn.microsoft.com/pt-br/office/vba/Language/reference/user-interface-help/format-function-visual-basic-applications
- A documentação também separa formatação de números, datas/seriais de data e strings. Em VB6, há comportamento histórico de coerção de strings numéricas; isso torna necessário conhecer o subtipo Variant e o valor exato de `arg_C` em cada chamada antes de afirmar a saída.
- No callsite mês, o cálculo de `Month(arg_10)` está confirmado; no callsite ano, `Year(arg_10)` é reduzido a dois caracteres por `Right$(...,2)`. O relatório não assume que `Format$(ano2,"MM")` devolva os dois dígitos do ano: a máscara `MM` tem semântica de mês, e a coerção do BSTR numérico pode mudar o resultado.
- A concatenação final em `004DC188` continua dependente de resolver o valor/subtipo de `arg_C` em ambos os callsites e o destino ByRef do primeiro argumento. Não declarar uma chave textual final ainda.

### Próxima verificação técnica
1. Mapear os três ponteiros de argumento em cada chamada a `0048F4B0` diretamente a offsets de stack e subtipo Variant.
2. Determinar se a saída `Format$` é escrita por ByRef em temporário separado ou se algum dos temporários do callsite é também reutilizado como entrada.
3. Validar a conversão VB6 de BSTR numérico com formato `MM` contra o runtime MSVBVM60 (ou ambiente VB6 compatível), antes de reproduzir o resultado em Python.


## REV55 — Mapeamento dos argumentos nativos nos callsites de formatação

### Convenção de chamada confirmada
A inspeção dos bytes em 0048A7B0–0048A830 confirma que os argumentos são preparados em ordem reversa: terceiro, segundo, primeiro; a rotina 0048F4B0 os recebe em [ebp+10h], [ebp+0Ch] e [ebp+08h], respectivamente.

### Callsite do mês — chamada em 0048A7DB
Imediatamente antes do call 0048F4B0, o chamador executa:
- push [ebp-190h]: terceiro argumento; o WORD apontado contém 2.
- push [ebp-6Ch]: segundo argumento; endereço do Variant que será passado a Format$ (entrada arg_C da auxiliar).
- push [ebp-7Ch]: primeiro argumento; endereço do temporário/destino associado à saída da auxiliar (arg_8).
Assim, dentro da auxiliar: arg_8 aponta para [ebp-7Ch] do chamador; arg_C aponta para [ebp-6Ch]; arg_10 aponta para o WORD em [ebp-190h].

### Callsite do ano — chamada em 0048A7FE
A preparação nativa é análoga:
- push [ebp-174h]: terceiro argumento; WORD com valor 2.
- push [ebp-0BCh]: segundo argumento; Variant de entrada de Format$.
- push [ebp-0CCh]: primeiro argumento; temporário/destino associado à saída.
Dentro da auxiliar: arg_8 aponta para [ebp-0CCh]; arg_C aponta para [ebp-0BCh]; arg_10 aponta para o WORD em [ebp-174h].

### Consequências e limites
- O comprimento 2 não é inferido apenas do pseudocódigo: os dois WORDs são inicializados por mov word ptr [...],2 antes das chamadas.
- O valor entregue a Format$ não é o próprio WORD de comprimento; é o Variant apontado pelo segundo argumento.
- Os destinos de saída são temporários separados dos Variants de entrada em ambos os callsites. Isso elimina a hipótese de que o ponteiro do primeiro argumento seja o mesmo endereço local passado como segundo argumento.
- A rotina auxiliar monta a máscara por String$ e invoca Format$ com o Variant de entrada. A sequência de limpeza/movimentação de temporários no restante da auxiliar é compatível com gestão de BSTR/Variant do VB6; não é suficiente, isoladamente, para provar o subtipo interno do Variant do chamador.
- Ainda não fechado: os subtipos VT_* efetivos em [ebp-6Ch] e [ebp-0BCh], o texto BSTR final copiado para cada destino, e a concatenação resultante em 004DC188. Para isso, é necessário rastrear as gravações/VariantCopy que inicializam esses dois Variants e confirmar o contrato ByRef no bloco final da auxiliar/runtime.

### Próxima etapa
Rastrear para trás as inicializações dos Variants do chamador em [ebp-6Ch] e [ebp-0BCh], incluindo tags VT_I2, VT_I4, VT_BSTR ou VT_DATE, e rastrear para frente a cópia final para os destinos [ebp-7Ch] e [ebp-0CCh]. Só então simular a coerção/saída do Format$(valor, "MM") no runtime VB6.


## REV56 — Rastreio das origens dos Variants de mês e ano

### Data de origem comum
Nos dois caminhos, o chamador lê o ponteiro de data de `[ebp+10h]`, copia o valor de 8 bytes para um temporário e prepara o descritor Variant com `0x4007` (VT_DATE):
- Mês: `0048A740–0048A759`, origem Variant em `[ebp-11Ch]`.
- Ano: `0048A764–0048A77D`, origem Variant em `[ebp-12Ch]`.
O tipo de origem é, portanto, VT_DATE nos dois cálculos; não é uma data textual nem um número de ano passado diretamente.

### Caminho do mês
- `0048A75B–0048A75E` passa o Variant VT_DATE para o runtime ordinal 545 (`MSVBVM60`, IAT `00401380`) com destino temporário em `[ebp-6Ch]`.
- O valor produzido por Month é o Variant de entrada usado na chamada de formatação em `0048A7DB` (`arg_C` aponta para `[ebp-6Ch]`).
- A estrutura é consistente com o resultado numérico de Month; o binário não grava manualmente uma tag VT_* para o destino nessa sequência, pois a rotina do runtime é responsável pelo resultado.

### Caminho do ano
- `0048A77F–0048A785` passa o Variant VT_DATE para o runtime ordinal 553 (`MSVBVM60`, IAT `0040108C`) com destino em `[ebp-0ACh]`.
- `0048A78B–0048A7A0` chama o runtime ordinal 619 (`MSVBVM60`, IAT `00401364`), equivalente à operação Right$ com comprimento 2, usando o resultado de Year e produzindo a string intermediária no temporário `[ebp-0BCh]`.
- É esse resultado de Right$ — e não o Variant numérico original de Year — que é passado como `arg_C` na segunda chamada de `Format$` (`0048A7FE`).
- O retorno de Right$ é textual (BSTR); o subtipo interno exato do recipiente temporário e a coerção aplicada pelo Format$ continuam dependendo do contrato do runtime, mas a origem textual é comprovada pela chamada de Right$.

### Conclusão sobre os dois valores formatados
- Mês: `Format$(Month(data), "MM")`, com entrada Variant produzida pelo runtime Month.
- Ano: `Format$(Right$(CStr(Year(data)), 2), "MM")` em termos de fluxo de dados; a conversão textual explícita CStr não está isolada como chamada própria neste trecho, então a forma segura é `Format$(Right$(Year(data), 2), "MM")`, com entrada BSTR produzida por Right$.
- Assim, os inputs não têm a mesma natureza: Month fornece valor numérico/Variant; Right$ fornece texto de dois caracteres. Não se pode extrapolar a saída do primeiro para o segundo.
- A máscara `MM` permanece confirmada. O resultado textual final de cada Format$ e a concatenação gravada em `004DC188` ainda exigem validação do comportamento de coerção do runtime VB6.

### Evidência de endereços IAT
- `00401380` = ordinal 545; `0040108C` = ordinal 553; `00401364` = ordinal 619; `00401374` = ordinal 650 (`Format$`). Os endereços foram obtidos pela tabela de importação do próprio executável.


## REV57 — Contrato de saída ByRef e concatenação para 004DC188

### Saída real da rotina auxiliar
O epílogo nativo de `Proc_8_4_48F4B0` em `0048F813–0048F840` lê o ponteiro recebido em `[ebp+08h]` e copia quatro DWORDs consecutivos do Variant local `[ebp-D0h..ebp-DCh]` para os offsets 0, 4, 8 e 12 do destino. Isso confirma que `arg_8` é um destino ByRef de Variant (estrutura de 16 bytes), e não um simples buffer BSTR nem um parâmetro de entrada.

No caminho normal, `0048F57C` chama o runtime ordinal 650 (`Format$`) e guarda o BSTR retornado; `0048F589–0048F592` passa o Variant temporário com tag VT_BSTR pelo helper `__vbaVarMove` (`IAT 00401028`) para o Variant de saída local. O epílogo copia esse Variant completo para o destino do chamador. Portanto, os dois callsites recebem resultados Variant contendo a string formatada.

### Encadeamento de concatenação no chamador
Após as duas chamadas:
- O primeiro `__vbaVarCat` (`IAT 0040126C`) prepara destino em `[ebp-9Ch]`, com operandos apontados por `[ebp-7Ch]` (resultado da formatação do mês) e `[ebp-8Ch]` (outro Variant temporário já existente no procedimento).
- O segundo `__vbaVarCat` prepara destino em `[ebp-DCh]`, combinando `[ebp-CCh]` (resultado da formatação do ano) com o resultado do primeiro `VarCat`.
- `0048A830–0048A843` move o resultado Variant para a BSTR global `004DC188` usando `__vbaStrVarMove` (`IAT 00401040`) e `__vbaStrMove` (`IAT 00401358`).

### O que está fechado e o que não está
- Fechado: ambos os resultados `Format$` são retornados como Variant/BSTR por argumento ByRef; são concatenados por duas operações `__vbaVarCat`; o resultado final é movido para `004DC188`, que alimenta `GeraSenhaMetaNEW`.
- A composição tem um terceiro operando Variant `[ebp-8Ch]` além dos componentes mês e ano. Não é correto reduzir a cadeia a uma concatenação simples `MM & AA` sem rastrear esse temporário.
- `[ebp-8Ch]` é um Variant local do mesmo procedimento e participa também da preparação anterior do valor `Ultimo`; o seu conteúdo final exato no instante da concatenação precisa ser confirmado seguindo as atribuições/cópias entre `0048A4A6` e `0048A815`.
- O conteúdo textual produzido por `Format$(Month(data),"MM")` e `Format$(Right$(Year(data),2),"MM")` continua não validado contra MSVBVM60. A tag VT_BSTR do resultado de Format$ é confirmada, mas isso não determina o texto do BSTR.

### Próxima verificação
Rastrear a cadeia de atribuições de `[ebp-8Ch]` e identificar se o segmento adicional é literal, derivado de `Ultimo` ou valor transformado; em paralelo, fechar a semântica do runtime `Format$` para os dois subtipos de entrada. Só então registrar a expressão exata que produz `004DC188`.


## REV58 — Correção do papel de [ebp-8Ch] e revisão da concatenação

### Correção explícita de REV57
A inspeção do assembly bruto em `0048A7A1–0048A843` demonstra que a interpretação anterior de `[ebp-8Ch]` como terceiro segmento independente relacionado a `Ultimo` estava incorreta.

- `0048A7A1–0048A7B2`: o chamador carrega os ponteiros dos argumentos do helper e chama o runtime em `00401084`.
- `0048A7B3–0048A7B8`: o retorno/Variant movido é gravado em `[ebp-84h]`.
- `0048A7B9–0048A7C2`: grava `8` em `[ebp-8Ch]`, o descritor `VT_BSTR` do Variant que começa em `[ebp-8Ch]`; o payload está em `[ebp-84h]`.
- Portanto, `[ebp-8Ch]` é o cabeçalho de tipo do Variant associado ao BSTR da primeira formatação, e não uma string autônoma nem um terceiro componente de `Ultimo`.

### Segundo resultado e operações de concatenação
- A segunda chamada `0048A7FE` recebe o endereço `[ebp-0CCh]` como destino ByRef e `[ebp-0BCh]` como Variant de entrada; o resultado é mantido em um Variant separado.
- `0048A803–0048A81A` prepara e executa uma chamada ao runtime `0040126C` (VarCat), com destino em `[ebp-64h]` e dois operandos temporários apontados por `[ebp-84h]` e `[ebp-74h]`.
- `0048A81B–0048A843` prepara outra chamada a `VarCat` e move o resultado final para a BSTR global `004DC188`.
- Os offsets usados pelo código nativo mostram que `[ebp-74h]` é um segundo Variant/operando efetivo da primeira concatenação; não há evidência suficiente para identificá-lo como `Ultimo` ou como separador literal. Atribuição exata do seu payload continua pendente.

### Estado corrigido
- Confirmado: o Variant em `[ebp-8Ch]` é `VT_BSTR` e contém o resultado textual da primeira formatação, com payload em `[ebp-84h]`.
- Confirmado: há duas operações `VarCat` em sequência antes da gravação de `004DC188`.
- Corrigido: não usar `[ebp-8Ch]` como evidência de um terceiro segmento derivado de `Ultimo`.
- Pendente: decodificar a preparação/identidade do Variant em `[ebp-74h]`, mapear o segundo resultado formatado no segundo `VarCat` e determinar a ordem exata dos operandos sem depender dos nomes de variáveis do pseudocódigo.

### Próxima etapa
Rastrear o ciclo de vida de `[ebp-74h]` desde o prólogo e as atribuições anteriores, e decodificar os argumentos reais das duas chamadas `VarCat` no chamador. Depois, validar a coerção de `Format$` para o valor Month e para o BSTR `Right$(Year(...),2)`.


## REV59 — Correção dos deslocamentos x86 das chamadas VarCat

### Correção de notação de REV58
A leitura byte a byte dos operandos ModRM/disp32 esclarece que os bytes `74 FF FF FF` representam deslocamento assinado `-0x8C`, não `-0x74`. Assim, a referência textual a `[ebp-74h]` em REV58 era um erro de leitura do displacement e fica substituída pelo mapeamento abaixo.

### Primeira concatenação — `0048A815`
Instruções efetivas:
- `0048A803`: `lea edx,[ebp-8Ch]`; push do endereço do Variant que contém o primeiro resultado formatado (descritor VT_BSTR em `[ebp-8Ch]`, payload em `[ebp-84h]`).
- `0048A80A`: `lea eax,[ebp-7Ch]`; push do endereço do segundo Variant/temporário de formatação.
- `0048A80E`: `lea ecx,[ebp-9Ch]`; push do endereço de destino.
- `0048A815`: chamada `0040126C` (`__vbaVarCat`).
Logo, a primeira concatenação tem destino `[ebp-9Ch]` e operandos Variant em `[ebp-7Ch]` e `[ebp-8Ch]`.

### Segunda concatenação — `0048A82A`
- `0048A81B`: push do EAX retornado pela primeira `VarCat`.
- `0048A81C`: `lea edx,[ebp-34h]`; push do endereço de outro Variant temporário.
- `0048A822`: `lea eax,[ebp-24h]`; push do endereço do Variant destino.
- `0048A82A`: chamada `__vbaVarCat`.
- `0048A830–0048A843`: o resultado é movido para a BSTR global `004DC188` por `__vbaStrVarMove` e `__vbaStrMove`.

### Resultado consolidado
- A primeira `VarCat` combina os Variants em `[ebp-7Ch]` e `[ebp-8Ch]`, gravando em `[ebp-9Ch]`.
- A segunda `VarCat` combina o retorno da primeira com o Variant em `[ebp-34h]`, gravando em `[ebp-24h]`; esse é o resultado transferido para `004DC188`.
- A evidência nativa confirma que existe um terceiro segmento na concatenação final, mas ele é o Variant em `[ebp-34h]`, não `[ebp-8Ch]`.
- O conteúdo de `[ebp-34h]` e a correspondência exata dos dois Variants de formatação aos campos mês/ano ainda precisam ser rastreados pelas inicializações e cópias de Variant. Não inferir que o terceiro segmento seja separador ou parte de Ultimo sem essa prova.


## REV60 — Identificação do segmento adicional da concatenação

### Origem do Variant em `[ebp-34h]`
O rastreamento do pseudocódigo de `Proc_8_0_489B40` mostra:
- `0048A48B`: prepara como fonte o Variant `[var_1BC]`, obtido no caminho de leitura do campo `ULTIMO` do registro `_TabCod`.
- `0048A4A6`: executa `Mid$(var_1BC, 9, 2)` e grava o resultado em `var_8C`.
- `0048A612`: copia `var_8C` para `var_BC`.
- `0048A61D`: copia `var_BC` para `var_34`.
- Não há outra atribuição a `var_34` entre `0048A61D` e a concatenação final em `0048A82A`; as atribuições posteriores a `var_34` ocorrem somente em ramificações posteriores.

### Significado funcional
O terceiro operando usado na segunda `VarCat`, `[ebp-34h]`, corresponde ao temporário `var_34` do pseudocódigo e contém os dois caracteres de `ULTIMO` nas posições 9 e 10 (índices VB6 iniciados em 1). Logo, o segmento adicional da concatenação final é derivado de `Ultimo`, não um separador literal inventado nem um componente temporal.

### Expressão parcial comprovada
A montagem final tem a forma estrutural:
`resultado_final = VarCat(VarCat(operando_A, operando_B), Mid$(Ultimo, 9, 2))`

A origem de `Mid$(Ultimo,9,2)` está fechada. Ainda não se deve substituir `operando_A` e `operando_B` por nomes de componentes mês/ano até terminar o mapeamento de cada Variant e confirmar o payload textual produzido por `Format$`. A correspondência dos dois resultados formatados aos operandos reais e a semântica de coerção de `Format$` permanecem pendentes.


## REV61 — revisão dos operandos da concatenação e separação do caminho do ano (2026-12-21)

### Evidência nativa reexaminada

Foi refeito o mapeamento dos deslocamentos com sinal no trecho `0048A700–0048A850` do PE32. Os bytes relevantes confirmam duas chamadas distintas a `Proc_0048F4B0` (Format$ com máscara `MM`):

- Primeira chamada em `0048A7DB`: recebe como entrada o Variant local em `[ebp-6Ch]`, cujo valor deriva de `Month(arg_10)` (conversão do mês da data recebida); o destino ByRef é o Variant em `[ebp-7Ch]`; o argumento de comprimento aponta para a WORD `[ebp-170h]` inicializada com 2.
- Segunda chamada em `0048A7FE`: recebe como entrada `[ebp-0BCh]`, alimentada pelo fluxo `Year(arg_10)` seguido de `Right$(...,2)`; destino ByRef `[ebp-0CCh]`; comprimento WORD `[ebp-174h]` inicializado com 2.

### O que a concatenação efetivamente consome

Na chamada `__vbaVarCat` em `0048A815`, a preparação nativa é:

- destino: `[ebp-9Ch]`;
- primeiro operando: `[ebp-7Ch]`;
- segundo operando: `[ebp-8Ch]`.

A segunda concatenação em `0048A82A` combina o resultado da primeira com `[ebp-34h]`. O fluxo de `[ebp-34h]` continua comprovado como `Mid$(ULTIMO,9,2)` (posições 9–10, considerando a indexação VB6 iniciada em 1).

**Correção importante:** o resultado da segunda chamada de formatação, cujo destino é `[ebp-0CCh]`, não é o segundo operando da primeira concatenação. Portanto, não se deve descrever a chave global `004DC188` como concatenação direta de mês + ano + trecho de `Ultimo`. O caminho do ano existe no procedimento, mas sua participação nessa concatenação específica não está demonstrada por essas instruções.

O segundo operando da primeira concatenação é apontado por `[ebp-8Ch]`. A sequência imediatamente anterior contém a construção de um Variant temporário com armazenamento do retorno em `[ebp-84h]` e campo de tipo em `[ebp-8Ch]`. Isso exige tratar o operando como endereço de Variant/temporário, e não interpretar isoladamente o imediato `08` como texto literal `08`. A semântica exata do conteúdo concatenado depende da confirmação do layout e da coerção Variant nessa construção; permanece pendente.

### Expressão estrutural confirmada e limites

A forma estrutural sustentada pelo fluxo é:

`004DC188 = VarCat(VarCat(Variant_Format_Mes, Variant_Temporario), Mid$(ULTIMO,9,2))`

`Variant_Format_Mes` é produzido pela primeira chamada a `Proc_0048F4B0` com entrada derivada de `Month(arg_10)` e máscara `MM`. `Variant_Temporario` é o Variant apontado por `[ebp-8Ch]`; seu valor textual final ainda não foi certificado. O resultado de ano em `[ebp-0CCh]` deve ser rastreado separadamente antes de atribuir-lhe qualquer papel na chave.

### Próxima pendência técnica

1. Reconstruir o layout completo do Variant temporário iniciado em `[ebp-8Ch]` (tipo, payload, ownership e coerção executada por `__vbaVarCat`).
2. Localizar todos os usos de `[ebp-0CCh]` após a segunda chamada de `Proc_0048F4B0` e determinar a finalidade do ano formatado.
3. Validar o texto efetivo produzido em `004DC188` com um exemplo de data e valor de `ULTIMO`, sem inferir uma senha a partir de intermediários não confirmados.


## REV62 — conteúdo do Variant temporário e origem dos argumentos (2026-12-21)

### Identificação do construtor do Variant em [ebp-8Ch]

A sequência nativa em `0048A7A1–0048A7C5` resolve a dúvida da revisão anterior:

- `0048A7A1`–`0048A7B0` carrega os BSTR apontados pelos dois parâmetros iniciais (`[ebp+08h]` e `[ebp+0Ch]`), empilha-os e chama o IAT `00401084`.
- A tabela de importações do executável identifica `00401084` como `MSVBVM60.DLL!__vbaStrCat`.
- `0048A7B5` guarda o BSTR retornado em `[ebp-84h]`.
- `0048A7B9` grava `08h` em `[ebp-8Ch]`, isto é, `VT_BSTR` no campo de tipo do Variant.

Logo, o Variant temporário consumido pela primeira concatenação não é o número literal 8: é um Variant BSTR cujo payload é a concatenação dos dois BSTR recebidos pelo procedimento:

`Variant_Temporario = BSTR(arg_8) & BSTR(arg_C)`

### Valores efetivamente passados pelo chamador

A chamada nativa em `004AD7A5–004AD7B5` empilha, na ordem de chamada, o endereço global `004DC284` (data/hora), o local `[ebp-2Ch]` e o local `[ebp-28h]`. Portanto, dentro de `Proc_8_0_489B40`:

- `arg_8` aponta para o BSTR local `[ebp-28h]`;
- `arg_C` aponta para o BSTR local `[ebp-2Ch]`;
- `arg_10` é a data/hora global `004DC284`.

O chamador constrói `[ebp-2Ch]` a partir do literal `"0107"`. O outro BSTR, `[ebp-28h]`, é preparado a partir do valor `var_44` obtido no fluxo de leitura de `Cd_Franquia` e convertido/transportado pelo código VB6 antes da chamada. A cadeia exata de coerção e o conteúdo runtime desse BSTR dependem do valor real retornado pela consulta; não há justificativa para fixá-lo como um número específico sem executar o programa com a base correspondente.

### Expressão de montagem revisada

Com a evidência combinada, a expressão estrutural de `004DC188` fica:

`004DC188 = Format$(Month(004DC284), "MM") & (BSTR(Cd_Franquia) & "0107") & Mid$(ULTIMO,9,2)`

A expressão acima descreve os três operandos da concatenação, não afirma que os dados sejam constantes. O valor de `Cd_Franquia` deve ser obtido da linha/registro efetivamente carregado; o mês vem do relógio/servidor `004DC284`; e o sufixo vem de `_TabCod.ULTIMO`. O fluxo de `Year(arg_10)` e `Right$(...,2)` continua separado: o destino `[ebp-0CCh]` não participa dessa concatenação de `004DC188` nas instruções analisadas.

### Estado e validação

- **Confirmado estaticamente:** `__vbaStrCat` é o construtor do Variant BSTR temporário; `VT_BSTR=8` está no campo de tipo; os parâmetros recebidos são os locais do chamador descritos acima.
- **Confirmado estaticamente:** o literal `"0107"` é o segundo fragmento do temporário; a primeira parte é o BSTR preparado a partir de `var_44` no fluxo de `Cd_Franquia`.
- **Ainda não validado em runtime:** conteúdo exato do BSTR derivado de `Cd_Franquia`, coerções regionais/Variant e resultado final em `004DC188`. Não foi recuperada nem validada senha mensal nesta revisão.

### Próxima pendência

Rastrear o getter do campo `Cd_Franquia` e a conversão que preenche `var_44` no chamador, incluindo tipo do Variant e função VB runtime usada para gerar o BSTR. Em paralelo, confirmar por referência de dados os usos do resultado anual em `[ebp-0CCh]`.

## REV63 — origem do fragmento de franquia e separação definitiva do ano (2026-12-21)

### Rastreamento do chamador `004AD7B5`

A sequência nativa do chamador confirma a preparação dos argumentos para `Proc_8_0_489B40`:

- O segundo fragmento é o BSTR literal `"0107"`, guardado no local `[ebp-2Ch]`.
- O primeiro fragmento é preparado no local `[ebp-28h]` a partir do valor temporário `var_44`.
- A chamada recebe ainda a data/hora global `004DC284` como terceiro argumento.

Antes disso, o chamador consulta a propriedade/campo identificado como `"Cd_Franquia"` no objeto de dados obtido no fluxo de inicialização. O valor é transportado em `var_44`, convertido por `CLng(var_44)` e armazenado na global `004DC280`. Em seguida, `Proc_004ADD10(8,var_B8,var_44)` prepara o valor que será usado no primeiro fragmento BSTR. O binário contém uma rotina real em `004ADD10`; sua sequência manipula Variants e objetos/valores recebidos por referência, mas a semântica de alto nível ainda não foi fechada com segurança apenas pelo pseudocódigo disponível.

### Expressão estrutural atualizada

`Cd_Franquia (campo consultado) → var_44 → CLng → 004DC280`

`var_44 → Proc_004ADD10(8,var_B8,var_44) → BSTR local [ebp-28h]`

`BSTR local [ebp-28h] & "0107" → Variant BSTR temporário`

`004DC188 = Format$(Month(004DC284),"MM") & (BSTR_CdFranquiaPreparado & "0107") & Mid$(ULTIMO,9,2)`

O valor numérico real de `Cd_Franquia` não pode ser determinado pelo executável isolado: depende do registro retornado pelo banco e do estado dos objetos ADO no momento da execução. A rotina `004ADD10` precisa ser decompilada em separado para confirmar se o BSTR é representação decimal simples ou se há outra transformação.

### Resultado anual — uso não demonstrado na chave

A segunda chamada a `Proc_0048F4B0` continua comprovadamente produzindo um Variant em `[ebp-0CCh]` a partir de `Year(004DC284)` e `Right$(...,2)`. A preparação nativa das concatenações de `004DC188`, porém, consome `[ebp-7Ch]`, o Variant BSTR temporário em `[ebp-8Ch]` e `[ebp-34h]` (trecho de `ULTIMO`). O resultado em `[ebp-0CCh]` não é um dos operandos dessas concatenações. Não há, portanto, evidência suficiente para incluir o ano na expressão da chave global.

### Próxima pendência técnica

Decompilar `Proc_004ADD10` (entrada em `004ADD10`) e identificar a origem de `var_B8` no chamador; depois rastrear as referências ao resultado anual `[ebp-0CCh]` fora da rotina e validar o BSTR da franquia com um registro real autorizado. A senha mensal permanece não recuperada/não validada.

## REV64 — decomposição de Proc_004ADD10 (21/12/2026)

### Identificação funcional confirmada

A rotina nativa `004ADD10` termina em `004AE03C` e retorna com `ret 0Ch`, portanto recebe três argumentos. O BAS reconstruído identifica o núcleo executado em `004ADDBF` como:

```vb
var_30 = Format(arg_C, String(word ptr [ecx], 8))
```

O argumento em `[ebp+10h]` é tratado como Variant: o código nativo lê seu primeiro WORD (campo `vt`, tipo Variant) em `004ADD92–004ADD97`. A rotina prepara também um Variant BSTR cujo endereço de dados aponta para a literal `0041CCE8`; a leitura direta da área de strings do PE confirma que essa literal é **`Modulo11`**, não `0`. O Variant local é marcado com tipo `8` (`VT_BSTR`).

Assim, a reconstrução funcional do núcleo é uma chamada de formatação cujo padrão é construído pela função VB6 `String`, usando a informação de tipo do terceiro argumento e a literal `Modulo11` como argumento-caractere. Como a função VB6 `String(number, character)` usa o primeiro caractere do argumento textual, o caractere-base é `M`. Para um terceiro argumento do tipo `VT_BSTR` (valor de tipo 8), o padrão produzido é, em princípio, `MMMMMMMM`; a saída de `Format` depende ainda do conteúdo e da coerção do segundo argumento. **Não é um preenchimento com zeros**, e não há evidência aqui de XOR/CRIPTO.

### Consequência para a chamada de Cd_Franquia

No caller `004AD634–004AD780`, o BAS registra a recuperação do campo `Cd_Franquia`, operações de acesso a objeto/Variant e, em seguida, `Proc_004ADD10(8, var_B8, var_44)`. Portanto, na chamada específica:

- argumento 1 = literal numérica `8`;
- argumento 2 = `var_B8`, valor submetido a `Format`;
- argumento 3 = `var_44`, cujo tipo Variant determina a contagem usada na máscara.

A rotina também contém tratamento de erro e uma rota alternativa que consulta `StrZero` na seção `Rotinas`; essa alternativa não deve ser confundida com o caminho principal de `Format`.

### Limites ainda abertos

O decompilado permite estabelecer a operação de formatação, mas ainda não prova o valor final produzido para `Cd_Franquia`: falta fechar, em nível nativo, qual propriedade/valor dos objetos ADO é colocado em `var_B8` e qual é o tipo efetivo de `var_44` na execução real. Não se deve assumir que `MMMMMMMM` é a máscara efetiva sem validar o tipo do Variant no caller e o resultado em runtime. A próxima análise deve mapear os stores para `var_B8` e `var_44` e os dois acessos COM em `004AD684` e `004AD6E1`.


## REV65 — correção do mapeamento de argumentos no caller (21/12/2026)

A leitura byte a byte do caller `004AD74D–004AD780` refinou a interpretação de REV64. Antes de chamar `004ADD10`, o código:

- armazena o endereço global `004DC280` em um Variant local no endereço `[ebp-84h]`;
- grava `4003h` no campo de tipo desse Variant, identificando `VT_BYREF | VT_I4` (referência a inteiro de 32 bits);
- grava o valor `4` em `[ebp-B8h]`;
- passa três endereços de estruturas locais para `004ADD10`, em ordem de pilha reversa: `[ebp-B8h]`, `[ebp-84h]` e `[ebp-BCh]`.

Na entrada da rotina, o terceiro argumento lógico é lido em `[ebp+10h]` e seu primeiro WORD é usado como parâmetro numérico da função VB6 `String`. No caller, o endereço correspondente aponta para o WORD `4`. A rotina usa a literal BSTR `Modulo11` (primeiro caractere `M`) para construir a máscara repetida; portanto, a quantidade observada no caller é quatro caracteres `M`. O segundo argumento aponta para o Variant `VT_BYREF | VT_I4` preparado com o endereço da global `004DC280`.

**Correção de precisão:** REV64 descreveu a operação principal, mas não distinguiu adequadamente a preparação dos argumentos ByRef nem o tipo real do terceiro argumento. O código nativo prova o comprimento `4` da máscara neste caller e prova que o segundo argumento é uma referência a Long em `004DC280`. A identidade exata do primeiro argumento/saída deve ser mantida conforme o layout completo do Variant, sem inferir equivalência entre nomes simbólicos do BAS e slots de pilha adjacentes.

Este achado não revela a senha mensal: `004DC280` recebe `CLng(var_44)`, e a etapa seguinte ainda concatena o resultado formatado com `0107` e o trecho de `ULTIMO`. O valor de entrada precisa ser validado com a linha real da franquia no banco.


## REV66 — semântica real da máscara `MMMM` em `004ADD10` (21/12/2026)

A comparação direta entre o BAS reconstruído e os bytes de `004ADD10–004ADDDA` fecha a expressão principal da rotina: o temporário local `var_30` recebe `Format(arg_C, String(word ptr [ecx], 8))`. O código carrega o terceiro argumento (`[ebp+10h]`), lê seu primeiro WORD e usa esse número como comprimento de `String`. O segundo argumento (`arg_C`) é o valor formatado.

No caller de `004AD780`, o terceiro argumento aponta para um WORD igual a `4`; o segundo aponta para um Variant `VT_BYREF | VT_I4` que referencia a global `004DC280`. Portanto, a máscara gerada é `MMMM` (quatro repetições do primeiro caractere da literal `Modulo11`), e não a string literal `Modulo11` usada integralmente como máscara.

**Correção semântica importante:** em `Format` do VB6, `MMMM` é um especificador de mês por extenso quando o valor é interpretado como data. Não é uma máscara numérica de quatro posições nem prova geração de quatro dígitos. Assim, para um valor numérico em `004DC280`, o resultado depende da coerção/semântica de data aplicada pelo runtime VB6. Sem executar a versão correspondente do runtime com o valor real, não se deve afirmar qual texto é produzido.

O primeiro argumento do caller é o endereço local `[ebp-44h]`; o BAS da rotina não mostra esse argumento participando da expressão `Format` da via principal. O resultado aparece em um temporário local `var_30`. A ligação entre esse temporário e o valor que mais tarde chega a `004DC188` ainda não está demonstrada. Portanto, REV65 deve ser lido apenas como prova do valor/ponteiro do segundo argumento e do comprimento quatro, não como prova de que o resultado de `Format` já foi gravado em `var_44` ou concatenado à chave mensal.

**Pendência remanescente:** identificar a vida útil/consumo do temporário `var_30` e a origem efetiva do valor usado em `004DC188`; depois validar a coerção de `Format(..., "MMMM")` com o valor de franquia real. Nenhuma senha foi recuperada ou validada nesta etapa.


## REV67 — fluxo nativo após 004ADD10 e chamada de 00489B40 (21/12/2026)

A inspeção do caller em bytes, de 004AD780 a 004AD7B9, impede concluir que o temporário var_30 produzido por Format(..., "MMMM") seja automaticamente a entrada de 00489B40:

- 004AD793 passa o endereço local [ebp-BCh] a uma rotina importada (00401040); esse slot é distinto de [ebp-44h], que foi passado como primeiro argumento a 004ADD10.
- Em seguida, 004AD7A0 prepara o local [ebp-D8h] por outra rotina importada (00401358).
- A chamada nativa a 00489B40 em 004AD7B5 empilha, na ordem de chamada, endereços locais [ebp-D4h] e [ebp-D8h], além do endereço global 004DC284 como terceiro argumento. Assim, a data global é o terceiro argumento efetivo desta chamada.

O BAS de Proc_8_0_489B40 confirma que essa rotina consulta _TabCod por Chave = 'Cd_Meta', lê o campo ULTIMO e usa repetidamente arg_10 em operações Month e Year. Isso é consistente com a data global como argumento 3. A rotina também manipula fragmentos de ULTIMO e invoca Proc_0048D1E0; não há base para substituir esse fluxo por uma concatenação direta de var_44.

**Conclusão corrigida:** a trilha comprovada neste trecho é: 004DC284 → terceiro argumento de 00489B40 → extração de mês/ano e processamento de ULTIMO. O vínculo de 004ADD10 com a construção final de 004DC188 permanece aberto; os slots de pilha [ebp-44h] e [ebp-BCh] não podem ser tratados como o mesmo valor. A etapa seguinte é resolver as duas rotinas importadas chamadas em 004AD793 e 004AD7A0, e então acompanhar os locais [ebp-D4h] / [ebp-D8h] até a montagem de 004DC188.


## REV68 — fechamento do retorno de 004ADD10 até 00489B40 (21/12/2026)

A releitura byte a byte do caller corrigiu a interpretação de REV67 e fecha a transferência do resultado de formatação. Os offsets corretos são deslocamentos negativos hexadecimais de EBP (não [ebp-D4h]/[ebp-D8h]):

```asm
004AD780  E8 8B 05 00 00       call 004ADD10
004AD785  BA C0 EF 41 00       mov edx,0041EFC0
004AD78A  8D 4D D4             lea ecx,[ebp-2Ch]
004AD78D  FF 15 B8 12 40 00    call [004012B8] ; __vbaStrCopy
004AD793  8D 55 BC             lea edx,[ebp-44h]
004AD796  52                   push edx
004AD797  FF 15 40 10 40 00    call [00401040] ; __vbaStrVarMove
004AD9D  8B D0                mov edx,eax
004AD9F  8D 4D D8             lea ecx,[ebp-28h]
004ADA2  FF 15 58 13 40 00    call [00401358] ; __vbaStrMove
004ADA8  68 84 C2 4D 00       push 004DC284
004ADAD  8D 45 D4             lea eax,[ebp-2Ch]
004ADB0  50                   push eax
004ADB1  8D 4D D8             lea ecx,[ebp-28h]
004ADB4  51                   push ecx
004ADB5  E8 86 C3 FD FF       call 00489B40
```

(Os endereços 004AD9D/004AD9F/004ADA2 acima são rótulos de leitura; o fluxo contínuo começa em 004AD9D. Os bytes originais confirmam as instruções e os destinos IAT.)

A tabela de importação do próprio PE identifica 004012B8 como MSVBVM60!__vbaStrCopy, 00401040 como __vbaStrVarMove e 00401358 como __vbaStrMove. A literal Unicode em 0041EFC0 é exatamente `0107` (UTF-16LE, terminada em NUL).

**Conclusão funcional:**
1. 004ADD10 recebe o Variant de franquia (segundo argumento: Variant BYREF|I4 apontando a 004DC280) e o comprimento 4 (terceiro argumento), constrói o padrão `MMMM` e aplica Format.
2. O resultado produzido pela rotina é colocado no slot Variant local [ebp-44h].
3. __vbaStrVarMove extrai/move o valor string desse Variant e __vbaStrMove o transfere para o BSTR local [ebp-28h].
4. O caller copia a literal `0107` para [ebp-2Ch].
5. Proc_8_0_489B40 recebe [ebp-28h] como primeiro argumento, [ebp-2Ch] como segundo e 004DC284 como terceiro. Logo, o texto produzido por Format(...,"MMMM") de fato entra no processamento que constrói 004DC188, junto de `0107`, data e ULTIMO.

Isso fecha o elo que estava pendente em REV66/REV67: o resultado de Format não é descartado; ele é convertido/movido para BSTR e passado à rotina que monta a chave. A semântica de `MMMM` sobre um valor Long deve ser entendida como formatação de data serial do VB6, sujeita às regras de coerção e às configurações regionais do runtime. O nome do mês resultante não pode ser fixado sem o valor real de Cd_Franquia e o locale efetivo.

**Correção de REV67:** os locais corretos são [ebp-2Ch] e [ebp-28h], e não [ebp-D4h]/[ebp-D8h]. REV67 também subestimou o papel de 004ADD10: o caminho de saída agora está provado pela sequência __vbaStrVarMove → __vbaStrMove → chamada 00489B40.

**Próxima pendência:** resolver a semântica de Format do VB6 para o valor Long efetivo de Cd_Franquia, obter o conteúdo real autorizado desse campo e rastrear a concatenação final dentro de 00489B40 até o BSTR global 004DC188. Ainda não há senha recuperada/validada.


## REV69 — errata de offsets e inventário de dados externos (21/12/2026)

**Errata formal de REV68:** a sequência do caller deve ser lida com endereços completos abaixo; houve perda do dígito 7 em alguns rótulos de instrução no bloco de assembly publicado em REV68. Os bytes do PE e os alvos IAT, contudo, estavam corretamente identificados.

```asm
004AD780  E8 8B 05 00 00       call 004ADD10
004AD785  BA C0 EF 41 00       mov edx,0041EFC0
004AD78A  8D 4D D4             lea ecx,[ebp-2Ch]
004AD78D  FF 15 B8 12 40 00    call [004012B8] ; __vbaStrCopy
004AD793  8D 55 BC             lea edx,[ebp-44h]
004AD796  52                   push edx
004AD797  FF 15 40 10 40 00    call [00401040] ; __vbaStrVarMove
004AD79D  8B D0                mov edx,eax
004AD79F  8D 4D D8             lea ecx,[ebp-28h]
004AD7A2  FF 15 58 13 40 00    call [00401358] ; __vbaStrMove
004AD7A8  68 84 C2 4D 00       push 004DC284
004AD7AD  8D 45 D4             lea eax,[ebp-2Ch]
004AD7B0  50                   push eax
004AD7B1  8D 4D D8             lea ecx,[ebp-28h]
004AD7B4  51                   push ecx
004AD7B5  E8 86 C3 FD FF       call 00489B40
```

A sequência demonstra que o retorno string/Variant de 004ADD10 é movido de [ebp-44h] para o BSTR [ebp-28h]; a literal UTF-16LE em 0041EFC0 é `0107` e é copiada para [ebp-2Ch]. Esses dois BSTRs e a data 004DC284 são então passados a 00489B40. Isso confirma o fluxo de saída, sem depender dos nomes de variáveis corrompidos no pseudocódigo.

### Verificação de disponibilidade dos dados necessários

Foi consultada a árvore completa do repositório público alexoaraujo/sorteio. Ela contém o executável, DLLs/OCXs, fontes BAS e relatórios, mas não contém arquivos de banco de dados ou dumps reconhecíveis (.sql, .mdf, .bak, .mdb, .accdb, .db, .sqlite ou .csv). Portanto, o repositório não fornece o valor efetivo de Cd_Franquia nem o locale/regional settings do Windows/instalação VB6 que executou o programa.

### Estado e próximo alvo

- **Fechado estaticamente:** o resultado de Format(..., "MMMM") chega a 00489B40 como primeiro BSTR; `0107` é o segundo BSTR; 004DC284 é o argumento de data.
- **Pendente por dado externo:** valor real de Cd_Franquia, tipo/escala da coluna e locale do runtime. Sem esses elementos, não é possível determinar com rigor o mês textual emitido por Format sobre o Long nem reconstruir o conteúdo exato de 004DC188.
- **Pendente no binário:** mapear a sequência de concatenação/transformação dentro de 00489B40 até cada escrita da global 004DC188 e separar o caminho normal dos ramos de erro/Null.

Não há evidência de senha recuperada ou validada. Próxima análise: rastrear no assembly de 00489B40 os stores de BSTR e os destinos globais, e solicitar/usar uma cópia autorizada do registro _TabCod (Cd_Meta) e do valor de Cd_Franquia para validação de ponta a ponta.


## REV70 — revalidação nativa da origem dos operandos de 004DC188 (21/12/2026)

### Escrita final da global confirmada no PE

A varredura do intervalo nativo de `Proc_8_0_489B40` (VA `00489B40–0048CEC7`) encontrou uma única referência imediata ao endereço `004DC188` para escrita:

```asm
0048A830  50                   push eax
0048A831  FF 15 40 10 40 00    call [00401040] ; __vbaStrVarMove
0048A837  8B D0                mov edx,eax
0048A839  B9 88 C1 4D 00       mov ecx,004DC188
0048A83E  FF 15 58 13 40 00    call [00401358] ; __vbaStrMove
```

O retorno da operação Variant→String é movido para a BSTR global. A referência não é uma leitura: o endereço é carregado em ECX, posição de destino de `__vbaStrMove`.

### Origem imediata do Variant transferido

O bloco anterior prepara a segunda concatenação e a transferência final:

```asm
0048A81B  50                   push eax
0048A81C  8D 95 34 FF FF FF    lea edx,[ebp-0CCh]
0048A822  52                   push edx
0048A823  8D 85 24 FF FF FF    lea eax,[ebp-0DCh]
0048A829  50                   push eax
0048A82A  FF 15 6C 12 40 00    call [0040126C] ; __vbaVarCat
0048A830  50                   push eax
0048A831  FF 15 40 10 40 00    call [00401040] ; __vbaStrVarMove
```

A sequência confirma uma segunda chamada a `__vbaVarCat` imediatamente antes da conversão Variant→BSTR e da gravação em `004DC188`. Os três valores preparados na pilha são um resultado/ponteiro em EAX, o endereço `[ebp-0CCh]` e o endereço `[ebp-0DCh]`. Sem fechar a convenção de chamada e o layout dos Variants para esse helper, não atribuo aqui qual deles é destino e quais são operandos. O retorno usado por `__vbaStrVarMove` é o valor efetivamente encaminhado à global.

### Evidência de fragmento vindo de ULTIMO

O pseudocódigo reconstruído contém, na mesma trilha de controle:

- `0048A4A6: var_8C = Mid$(ULTIMO, 9, 2)`;
- `0048A612: var_BC = var_8C`;
- `0048A61D: var_34 = var_BC`.

Isso sustenta que o fragmento `Mid$(ULTIMO,9,2)` é propagado para um temporário utilizado na região que prepara a concatenação. Contudo, a nomenclatura de temporários do BAS não basta, isoladamente, para atribuir cada campo Variant aos operandos de `__vbaVarCat`: o frame contém Variants sobrepostos em slots e campos de tipo/payload, e as revisões anteriores divergiram sobre o mapeamento de `[ebp-8Ch]`, `[ebp-34h]` e `[ebp-0CCh]`.

### Correção de rigor

- Confirmado: `004DC188` recebe o resultado da segunda chamada `__vbaVarCat`, convertido por `__vbaStrVarMove` e gravado por `__vbaStrMove`.
- Confirmado: a trilha calcula `Month(arg_10)`, `Year(arg_10)`, `Right$(...,2)` e extrai `Mid$(ULTIMO,9,2)`.
- Confirmado: o código prepara duas concatenações Variant antes da gravação.
- Ainda não demonstrado nesta revisão: a expressão textual completa, a associação inequívoca de cada Variant aos três operandos e se o fragmento de ano participa ou não do valor final. A divergência entre as descrições anteriores de REV57–REV69 fica explicitamente aberta até o mapeamento campo-a-campo dos Variants.
- Não há valor real de `Cd_Franquia`, locale de execução nem base/dump no repositório para validar o texto final.
- Nenhuma senha foi recuperada ou validada.

### Próxima ação técnica

Decodificar o frame Variant nativo entre `0048A4A6` e `0048A843`, registrando para cada instrução os offsets de tipo e payload, os ponteiros BSTR e os parâmetros (destino/operandos) de cada `__vbaVarCat`. Depois confrontar o resultado com o corpo de `Proc_0048F4B0` e com dados reais autorizados, sem assumir valores ausentes.


## REV71 — mapeamento nativo dos argumentos de Format/VarCat (21/12/2026)

### Helper de formatação identificado

A rotina chamada em `0048A7DB` e `0048A7FE` é `Proc_8_4_48F4B0` (VA `0048F4B0`). O seu corpo nativo e o BAS convergem nos seguintes passos:

- Recebe o endereço de um Variant de saída, o Variant de entrada e um ponteiro para WORD com o comprimento da máscara.
- Lê o WORD do terceiro argumento e constrói `String$(WORD,"Modulo11")`.
- A literal `Modulo11` está em `0041CCE8`; o primeiro caractere é `M`.
- Para WORD igual a 2, a máscara resultante é `MM`.
- Chama o runtime de formatação com o Variant de entrada e a máscara; o resultado é gravado no Variant de saída por referência.
- No fluxo normal, não se deve confundir essa rotina com o ramo de erro `StrZero`.

### Callsite 1 — saída e entrada efetivas

```asm
0048A7C3  66 C7 85 90 FE FF FF 02 00  mov word [ebp-170h],2
0048A7CC  8D 95 90 FE FF FF             lea edx,[ebp-170h]
0048A7D2  52                            push edx
0048A7D3  8D 45 94                      lea eax,[ebp-6Ch]
0048A7D6  50                            push eax
0048A7D7  8D 4D 84                      lea ecx,[ebp-7Ch]
0048A7DA  51                            push ecx
0048A7DB  E8 D0 4C 00 00                call 0048F4B0
```

Pela preparação de argumentos, o helper recebe os endereços `[ebp-7Ch]` (Variant de saída), `[ebp-6Ch]` (Variant de entrada) e `[ebp-170h]` (WORD 2). Portanto a primeira formatação usa máscara `MM`; o texto numérico/dataserial de entrada é o conteúdo real do Variant `[ebp-6Ch]`, não uma literal que possa ser inferida só pelo comprimento.

### Callsite 2 — saída e entrada efetivas

```asm
0048A7E0  66 C7 85 8C FE FF FF 02 00  mov word [ebp-174h],2
0048A7E9  8D 95 8C FE FF FF             lea edx,[ebp-174h]
0048A7EF  52                            push edx
0048A7F0  8D 85 44 FF FF FF             lea eax,[ebp-0BCh]
0048A7F6  50                            push eax
0048A7F7  8D 8D 34 FF FF FF             lea ecx,[ebp-0CCh]
0048A7FD  51                            push ecx
0048A7FE  E8 AD 4C 00 00                call 0048F4B0
```

A segunda formatação recebe Variant de saída em `[ebp-0CCh]`, Variant de entrada em `[ebp-0BCh]` e WORD 2 em `[ebp-174h]`. Também usa máscara `MM`. A saída desta chamada é um Variant separado; a presença da chamada, por si só, não demonstra que seu resultado integra a chave mensal.

### Duas chamadas a VarCat: endereços passados

```asm
0048A803  8D 95 74 FF FF FF             lea edx,[ebp-8Ch]
0048A809  52                            push edx
0048A80A  8D 45 84                      lea eax,[ebp-7Ch]
0048A80D  50                            push eax
0048A80E  8D 8D 64 FF FF FF             lea ecx,[ebp-9Ch]
0048A814  51                            push ecx
0048A815  FF 15 6C 12 40 00             call [0040126C] ; __vbaVarCat

0048A81B  50                            push eax
0048A81C  8D 95 34 FF FF FF             lea edx,[ebp-0CCh]
0048A822  52                            push edx
0048A823  8D 85 24 FF FF FF             lea eax,[ebp-0DCh]
0048A829  50                            push eax
0048A82A  FF 15 6C 12 40 00             call [0040126C] ; __vbaVarCat
```

A leitura literal dos bytes fecha os endereços preparados imediatamente antes das chamadas:
- primeira VarCat: `[ebp-9Ch]`, `[ebp-7Ch]`, `[ebp-8Ch]`;
- segunda VarCat: o retorno em EAX da primeira chamada, mais endereços `[ebp-0DCh]` e `[ebp-0CCh]` preparados na pilha.

O retorno da segunda chamada é encaminhado a `__vbaStrVarMove`; em seguida o BSTR é gravado em `004DC188` por `__vbaStrMove` em `0048A830–0048A843`.

**Nota de precisão:** a convenção/ordem semântica dos três parâmetros de `__vbaVarCat` ainda precisa ser validada contra a assinatura documentada do runtime VB6 e o contrato de retorno. Os endereços acima são os argumentos efetivamente preparados pelo código, não uma afirmação de qual slot representa o primeiro ou segundo texto concatenado. O primeiro callsite de formatação tem saída em `[ebp-7Ch]`; o segundo tem saída em `[ebp-0CCh]`. O segundo Variant é claramente passado à região final, mas ainda não está provado que o seu conteúdo numérico represente o ano ou que seja concatenado como texto.

### Estado da reconstrução

- Fechado: ambas as chamadas a `Proc_8_4_48F4B0` usam máscara `MM` (WORD 2).
- Fechado: primeiro Variant de saída `[ebp-7Ch]`; entrada `[ebp-6Ch]`.
- Fechado: segundo Variant de saída `[ebp-0CCh]`; entrada `[ebp-0BCh]`.
- Fechado: a primeira VarCat prepara `[ebp-9Ch]`, `[ebp-7Ch]`, `[ebp-8Ch]`; a segunda prepara retorno EAX e endereços `[ebp-0DCh]`, `[ebp-0CCh]`.
- Fechado: resultado da segunda VarCat é convertido para BSTR e armazenado em `004DC188`.
- Ainda aberto: conteúdo e subtipo dos Variants `[ebp-6Ch]`, `[ebp-8Ch]`, `[ebp-0BCh]`, `[ebp-0DCh]`; a ordem lógica dos parâmetros do helper VarCat; a fórmula textual final.
- Nenhuma senha foi recuperada ou validada.

### Próxima pendência

Mapear as gravações de tipo/payload dos quatro Variants acima desde sua inicialização até os dois calls a VarCat; validar a assinatura de `__vbaVarCat` no runtime VB6 importado; só então declarar a expressão final de `004DC188`. Obter dados reais autorizados de `Cd_Franquia`, `ULTIMO` e locale para validar o valor em execução.


## REV72 — rastreamento da origem dos campos mensais (21/12/2026)

### Evidência nativa antes das chamadas de formatação

O intervalo `0048A467–0048A623` foi reexaminado diretamente no executável. A sequência do BAS e as instruções nativas confirmam estas operações:

1. Em `0048A4A6`, ocorre uma chamada ao runtime `[00401164]` (`rtcMidCharVar`), cujo resultado é atribuído pelo BAS a `var_8C = Mid$(ULTIMO, 9, 2)`.
2. Em `0048A5F1`, outra extração é atribuída a `var_BC = Mid$(ULTIMO, 11, 2)`.
3. Em `0048A612`, o código substitui `var_BC` por `var_8C`; em `0048A61D`, copia esse valor para `var_34`.
4. Mais adiante, no bloco de preparação da data mensal (`0048A739–0048A7B9`), o BAS registra `Month(arg_10)`, `Year(arg_10)`, `Right$(...,2)` e a atribuição `var_8C = Month(arg_10)`.
5. As chamadas a `Proc_8_4_48F4B0` em `0048A7DB` e `0048A7FE` ocorrem depois dessa preparação. Portanto, seus operandos devem ser interpretados considerando as atribuições posteriores e sobrescritas, e não apenas a primeira atribuição de cada variável.

### Consequência para a reconstrução

- `Mid$(ULTIMO,9,2)` efetivamente extrai o par de caracteres nas posições 9–10 (índices VB6 iniciados em 1).
- `Mid$(ULTIMO,11,2)` também é executado, mas o resultado é posteriormente sobrescrito em `var_BC` por `var_8C`. Não se pode afirmar que esse segundo fragmento permaneça como operando da montagem final.
- `var_8C` e `var_BC` são reutilizados para outros valores no mesmo bloco. A reconstrução deve respeitar a última atribuição alcançável antes de cada uso.
- O BAS associa a etapa posterior a componentes de mês e ano; a máscara `MM` confirma formatação de dois caracteres, mas não basta, isoladamente, para provar o conteúdo final dos Variants nem a ordem textual da concatenação.

### Limites que permanecem

A análise desta revisão fecha a linhagem de alto nível das duas extrações de `ULTIMO` e identifica a sobrescrita de `var_BC`. Ainda não fecha, por si só, o subtipo e o payload completos dos Variants nativos `[ebp-6Ch]`, `[ebp-8Ch]`, `[ebp-0BCh]`, `[ebp-0DCh]` em cada ponto de uso, nem a ordem semântica dos parâmetros de `__vbaVarCat`. Para isso é necessário decodificar as rotinas de cópia/conversão e validar o contrato do runtime VB6, não inferir a semântica apenas dos endereços passados.

**Conclusão REV72:** está comprovado que o trecho extrai os pares de `ULTIMO` nas posições 9–10 e 11–12, mas o segundo par é sobrescrito antes da montagem final. A trilha também incorpora mês/ano derivados de `arg_10`. A fórmula textual exata de `004DC188` continua pendente; não há senha recuperada ou validada.


## REV73 — assinatura de `__vbaVarCat` e ordem da concatenação (21/12/2026)

### Contrato do helper confirmado

A assinatura nativa foi confrontada com a tabela de helpers do runtime VB6: `__vbaVarCat(result_variant, variant1, variant2)` grava o resultado no primeiro parâmetro, concatena `variant1 & variant2` e também devolve em EAX o endereço do Variant de resultado. A tabela de parâmetros documenta explicitamente a ordem `(result_variant, variant1, variant2)`. Referência: Broadcom/Symantec, documentação de helpers VB6, entrada `__vbaVarCat`.

### Primeira concatenação — ordem efetiva

No callsite `0048A803–0048A815`, os argumentos são empilhados nesta ordem (da primeira instrução para a última):

```asm
0048A803  lea edx,[ebp-8Ch]   ; push do terceiro argumento
0048A809  push edx
0048A80A  lea eax,[ebp-7Ch]   ; push do segundo argumento
0048A80D  push eax
0048A80E  lea ecx,[ebp-9Ch]   ; push do primeiro argumento: destino
0048A814  push ecx
0048A815  call [0040126C]     ; __vbaVarCat
```

Como a pilha é consumida na ordem inversa, o contrato confirmado resulta em:

`Variant[ebp-9Ch] = Variant[ebp-7Ch] & Variant[ebp-8Ch]`

### Segunda concatenação — ordem efetiva

```asm
0048A81B  push eax            ; terceiro argumento: retorno da primeira VarCat
0048A81C  lea edx,[ebp-0CCh]  ; segundo argumento
0048A822  push edx
0048A823  lea eax,[ebp-0DCh]  ; primeiro argumento: destino
0048A829  push eax
0048A82A  call [0040126C]     ; __vbaVarCat
```

Portanto:

`Variant[ebp-0DCh] = Variant[ebp-0CCh] & Variant[ebp-9Ch]`

O EAX retornado pela primeira chamada é o Variant de resultado `[ebp-9Ch]`; ele é passado como terceiro argumento da segunda chamada. A conversão posterior por `__vbaStrVarMove` e a gravação por `__vbaStrMove` em `004DC188` permanecem confirmadas.

### O que fica fechado e o que não fica

- Fechado: a ordem estrutural da concatenação final é `segundo_operando_formatado & (primeiro_operando_formatado & terceiro_componente)`, com os destinos/slots acima.
- Fechado: a primeira chamada grava em `[ebp-9Ch]`; a segunda grava em `[ebp-0DCh]`.
- Fechado: o código grava o resultado da segunda chamada em `004DC188`.
- Ainda não fechado: os valores concretos e a interpretação de calendário dos Variants de entrada `[ebp-6Ch]` e `[ebp-0BCh]`, e o texto exato que chega ao Variant `[ebp-8Ch]`. Os nomes do BAS (`Month`, `Year`, `Right`) ajudam a orientar a leitura, mas não substituem a confirmação do tipo e do conteúdo dos temporários no instante do uso.
- Não foi executado o programa com uma base real nem com um conjunto autorizado de `Cd_Franquia`, `ULTIMO` e data/locale; portanto, não há saída concreta de `004DC188` validada.

**Conclusão REV73:** a ambiguidade anterior sobre a ordem de `__vbaVarCat` foi resolvida por contrato do runtime e pela ordem dos argumentos na pilha. A expressão de concatenação por slots está determinada; a decodificação dos conteúdos dos operandos e a validação de uma chave real continuam pendentes. Nenhuma senha foi recuperada ou validada.


## REV74 — mapeamento dos operandos antes das concatenações (21/12/2026)

### Reconstrução nativa de Month, Year e Right

Foi relido o bloco 0048A739–0048A82A no executável e confrontado com o BAS.

1. **Month(arg_10):** em 0048A743–0048A75E o código copia arg_10 para um Variant temporário com tipo VT_BYREF|VT_DATE (0x4007) e chama o helper que o BAS identifica como Month(arg_10). O resultado é mantido no Variant local usado como entrada da primeira chamada de Proc_8_4_48F4B0: [ebp-6Ch]. A chamada 0048A7DB formata esse Variant com máscara MM e grava a saída em [ebp-7Ch].
2. **Year(arg_10) e Right$(...,2):** em 0048A767–0048A79B é preparado o segundo Variant de data, e o BAS identifica a operação seguinte como Right$(Year(arg_10),2). A segunda chamada de formatação, em 0048A7FE, recebe como entrada o Variant local [ebp-0BCh] e grava a saída em [ebp-0CCh], usando novamente MM. Portanto, a linhagem do segundo operando é Right$(Year(arg_10),2), conforme as atribuições do BAS; o código ainda aplica a máscara MM ao valor recebido.
3. **Terceiro componente:** antes da primeira VarCat, o código estabelece VT_BSTR (8) no Variant [ebp-8Ch] e guarda o payload BSTR no campo [ebp-84h]. A instrução de tipo está em 0048A7B9; o payload é produzido no bloco imediatamente anterior, que inclui a chamada indireta em 0048A7A0. Isso comprova o tipo e o endereço do texto usado como terceiro argumento da primeira VarCat, mas não identifica ainda, sem resolver o helper indireto, o conteúdo literal desse BSTR.
4. **Destino da segunda concatenação:** [ebp-0DCh] é o Variant de destino da segunda VarCat, não um dos textos de entrada. A chamada em 0048A82A grava nele [ebp-0CCh] & [ebp-9Ch]; em seguida o resultado é movido para BSTR e gravado em 004DC188.

### Fórmula parcial consolidada

Com a assinatura de __vbaVarCat(result, left, right) validada na REV73 e os slots de formatação identificados nesta revisão, a estrutura comprovada é:

Format(Right$(Year(arg_10),2),"MM") & (Format(Month(arg_10),"MM") & BSTR_[ebp-8Ch])

A expressão acima é **parcial**: o conteúdo exato de BSTR_[ebp-8Ch] ainda depende de resolver a chamada indireta que o produz. Também não foi validado um valor concreto de arg_10 em execução, nem a saída resultante em 004DC188 para uma base real. A formatação MM sobre Right$(Year(...),2) é registrada como comportamento observado do binário, sem normalizá-la para uma interpretação de calendário presumida.

### Próxima investigação técnica

- Resolver o contrato da chamada indireta [00401084] no bloco 0048A7A0 para determinar a origem textual do BSTR em [ebp-84h].
- Rastrear a inicialização e o conteúdo de [ebp-0BCh] até a chamada 0048A7FE, confrontando os temporários de Year/Right em nível de tipo e payload.
- Implementar um teste Python reproduzível somente depois de fechar o terceiro componente e a coerção VB6; não substituir o comportamento por uma fórmula suposta.
- Validar a saída com dados autorizados de Cd_Franquia, ULTIMO, data do servidor e locale.

**Conclusão REV74:** as duas entradas das rotinas Format(...,"MM") estão associadas no fluxo ao mês e a Right$(Year(arg_10),2), respectivamente. A primeira concatenação recebe ainda um terceiro Variant comprovadamente VT_BSTR, cujo conteúdo continua pendente. Assim, a forma parcial da expressão está reconstruída, mas o texto final de 004DC188 não está fechado e nenhuma senha foi recuperada ou validada.


## REV75 — resolução dos helpers importados e fechamento do terceiro componente (21/12/2026)

### Tabela de imports PE corrigida

A tabela de imports foi lida a partir do diretório de importação PE e do FirstThunk (RVA 0x1000), resolvendo os endereços IAT diretamente para os nomes/ordinais reais de MSVBVM60.DLL. Isso corrige a tentativa anterior de mapear a IAT por RVA/offset incorreto.

| IAT | Importação resolvida | Papel no trecho |
|---|---|---|
| 00401084 | __vbaStrCat | concatenação BSTR dos argumentos arg_8 e arg_C |
| 00401364 | ordinal #619 = rtcRightCharVar | Right$ aplicado ao Variant de Year, comprimento 2 |
| 00401380 | ordinal #545 = rtcGetMonthOfYear | Month(arg_10) |
| 0040108C | ordinal #553 = rtcGetYear | Year(arg_10) |
| 0040126C | __vbaVarCat | concatenação Variant, já analisada na REV73 |

As identificações de #545, #553 e #619 são corroboradas pela tabela de exports do runtime MSVBVM60 e por referências técnicas de reversing. A análise do PE confirma que esses ordinais são exatamente os valores importados pelo executável, e não apenas nomes inferidos do BAS.

### Terceiro componente agora identificado

Em 0048A7A0–0048A7B9 o código carrega os BSTRs apontados por arg_8 e arg_C, empilha primeiro arg_8 e depois arg_C, e chama [00401084] (__vbaStrCat). O retorno EAX é armazenado no payload [ebp-84h], e o tipo 8 (VT_BSTR) é gravado em [ebp-8Ch]. Logo, o terceiro componente da primeira VarCat é a concatenação dos dois BSTRs recebidos como argumentos da rotina.

O caller em 004AD7A8–004AD7B5 prepara esses argumentos nesta ordem:
- arg_8 recebe o BSTR [ebp-28h], produzido por Proc_004ADD10 a partir de Format(Cd_Franquia,"MMMM");
- arg_C recebe o BSTR [ebp-2Ch], copiado do literal UTF-16LE "0107";
- arg_10 recebe a data de servidor armazenada em 004DC284.

A chamada __vbaStrCat recebe os ponteiros na ordem de pilha que corresponde a arg_C seguido de arg_8 como operandos da expressão VB6. Assim, o terceiro componente é **"0107" & Format(Cd_Franquia,"MMMM")**. A conclusão deriva tanto da ordem de push no callsite como da ordem dos argumentos do caller; a grafia do mês continua dependente da coerção de Cd_Franquia para data e do locale do runtime.

### Fórmula integral do texto gravado em 004DC188

Com o terceiro componente identificado, e mantendo a ordem de VarCat fechada na REV73, a expressão estrutural do binário é:

**Format(Right$(Year(arg_10),2),"MM") & (Format(Month(arg_10),"MM") & ("0107" & Format(Cd_Franquia,"MMMM")))**

Onde arg_10 é a data do servidor em 004DC284. A rotina grava o resultado textual em 004DC188. A formatação MM aplicada ao resultado de Right$(Year(arg_10),2) é mantida literalmente, pois é o comportamento do executável; não se substitui por uma interpretação presumida de ano.

### Limites e validação

- Fechado estaticamente: helpers Month, Year, Right$ e __vbaStrCat identificados por seus imports reais.
- Fechado estaticamente: origem dos dois argumentos BSTR no caller e literal "0107".
- Fechado estruturalmente: fórmula completa por operações VB6 e ordem da concatenação que alimenta 004DC188.
- Ainda não validado dinamicamente: valor concreto de Format(Cd_Franquia,"MMMM") em cada locale, valor real de 004DC284 no momento da chamada e BSTR final observado em execução.
- Não foi obtido nem usado qualquer segredo de autenticação; a fórmula reconstruída é uma chave mensal/fragmento de entrada da rotina posterior, não uma senha validada.

**Conclusão REV75:** a pendência do terceiro componente foi resolvida. A expressão de montagem do BSTR em 004DC188 está fechada estaticamente, sujeita à semântica VB6 de coerção de data e locale. Próxima etapa: implementar um emulador Python fiel às conversões e ao Format do VB6 e preparar testes com entradas autorizadas, sem afirmar uma saída concreta antes da validação.


## REV76 — harness Python reproduzível da ordem de montagem (21/12/2026)

Foi criado `Sorteio/decompile/reconstruir_chave_mensal_rev75.py`. O módulo separa explicitamente duas camadas:

1. **Camada comprovada pelo binário:** ordem de avaliação/concatenação dos três componentes e concatenação literal `"0107"` com o resultado `Format(Cd_Franquia,"MMMM")`.
2. **Camada dependente do runtime:** `Right`/`Format` e coerção Variant/Date são injetados por callbacks. O script não finge que `datetime`/`locale` do Python reproduzem exatamente MSVBVM60.DLL em todos os LCIDs.

O teste embutido usa funções stub para comprovar a sequência das chamadas e a concatenação final, sem confundir esse teste estrutural com validação do comportamento real do VB6. A execução esperada do teste é `OK: proven concatenation order; VB6 Format remains runtime-dependent`.

**Limitação importante:** este harness ainda não produz uma chave real confiável. Para isso falta executar as mesmas entradas no runtime VB6 ou implementar e validar as regras de coerção e formatação para o LCID usado pelo aplicativo. Nenhuma saída de chave foi alegada como validada.

**Próxima pendência:** identificar o LCID/locale efetivo do executável e confirmar empiricamente `Format(Variant, "MM")`, `Right$(Year(Date),2)` e `Format(Cd_Franquia,"MMMM")` em MSVBVM60. Em seguida, plugar um adaptador validado ao harness e comparar a saída com o BSTR em `004DC188` durante uma execução autorizada.


## REV77 — LCID, recursos PE e limite de emulação de Format (21/12/2026)

### Evidência obtida no executável

A árvore de recursos PE de Sorteio.exe foi decodificada diretamente. O recurso VERSIONINFO (tipo 16, ID 1) tem entrada de idioma 1033 (0x0409). O executável é PE32/i386, timestamp do cabeçalho PE 2004-06-02 15:49:08 UTC. Os demais recursos identificados são ícones e grupo de ícones.

**Interpretação restrita:** o LANGID 1033 identifica o idioma do recurso de versão; não prova que as chamadas VB6 Format usem LCID 0x0409. Não foi encontrado no cabeçalho PE um LCID explícito que possa ser tratado como locale regional de execução. Também não foi encontrado import direto de rtcGetHostLCID (#624) no executável. Portanto, não se pode fixar pt-BR nem en-US a partir desses dados.

### Confirmação dos ordinais e da dependência do locale

A tabela pública de exports do MSVBVM60 identifica:
- #545 = rtcGetMonthOfYear;
- #553 = rtcGetYear;
- #619 = rtcRightCharVar;
- #624 = rtcGetHostLCID.

A lista de imports do próprio PE confirma que Sorteio.exe referencia #545, #553 e #619 nos IATs 00401380, 0040108C e 00401364, respectivamente. Fontes de referência: https://strontic.github.io/xcyclopedia/library/msvbvm60.dll-9618E4752B19CE24EFD729C662C8DB1E.html e https://www.dllview.com/detail/25759/msvbvm60dll/.

A documentação de Format explica que a saída de formatos de data depende das configurações regionais do sistema em execução; logo, o idioma do VERSIONINFO não é suficiente para simular a chamada. Referência: https://learn.microsoft.com/en-us/office/vba/Language/Reference/User-Interface-Help/format-function-visual-basic-for-applications.

### Consequência para o emulador

O módulo Python criado na REV76 permanece intencionalmente parametrizado por callbacks. Isso é correto: sem LCID/runtime observado e sem confirmação de coerção Variant->Date para os valores concretos, uma implementação baseada em `datetime.strftime` ou `locale` do Python poderia produzir uma chave divergente.

O teste estrutural da REV76 prova apenas a ordem de concatenação e o encadeamento dos callbacks; não prova os resultados de Format. Para uma validação real será necessário executar o binário sob Windows/VB6 runtime com locale registrado, capturar os valores dos Variants nos callsites 0048A7DB e 0048A7FE e o BSTR final em 004DC188, e comparar com o adaptador Python.

### Estado após REV77

- Confirmado: recurso VERSIONINFO com LANGID 1033.
- Confirmado: LANGID do recurso não equivale a LCID de execução.
- Confirmado: imports de Month, Year e Right por ordinal.
- Não determinado: locale regional efetivo no processo no momento da execução.
- Não validado: coerções de Format(...,"MM") e Format(Cd_Franquia,"MMMM") no runtime usado pela instalação original.
- Não validado: saída concreta de 004DC188.

**Conclusão REV77:** a investigação localizou a informação de idioma embutida no PE, mas evitou atribuir a ela significado que não possui. A fórmula estrutural segue reconstruída; a reprodução fiel do resultado continua dependente de execução controlada em MSVBVM60 com LCID conhecido. Nenhuma senha foi recuperada ou validada.


## REV78 — inspeção da MSVBVM60.DLL distribuída com o aplicativo (21/12/2026)

### Runtime original encontrado no repositório

A árvore do repositório contém `Sorteio/MSVBVM60.DLL` (1.386.496 bytes). O PE da DLL foi analisado independentemente do executável. Sua tabela de exports confirma os ordinais:
- 545: `rtcGetMonthOfYear`;
- 553: `rtcGetYear`;
- 619: `rtcRightCharVar`;
- 624: `rtcGetHostLCID`.

Isso confirma que os ordinais usados por Sorteio.exe correspondem ao runtime VB6 distribuído junto com o próprio pacote, reduzindo a dependência de tabelas externas de DLLs de outras versões.

### Evidência de locale dentro do runtime

A tabela de imports da DLL distribuída inclui `GetUserDefaultLCID`, `GetSystemDefaultLCID` e `GetLocaleInfoA` de KERNEL32. A exportação `rtcGetHostLCID` retorna um valor global de locale mantido pelo runtime. Portanto, o runtime contém caminhos para consultar as configurações regionais do Windows; não existe base para derivar o LCID efetivo apenas do LANGID 1033 do VERSIONINFO do EXE.

A inspeção estática confirma presença dessas APIs e do accessor `rtcGetHostLCID`, mas não estabelece qual caminho de inicialização foi executado na máquina original nem qual LCID estava ativo durante a rotina. Para isso ainda é necessário observar a execução ou recuperar a configuração regional da instalação original.

### Teste estrutural do harness

O teste de callbacks da REV76 foi executado em Python e passou (`OK: structural callback test`). Ele verifica que o encadeamento dos componentes ocorre na ordem documentada. Como os callbacks são stubs deliberados, o resultado não valida as conversões reais de `Format` do runtime VB6.

### Próxima etapa

- Investigar no código da MSVBVM60.DLL distribuída o caminho que inicializa o valor retornado por `rtcGetHostLCID` e identificar se usa GetUserDefaultLCID ou GetSystemDefaultLCID no caminho relevante.
- Se a inicialização depender do Windows host, preparar uma pequena sonda VB6/runtime para registrar `GetUserDefaultLCID`, `GetSystemDefaultLCID`, `rtcGetHostLCID` e as três saídas Format utilizadas pelo programa.
- Só depois implementar o adaptador real no Python e comparar com a captura do BSTR em 004DC188.

**Conclusão REV78:** o runtime VB6 original está disponível no repositório e confirma os ordinais dos helpers, além de consultar APIs de locale do Windows. A identificação do locale efetivamente usado continua aberta. O teste estrutural do Python passou, mas não é um teste de compatibilidade de Format nem valida uma chave real.


## REV79 — rastreamento do LCID no runtime e limite da análise estática

### Evidência disponível no binário distribuído

A análise anterior da DLL `Sorteio/MSVBVM60.DLL` identificou o export ordinal #624 (`rtcGetHostLCID`) como getter do global em `0x6610E6A0`. O trecho observado no endereço associado ao export é:

```asm
mov eax, [0x6610E6A0]
ret
```

Foi também identificada uma referência de escrita ao global no offset de arquivo/RVA informado na REV78 (`0x4E94`). O trecho de bytes é compatível com leitura de um argumento de 16 bits, operações de máscara e gravação em `0x6610E6A0`. Isso demonstra que o LCID retornado pelo getter é estado inicializado/alterado pelo runtime; não demonstra, isoladamente, qual API do Windows forneceu o valor nem qual rotina chama esse inicializador.

### Resultado da tentativa de fechar a origem do LCID

A DLL contém imports associados a APIs de locale, incluindo `GetUserDefaultLCID`, `GetSystemDefaultLCID` e `GetLocaleInfoA`. As referências cruzadas coletadas anteriormente ainda não foram associadas com segurança a funções completas e a uma cadeia de chamadas até a escrita em `0x6610E6A0`.

Portanto, REV79 **não fecha** a escolha entre locale do usuário e locale do sistema. Também não é válido inferir que o LANGID 1033 do recurso VERSIONINFO do EXE seja o LCID efetivo do processo.

### Consequência para a reconstrução Python

O teste informado pelo usuário:

```text
OK: proven concatenation order; VB6 Format remains runtime-dependent
```

confirma a ordem estrutural da concatenação e registra que a semântica de `Format` ainda depende do runtime. Não constitui validação de equivalência com VB6, nem valida uma senha/chave concreta.

A implementação Python deve continuar recebendo adaptadores explícitos para `vb6_format` e `vb6_right`. Não substituir esses adaptadores por `datetime.strftime`, `locale.setlocale` ou formatação numérica presumida enquanto não forem conhecidos: (1) o LCID efetivo do processo; (2) os dados regionais relevantes para a coerção Variant -> Date/String; e (3) os resultados nativos de `Format(valor, "MM")` e `Format(valor, "MMMM")` para os tipos Variant realmente usados pelo executável.

### Sonda nativa necessária

A próxima validação deve ocorrer em Windows compatível com VB6/MSVBVM60, preferencialmente no mesmo ambiente regional da instalação original. A sonda deverá registrar, sem alterar a aplicação original:

- retorno de `rtcGetHostLCID` (ordinal #624) no ponto em que `004DC188` é montado;
- resultados de `GetUserDefaultLCID` e `GetSystemDefaultLCID` no mesmo processo;
- tipo Variant, valor de entrada, máscara e resultado de cada chamada VB6 `Format`;
- BSTR final em `004DC188`, incluindo comprimento e unidades UTF-16.

A captura deve ocorrer no ponto de montagem da chave, não apenas em um processo de teste independente, pois o host pode inicializar ou substituir o LCID. Só depois será possível implementar e testar um adaptador Python compatível e comparar byte a byte com o BSTR nativo.

### Estado após REV79

- **Confirmado:** export #624 lê o global de LCID do runtime.
- **Confirmado:** existe caminho de escrita para esse global a partir de argumento de 16 bits.
- **Confirmado:** o runtime contém imports/APIs de locale do Windows.
- **Não confirmado:** se o valor gravado vem de `GetUserDefaultLCID`, `GetSystemDefaultLCID` ou de configuração passada pelo host.
- **Não executado:** sonda nativa Windows/VB6.
- **Não validado:** saída real de `004DC188` e equivalência final do Python.
- **Próxima pendência (REV80):** mapear os call sites das APIs de locale e a função que escreve `0x6610E6A0`; se a cadeia estática continuar ambígua, preparar a sonda VB6/Win32 para capturar LCID e resultados de `Format` no processo original.


## REV79 — rastreamento estático do LCID no runtime MSVBVM60

### Evidência binária reproduzível
- A DLL `Sorteio/MSVBVM60.DLL` foi novamente lida diretamente do repositório (PE32/i386, ImageBase `0x66000000`, tamanho 1.386.496 bytes).
- A tabela de imports foi decodificada a partir dos diretórios PE, sem depender de listas de exports de terceiros. Os IATs identificados são:
  - `GetLocaleInfoA`: VA `0x66001064` (RVA `0x1064`).
  - `GetSystemDefaultLCID`: VA `0x660011DC` (RVA `0x11DC`).
  - `GetUserDefaultLCID`: VA `0x660011E8` (RVA `0x11E8`).
- Busca de referências absolutas na seção `.text` confirmou callsites distintos para ambas as APIs de LCID:
  - `GetSystemDefaultLCID`: file/RVA `0x4081` e `0x6135D`.
  - `GetUserDefaultLCID`: file/RVA `0x32A4`, `0x3E2D`, `0x40DA`, `0x484A`, `0x6475`, `0x6105E`, `0x92ABB`, `0x9FD4A`.
  - `GetLocaleInfoA`: há referências múltiplas, inclusive `0x4113`, `0x424A`, `0x53896`, `0x6107B`, `0xC61F0`, `0xD07C1`, `0xD0867`, `0xE856E`, `0xE85B0`, `0xE889B`.
- Em torno de `0x40D8`, a rotina chama `GetUserDefaultLCID`, guarda EAX em global `0x6610E9BC` e segue para outra inicialização regional. Esse global não é o mesmo endereço do host LCID `0x6610E6A0`.
- Em torno de `0x4080`, outra rotina chama `GetSystemDefaultLCID` e encaminha o valor a um helper junto do endereço `0x6610E79C`. O trecho não demonstra que esse valor seja o que alimenta `0x6610E6A0`.
- O export ordinal #624 (`rtcGetHostLCID`) permanece um getter trivial: `mov eax,[0x6610E6A0]; ret`.
- A escrita no global `0x6610E6A0`, em RVA `0x4E94`, ocorre numa rotina que recebe um LCID pelo argumento `[ebp+1Ch]`, reduz/mascara o valor para 16 bits e grava o resultado. A rotina valida/normaliza bits e realiza inicialização adicional; o trecho isolado não identifica a origem do argumento.
- A rotina que escreve no host LCID não tem callsite direto identificado por busca de instruções CALL relativas no binário. Isso é compatível com invocação indireta/por callback/entry point, mas não prova qual mecanismo de inicialização a invoca.

### Conclusão REV79
- Está provado que a DLL contém caminhos que consultam tanto o LCID do usuário quanto o LCID do sistema. Portanto, não é correto afirmar que o runtime usa exclusivamente um deles em todos os contextos.
- Ainda **não está provado** que o valor gravado em `0x6610E6A0` venha de `GetUserDefaultLCID` ou de `GetSystemDefaultLCID`. Os callsites encontrados também atualizam/consultam outros globais e podem atender subsistemas regionais distintos.
- A hipótese de que o host LCID seja fornecido pelo contêiner/host VB6 por uma rotina de inicialização permanece aberta. O argumento `[ebp+1Ch]` da rotina escritora é a fronteira concreta a rastrear em seguida.
- Não houve execução nativa da DLL nem captura do valor retornado por #624; não inferir LCID efetivo, idioma, nem comportamento real de `Format(...,"MM")` a partir destes resultados estáticos.

### Próxima pendência REV80
1. Identificar a rotina escritora em torno de RVA `0x4DB0` e seus possíveis chamadores indiretos/entry points.
2. Rastrear a origem do argumento `[ebp+1Ch]` até a inicialização do runtime.
3. Caso a origem não possa ser resolvida estaticamente, preparar um procedimento de sonda nativa no Windows para registrar #624 e as chamadas Format.
4. Manter o adaptador Python dependente de callbacks VB6 reais; não substituir por locale presumido nem por `strftime`.


## REV80 — fronteira de chamada da rotina que grava o Host LCID

### Refinamento da análise de fluxo
- O início correto da rotina escritora é RVA `0x4DAD` (o bloco de gravação em `0x4E94` fica dentro dela); `0x4DB0` era apenas uma referência aproximada ao interior do prólogo/corpo.
- Foi localizado um wrapper imediatamente anterior, em RVA `0x4D80`. Ele encaminha uma sequência de argumentos para a rotina em `0x4DAD`; a instrução CALL em `0x4DA4` é a chamada direta confirmada.
- Busca de CALLs relativos no binário encontrou apenas essa chamada direta para `0x4DAD`; não encontrou CALL relativo para o wrapper `0x4D80`.
- A rotina em `0x4DAD` não aparece como export nomeado/ordinal na tabela de exports examinada. Portanto, o caminho de entrada pode envolver callback, ponteiro de função, despacho interno ou inicialização do runtime, mas não é possível escolher entre essas hipóteses só com a tabela de exports e a busca de CALLs.
- O wrapper encaminha os parâmetros posicionais, incluindo o argumento que chega como `[ebp+1Ch]` na rotina escritora. A origem semântica desse parâmetro continua sem identificação.

### Estado da decisão LCID
- A análise estática já identificou chamadas a `GetUserDefaultLCID` e `GetSystemDefaultLCID`, mas nenhuma cadeia de dados demonstrada conecta seus retornos ao argumento `[ebp+1Ch]` da rotina escritora.
- Resultado REV80: **origem do Host LCID inconclusiva**. Não selecionar user-default ou system-default como implementação Python.

### Sonda nativa proposta (não executada)
Para fechar a questão, a sonda deve ser executada em Windows compatível com o runtime original, no mesmo contexto de inicialização do Sorteio:
1. Carregar/inicializar a aplicação sob depurador e colocar breakpoint no export #624 (`rtcGetHostLCID`, RVA `0xCCCEF`) e na escrita do global `0x6610E6A0` (RVA `0x4E94`).
2. Na escrita, registrar o valor de EAX/ECX e o argumento `[EBP+1Ch]`; registrar a pilha de chamadas e o endereço do chamador do wrapper `0x4D80`.
3. Após inicialização, invocar #624 e registrar o LCID retornado, junto dos resultados das chamadas reais `Format(Variant, "MM")` para os mesmos tipos Variant usados na rotina do EXE.
4. Registrar também as configurações Windows de usuário e sistema apenas para comparação; não usá-las como substitutas do valor observado.
5. Repetir em um ambiente de teste controlado com LCIDs diferentes, sem modificar a base de produção, para determinar se o host LCID acompanha a configuração de usuário, de sistema ou um valor fornecido pelo host.

### Critério de encerramento
REV80 não declara o LCID resolvido: o avanço é a identificação da cadeia wrapper → rotina escritora e a delimitação exata da lacuna. A sonda acima é um procedimento, não evidência de execução. A compatibilidade Python para `Format` permanece pendente até obter valores nativos observados e validar a montagem integral de `004DC188`.


## REV81 — artefatos da sonda nativa Windows x86

### Arquivos adicionados ao repositório
- `Sorteio/decompile/sonda_lcid_win32.cpp`: protótipo de depurador Win32 x86 que anexa a um PID, localiza `MSVBVM60.DLL`, instala breakpoints INT3 temporários em memória nos RVAs `0x4E94` e `0xCCCF4`, registra registradores, argumento `[EBP+1Ch]` e uma janela inicial da pilha, executa uma instrução original e rearma o breakpoint.
- `Sorteio/decompile/SONDA_LCID_WINDOWS.md`: instruções de compilação, execução, interpretação e limitações.

### Pontos observados pelo protótipo
- `0x4E94`: captura o EAX que será gravado no global `0x6610E6A0`, além do DWORD em `[EBP+1Ch]`.
- `0xCCCF4`: captura EAX após a instrução `MOV EAX,[0x6610E6A0]` do getter ordinal #624 e antes do RET.
- O protótipo restaura os bytes originais no encerramento normal e não altera o arquivo EXE/DLL em disco.

### Validação e limitações
- Os arquivos foram persistidos no GitHub, mas **não foram compilados nem executados**: este ambiente não é Windows x86 e não tem acesso ao processo Sorteio em execução.
- Trata-se de protótipo de instrumentação, não de ferramenta certificada. Exige revisão/compilação em VM descartável. A lógica de depuração e o tratamento de exceções devem ser testados antes de uso em qualquer ambiente com dados relevantes.
- A captura de `Format` e dos Variants que alimentam `004DC188` não está implementada nesta sonda; continua sendo uma etapa separada.
- Nenhum LCID efetivo foi observado nesta revisão. A origem user-default versus system-default continua inconclusiva.

### Próxima pendência REV82
1. Revisar e compilar o protótipo em toolchain Windows x86.
2. Testar os breakpoints em processo VB6 descartável com a mesma versão de `MSVBVM60.DLL`.
3. Capturar a saída real do Sorteio no fluxo de senha e validar se o argumento de inicialização corresponde ao LCID observado pelo getter.
4. Instrumentar os pontos do EXE que produzem os três segmentos de `004DC188`, preservando o tipo Variant e o resultado de cada `Format`.
5. Só então implementar a conversão equivalente no adaptador Python e validar com valores reais capturados.


## REV77 — coerção de Format$ e dependência do LCID do Windows (21/12/2026)

### Correção semântica necessária para o emulador

O helper `Proc_8_4_48F4B0` não faz preenchimento numérico genérico. A sequência nativa/BAS mostra `String$(WORD, "Modulo11")` para formar a máscara e depois `Format$(arg_C, máscara)`. Nos dois callsites da rotina mensal, WORD=2, logo a máscara é `MM`; na rotina que prepara `Cd_Franquia`, WORD=4, logo a máscara é `MMMM`.

Na linguagem VB6, `MM` e `MMMM` são tokens de data: `MM` representa mês numérico com dois dígitos e `MMMM` representa o nome completo do mês. A documentação de `Format` também reconhece números/seriais de data como entradas válidas para formatos de data/hora; a documentação de migração VB6 registra que `Format` do VB6 converte strings para números quando necessário antes de formatar. Portanto, não se deve modelar `Format$(12,"MM")` como `"12"` nem `Format$("26","MM")` como simples zero-padding. Fontes: Microsoft Learn (Format, tokens de data) e documentação de compatibilidade VB6. Referências: `turn743875search3`, `turn743875search34`.

### Consequência provável da conversão para OLE DATE

Se os argumentos numéricos forem convertidos em seriais OLE DATE, os valores positivos relevantes mapeiam-se assim (época OLE: 30/12/1899):

| Valor antes de Format$ | Data serial correspondente | Resultado da máscara `MM` |
|---:|---|---|
| `12` | 11/01/1900 | `01` |
| `26` | 25/01/1900 | `01` |
| `107` | 16/04/1900 | `04` (e `MMMM` dá o nome localizado de abril) |

Isso sugere, por exemplo, que para um ano terminado em `26` e um mês extraído igual a `12`, os dois componentes `MM` podem resultar em `01` e `01`, e `Cd_Franquia=107` pode produzir o nome localizado de abril. **Esses são resultados previstos pela coerção de serial de data, ainda não resultados observados no executável.** A validação nativa é obrigatória antes de fixar essa interpretação.

### LCID: conclusão da análise estática

A inspeção da tabela de imports do `Sorteio.exe` não encontrou importação explícita de `GetThreadLocale`, `GetUserDefaultLCID` ou de uma rotina de configuração de locale pelo próprio aplicativo; tampouco foi encontrado um LCID constante nas strings examinadas. O runtime MSVBVM60 oferece `rtcGetHostLCID` (ordinal 624), mas a mera existência desse export não prova qual LCID o processo usou durante esta rotina. Assim, o LCID efetivo não pode ser deduzido apenas do EXE: deve ser lido no Windows em que o aplicativo roda e comparado com a saída real de `Format$`.

### Artefatos REV77 adicionados

- `Sorteio/decompile/vb6_format_compat_rev77.py`: adaptador Windows que lê `GetThreadLocale`, converte serial numérico por `VariantTimeToSystemTime` e chama `GetDateFormatW` com as máscaras exatas `MM`/`MMMM`. O adaptador é explicitamente uma hipótese compatível com NLS, não uma implementação certificada do MSVBVM60. Exige Windows e entradas explícitas `--server-date YYYY-MM-DD --cd-franquia N`; não usa a data local do computador como substituto da data do servidor.
- `Sorteio/decompile/Probe_Format_VB6_REV77.bas`: pequeno probe nativo VB6 que imprime `GetThreadLocale`, `Format$(Right$(Year(dataServidor),2),"MM")`, `Format$(Month(dataServidor),"MM")` e `Format$(Cd_Franquia,"MMMM")` no Immediate Window. Deve ser executado no mesmo Windows/locale da instalação Sorteio.

### Estado de validação e próxima etapa

A análise estática fechou a dependência de locale, mas este ambiente de análise não executa o runtime MSVBVM60 nem tem acesso ao Windows do computador onde o Sorteio roda. Portanto, não foi possível comparar os resultados do adaptador Python com o `Format$` nativo nem observar o BSTR de `004DC188`. Não atribuir valores concretos à chave mensal nesta revisão.

**Próxima etapa (REV78):** executar `Probe_Format_VB6_REV77.bas` no ambiente original com os mesmos `dataServidor` e `Cd_Franquia` de uma execução autorizada; registrar LCID e quatro resultados; executar o adaptador Python com os mesmos valores; comparar cada componente e, por fim, conferir a string resultante com `004DC188` em depuração. Se houver divergência, priorizar o resultado nativo e ajustar a emulação às regras efetivas do MSVBVM60.


### REV77.1 — casos-limite dos seriais OLE positivos

A tabela de exemplos foi ampliada para não generalizar que todo valor 1–12 resulta em janeiro. Com a época OLE 30/12/1899:

| Entrada numérica | Data OLE | `Format$(entrada,"MM")` previsto |
|---:|---|---|
| `1` | 31/12/1899 | `12` |
| `2` | 01/01/1900 | `01` |
| `12` | 11/01/1900 | `01` |
| `26` | 25/01/1900 | `01` |
| `107` | 16/04/1900 | `04` |

Consequentemente, `Format$(Month(dataServidor),"MM")` pode resultar em `12` quando o mês real é janeiro (Month=1), e `01` para meses reais de fevereiro a dezembro (Month=2..12), sob a hipótese de coerção OLE DATE. Para `Right$(Year(dataServidor),2)`, o sufixo `01` também cai em dezembro de 1899; os outros sufixos precisam ser avaliados individualmente. Esses resultados continuam sendo previsões documentadas, não observações do runtime em execução.


## REV82 — primeira execução do adaptador com LCID pt-BR (21/12/2026)

### Entrada informada e saída reproduzida
Foi recebida a saída do comando:

```powershell
py -3 vb6_format_compat_rev77.py --server-date 2026-12-21 --cd-franquia 1
```

Resultado informado:

```python
{
    'franchise_month': 'dezembro',
    'locale_name': 'pt-BR',
    'month_component': '01',
    'right_year': '26',
    'thread_lcid': '0x0416',
    'year_component': '01'
}
```

O ambiente reportou LCID de thread `0x0416` (Português - Brasil). Para os argumentos fornecidos, o adaptador prevê:
- `Right$(Year(dataServidor), 2)` = `"26"`; aplicado `Format$(..., "MM")`, o adaptador devolveu `"01"`.
- `Month(dataServidor)` = `12`; aplicado `Format$(..., "MM")`, o adaptador devolveu `"01"`.
- `Cd_Franquia` = `1`; aplicado `Format$(..., "MMMM")`, o adaptador devolveu `"dezembro"`.

### Chave candidata derivada da concatenação estática
Com a ordem de concatenação já reconstruída nas REV73–REV75:

```text
year_component & month_component & "0107" & franchise_month
"01" & "01" & "0107" & "dezembro"
=> "01010107dezembro"
```

Esse valor é **a saída candidata do adaptador para esses argumentos**, não uma senha validada nem uma observação do BSTR nativo em `004DC188`. O resultado confirma que o script está executando e expondo o LCID/segmentos no ambiente informado; não prova equivalência integral com `MSVBVM60!Format$`.

### Ajuste do artefato
O arquivo `vb6_format_compat_rev77.py` foi atualizado para também imprimir `candidate_key`, calculada pela ordem estrutural observada. O campo está documentado no código como candidato até comparação com o BSTR nativo.

### Ausência do Visual Basic e caminho alternativo
O usuário informou que não possui Visual Basic. Isso não impede a continuidade: não é necessário instalar a IDE VB6 para a próxima etapa. O probe `.bas` fica dispensado neste ambiente. A validação nativa deverá ser feita instrumentando o processo `Sorteio.exe` já existente, sob Windows compatível, capturando os três resultados de `Format$` e o BSTR em `004DC188`; a sonda de LCID REV81 é apenas um ponto de partida e ainda não captura esses valores. Não executar a captura em base de produção nem alterar dados reais.

### Estado
- **Concluído:** execução do adaptador com data `2026-12-21`, `Cd_Franquia=1`, LCID reportado `0x0416`.
- **Concluído:** composição da chave candidata `01010107dezembro` a partir dos segmentos devolvidos e da concatenação estática.
- **Pendente:** confirmar os segmentos contra o runtime MSVBVM60 e comparar a string completa com `004DC188`.
- **Não concluído:** recuperação/validação de senha. Nenhuma senha deve ser tratada como correta até teste autorizado no aplicativo.
