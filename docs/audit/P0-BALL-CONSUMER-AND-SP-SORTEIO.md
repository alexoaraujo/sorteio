# P0 — Consumidor da sequência e comando sp_SORTEIO

## Resultado

A ligação entre a matriz gerada por Proc_15_20_4BC830 e o processamento individual da bola foi reconstruída estaticamente.

Proc_15_38_4D0750 (contexto SortearBola) incrementa QtBolaSorteada, lê a posição correspondente de matBolasSorteadas, atualiza NBolaAtual e chama o binder qryBINGO / Proc_11_0_49EF10, associado ao comando sp_SORTEIO.

**Conclusão:** há um call site interno por bola para o binder sp_SORTEIO. Isso identifica o caminho ativo de comando, mas não prova que o método COM final execute com sucesso nem que o procedimento faça INSERT/UPDATE em BolasRodada.

## 1. Proveniência

| Artefato | Identificador |
|---|---|
| Executável | Sorteio/Sorteio.exe |
| SHA-256 | 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3 |
| Consumidor | Proc_15_38_4D0750, VA 0x004D0750, raw offset 0x000D0750 |
| Binder | Proc_11_0_49EF10, VA 0x0049EF10, raw offset 0x0009EF10 |
| Call site | VA 0x004D13CF, raw offset 0x000D13CF |
| Descompilado | Sorteio/decompile/Sorteio.bas, linhas 22.165–22.498 |
| Inventário | Sorteio/decompile/Sorteio.txt, objeto qryBINGO |

Nenhum executável, runtime, componente COM ou banco foi executado. A análise foi feita estaticamente sobre bytes e código descompilado.

## 2. Consumo da matriz

A correlação do mapa de estado Proc_15_48_4D7D70 com o x86 de Proc_15_38_4D0750 indica:

| Campo | Offset | Tipo observado | Uso no consumidor |
|---|---:|---|---|
| matBolasSorteadas | Me+0x90 | VT_ARRAY|VT_BYREF|VT_BSTR | matriz BSTR gerada e embaralhada |
| QtBolaSorteada | Me+0x9C | VT_BYREF|VT_I2 | incrementado antes de ler a próxima bola |
| NBolaAtual | Me+0xA0 | VT_BYREF|VT_BSTR | recebe o BSTR lido da matriz |
| ID_Rodada | Me+0x70 | valor I4 usado pelo binder | passado por referência ao comando |

Fluxo observado:

1. Incrementa o contador QtBolaSorteada em Me+0x9C.
2. Usa o contador como índice para acessar matBolasSorteadas em Me+0x90.
3. Obtém o BSTR do slot selecionado e atualiza NBolaAtual em Me+0xA0.
4. Converte NBolaAtual de BSTR para I2 e depois para UI1.
5. Passa o valor convertido como parâmetro BolaSorteada ao binder.

Assim, a sequência é consumida em ordem crescente: A[1], A[2], A[3]... O número de posições efetivamente consumidas por tipo de rodada ainda depende de regras externas.

## 3. Call site de qryBINGO / sp_SORTEIO

Em Sorteio.bas, linha 22.384, Proc_15_38_4D0750 chama Proc_0049EF10. O endereço relativo foi confirmado no executável: raw offset 0x000D13CF chama VA 0x0049EF10, correspondente a Proc_11_0_49EF10 do objeto qryBINGO.

O contexto de erro do binder registra sp_SORTEIO e qryBINGO. A chamada é feita dentro do fluxo SortearBola, após selecionar e atualizar a bola atual.

### Argumentos e parâmetros

O chamador passa sete referências, na ordem de parâmetros do binder:

| Parâmetro do binder | Origem no chamador | Evidência / semântica |
|---|---|---|
| ID_Rodada | endereço de Me+0x70 | o binder dereferencia o primeiro argumento e o associa ao parâmetro inteiro |
| BolaSorteada | var_EC | BSTR de NBolaAtual convertido para I2 e UI1 |
| Fl_Cancelar | var_F0 | inicializado em zero no fluxo normal observado |
| Cd_Jogada | var_30 | slot mapeado; origem do valor ainda não resolvida |
| Qt_JogadoresParaBater | var_28 | slot mapeado; usado após a chamada na mensagem “para bater o prêmio” |
| Cartela | var_24 | BSTR passado a Proc_15_41 para processamento da cartela |
| FimRodada | var_2C | verificado após a chamada; controla o caminho de finalização |

Todos os seis argumentos explícitos e o campo ID_Rodada são passados por referência. A direção ADO (Input, Output ou InputOutput) de cada parâmetro não foi resolvida. O fato de FimRodada ser verificado após o binder sugere saída ou atualização por referência, mas isso não basta para determinar sua direção.

### Lacuna sobre BolaNum

O binder tem sete nomes únicos e não inclui um parâmetro chamado BolaNum. O contador QtBolaSorteada existe no formulário, mas não aparece como parâmetro separado nessa chamada. A posição BolaNum pode ser derivada dentro de sp_SORTEIO ou por outro estado SQL; sem o corpo T-SQL não é possível concluir.

## 4. Finalização da rodada

Quando FimRodada está ativo, Proc_15_38 chama Proc_15_40_4D1D50.

A rotina de finalização:
- consulta GanhadoresRodada;
- faz junções com Jogador e CadFranquia;
- filtra por ID_Rodada;
- recupera dados de ganhadores e configuração de e-mail;
- constrói atualização de Jogador.Premios = Premios + valor, filtrando por Cd_Jogador.

Isso demonstra construção estática de SQL para atualização de prêmios no encerramento. Não demonstra, por si só, a gravação de cada bola em BolasRodada, nem a transação ou o sucesso da atualização.

Proc_15_41_4D38A0, chamada depois do binder, processa a string de cartela e chama MostraBilheteMaisAvancado; é um fluxo separado de processamento/exibição do bilhete.

## 5. Classificação do que foi encontrado

### Observado estaticamente
- SortearBola incrementa QtBolaSorteada e consome a matriz em ordem crescente.
- A bola atual é armazenada em NBolaAtual e convertida para UI1.
- Existe call site direto para Proc_11_0_49EF10 / qryBINGO no fluxo por bola.
- O binder contém os sete parâmetros únicos listados.
- ID_Rodada é passado por referência a partir de Me+0x70.
- Fl_Cancelar é zero no fluxo normal analisado.
- FimRodada controla a chamada de finalização.
- A finalização consulta ganhadores e constrói atualização de Jogador.Premios.

### Ainda não comprovado
- Qual chamada de vtable executa o comando ADO; não atribuir Unknown_VTable_Call a Command.Execute sem resolução da interface.
- Direção e valores de saída dos parâmetros.
- Corpo T-SQL de sp_SORTEIO.
- Se sp_SORTEIO grava em BolasRodada e como calcula BolaNum.
- Transação, atomicidade, idempotência, cancelamento e recuperação.
- Se sp_BolaSorteada ou rsqryVerBolaSorteada são usados em outro fluxo; ambos permanecem sem call site.
- Equivalência runtime e estatística do PRNG.

## 6. Próximo gate P0

1. Resolver os alvos de vtable de Proc_11_0_49EF10 e identificar o método ADO final.
2. Determinar a direção dos sete parâmetros e os valores efetivamente retornados.
3. Recuperar o corpo T-SQL de sp_SORTEIO do banco/backup histórico.
4. Demonstrar DML em BolasRodada, incluindo derivação de BolaNum, transação e cancelamento.
5. Correlacionar cada chamada com QtBolaSorteada, NBolaAtual, ID_Rodada e a finalização de ganhadores.
6. Só depois preparar testes negativos e de equivalência em ambiente isolado.

A auditoria permanece READ-ONLY. Nenhum arquivo original, banco ou ambiente de produção foi alterado.
