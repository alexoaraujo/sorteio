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

### Argumentos e contrato ADO reconstruído

O chamador passa sete referências ao binder. A desmontagem x86 dos sete call sites CreateParameter recupera separadamente DataTypeEnum, ParameterDirectionEnum, Size e o VARTYPE do valor inicial. Esses domínios não devem ser confundidos.

| Parâmetro | Origem no chamador | Tipo ADO | Direção ADO | Size | VARTYPE do valor inicial |
|---|---|---|---|---:|---|
| ID_Rodada | endereço de Me+0x70 / arg_8 | adInteger (3) | adParamInput (1) | 0 | VT_I4 (3) |
| BolaSorteada | var_EC, obtido de NBolaAtual | adUnsignedTinyInt (17) | adParamInput (1) | 0 | VT_UI1 (17) |
| Fl_Cancelar | var_F0 | adInteger (3) | adParamInput (1) | 0 | VT_BOOL (11) |
| Cd_Jogada | var_30 | adInteger (3) | adParamOutput (2) | 0 | VT_I2 (2) |
| Qt_JogadoresParaBater | var_28 | adInteger (3) | adParamOutput (2) | 0 | VT_I2 (2) |
| Cartela | var_24 | adVarChar (200) | adParamOutput (2) | 255 | VT_BSTR (8) |
| FimRodada | var_2C | adInteger (3) | adParamOutput (2) | 0 | VT_BOOL (11) |

As sete chamadas CreateParameter estão em VAs 0x0049F207, 0x0049F387, 0x0049F509, 0x0049F697, 0x0049F819, 0x0049F99F e 0x0049FB21. Os argumentos nativos indicam três parâmetros Input e quatro Output. O arquivo SP-SORTEIO-ADO-PARAMETERS.csv contém a matriz detalhada.

Correções em relação à leitura anterior:
- Fl_Cancelar é adInteger, embora o valor inicial seja VT_BOOL.
- Cd_Jogada e Qt_JogadoresParaBater são adInteger, não adSmallInt.
- Cartela é adVarChar(255), não adBSTR.
- FimRodada é adInteger Output, embora o valor inicial seja VT_BOOL.

Os seis argumentos explícitos e o campo ID_Rodada são passados por referência. A rotina lê os quatro parâmetros Output depois de Execute. A conversão final dos valores VARIANT de volta aos tipos/endereços do chamador ainda precisa ser rastreada.

### Lacuna sobre BolaNum

O binder tem sete nomes únicos e não inclui um parâmetro chamado BolaNum. O contador QtBolaSorteada existe no formulário, mas não aparece como parâmetro separado nessa chamada. A posição BolaNum pode ser derivada dentro de sp_SORTEIO ou por outro estado SQL; sem o corpo T-SQL não é possível concluir.

## 4. Execução ADO e tratamento dos parâmetros

A sequência de chamadas corresponde à interface ADO Command15 baseada em _ADO. A identificação é estática, pela ordem dos métodos na vtable e pelos argumentos nativos; a versão exata do provider/TypeLib carregado em runtime não foi executada nem validada.

| VA / raw offset | Vtable | Método identificado | Evidência |
|---|---:|---|---|
| 0x0049F050 | +0x28 | Command.put_ActiveConnection | recebe a referência global em 0x004DC0A8 |
| 0x0049F0A0 | +0x50 | Command.put_CommandType | recebe 4 = adCmdStoredProc |
| 0x0049F0F0 | +0x30 | Command.put_CommandText | recebe a string sp_SORTEIO em VA 0x0041D89C |
| 0x0049F160 | +0x4C | Command.get_Parameters | obtém a coleção |
| 0x0049F207–0x0049FB21 | +0x48 | Command.CreateParameter | sete chamadas, uma por parâmetro |
| chamadas repetidas | +0x28 | Parameters.Append | acrescenta cada objeto Parameter à coleção |
| 0x0049FC0B | +0x40 | Command.put_Prepared | recebe -1 (True) |
| 0x0049FC95 | +0x44 | Command.Execute | ramo de inicialização do Command |
| 0x004A08EB | +0x44 | Command.Execute | ramo de reutilização do Command |

Na ramificação de reutilização, o binder acessa a coleção por nome com Parameters.Item (vtable +0x30) e define Parameter.Value (vtable +0x2C). Depois de Execute, lê Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada usando Parameters.Item e Parameter.get_Value (vtable +0x28). Isso confirma a leitura dos quatro parâmetros Output; o copyback/conversão final para a memória do chamador ainda precisa ser concluído.

### Argumentos de Execute

Os dois call sites de Command.Execute passam Options=-1 e dois Variants opcionais marcados como VT_ERROR com scode=0x80020004 (DISP_E_PARAMNOTFOUND): RecordsAffected e Parameters não são fornecidos explicitamente. O método usa os valores já armazenados na coleção Command.Parameters. O retorno Recordset é recebido pelo binder, mas o corpo T-SQL e os efeitos no banco continuam desconhecidos.

A ordem dos métodos foi confrontada com as definições ADO Command15/_ADO, _Parameter e Parameters em Wine msado15 IDL e MinGW adoint.h. Os valores de tipos, direções e assinatura CreateParameter(Name, Type, Direction, Size, Value) são compatíveis com DataTypeEnum, ParameterDirectionEnum e CreateParameter na documentação Microsoft Learn.

**Conclusão:** o binder executa estaticamente sp_SORTEIO por ADO em cada chamada por bola. A prova do método Execute não revela o corpo T-SQL nem demonstra INSERT/UPDATE em BolasRodada.

## 5. Correlação com o DDL de BolasRodada

dbBingo.sql, linhas 2412–2418, define a tabela com os seguintes campos:

| Campo | Tipo | Correlação com sp_SORTEIO |
|---|---|---|
| Chave | int NOT NULL | Não existe parâmetro explícito; geração desconhecida |
| ID_Rodada | int NOT NULL | Corresponde ao parâmetro adInteger ID_Rodada |
| BolaNum | tinyint NOT NULL | Não existe parâmetro explícito; derivação desconhecida |
| BolaSorteada | tinyint NOT NULL | Corresponde ao parâmetro adUnsignedTinyInt BolaSorteada |
| Fl_Cancelada | int NOT NULL | Possível correspondência com Fl_Cancelar/adInteger (valor inicial VT_BOOL); conversão numérica não comprovada |

O export não declara IDENTITY, DEFAULT, PK, FK ou índice para BolasRodada. Se sp_SORTEIO inserir nessa tabela, o corpo SQL ou outro mecanismo deverá fornecer Chave e BolaNum. Não se deve presumir que Chave seja MAX(Chave)+1 nem que BolaNum seja igual a QtBolaSorteada sem examinar o procedimento.

## 5.1 Cross-check com o snapshot DB-001

O relatório `AUDITORIA_DATABASE_COMPLETA.txt.rpt` confirma o esquema físico no banco lógico `dbBingo`:

- `BolasRodada`: Chave int, ID_Rodada int, BolaNum tinyint, BolaSorteada tinyint e Fl_Cancelada int; todos NOT NULL. Nenhuma dessas colunas é IDENTITY, calculada ou possui DEFAULT. A tabela não tem PK, FK ou índice no inventário.
- `GanhadoresRodada`: seis colunas; `Fl_Cancelada` é `char(10) NULL`, enquanto `BolasRodada.Fl_Cancelada` é `int NOT NULL`. Não presumir a mesma representação de cancelamento.
- `Rodadas`: 38 colunas; `Dt_FimRodada datetime NULL`, `StatusRodada tinyint NOT NULL` e `Fl_Interrompida smallint NOT NULL`.
- `JOGADOR`: 46 colunas; `PREMIOS` e `PremioLiquido` são `money NOT NULL`.

O binder ADO recuperado não envia `Chave` nem `BolaNum). Se `sp_SORTEIO` for o writer de `BolasRodada`, esses campos obrigatórios terão de ser derivados no procedimento ou por outro mecanismo. Isso permanece uma inferência condicional: o snapshot não contém DML, corpo de procedure nem linhas de dados.

O parâmetro Output `FimRodada` não é uma coluna física. `Rodadas.Dt_FimRodada` é um campo nullable candidato à correlação, mas não há prova de equivalência entre os dois. A seção de definições do relatório retorna somente o default constraint de `dtproperties`; não recupera o corpo de `sp_SORTEIO`.

A extração tem 177 objetos/1.279 colunas de negócio, além de sete colunas de `dtproperties`. O banco lógico é `dbBingo`; a associação ao arquivo físico informado `vbBingo.mdf` ainda não foi demonstrada.

## 6. Finalização da rodada

Quando FimRodada está ativo, Proc_15_38 chama Proc_15_40_4D1D50.

A rotina de finalização:
- consulta GanhadoresRodada;
- faz junções com Jogador e CadFranquia;
- filtra por ID_Rodada;
- recupera dados de ganhadores e configuração de e-mail;
- constrói atualização de Jogador.Premios = Premios + valor, filtrando por Cd_Jogador.

Isso demonstra construção estática de SQL para atualização de prêmios no encerramento. Não demonstra, por si só, a gravação de cada bola em BolasRodada, nem a transação ou o sucesso da atualização.

Proc_15_41_4D38A0, chamada depois do binder, processa a string de cartela e chama MostraBilheteMaisAvancado; é um fluxo separado de processamento/exibição do bilhete.

## 7. Classificação do que foi encontrado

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
- Conversão/copyback exato dos quatro parâmetros Output para as referências do chamador.
- Corpo T-SQL de sp_SORTEIO.
- Se sp_SORTEIO grava em BolasRodada e como gera Chave e calcula BolaNum.
- Conversão de Fl_Cancelar (adInteger com valor inicial VT_BOOL) para Fl_Cancelada/int, incluindo a semântica de 0, -1 e 1.
- Direção e valores de saída dos parâmetros.
- Transação, atomicidade, idempotência, cancelamento e recuperação.
- Se sp_BolaSorteada ou rsqryVerBolaSorteada são usados em outro fluxo; ambos permanecem sem call site.
- Equivalência runtime e estatística do PRNG.

## 8. Próximo gate P0
1. Rastrear a coerção e o copyback dos quatro parâmetros Output para as referências originais; validar especialmente FimRodada (ADO int → flag VB6) e Cartela (adVarChar(255) → BSTR).
2. Recuperar o corpo T-SQL de sp_SORTEIO do banco histórico, backup ou script de implantação.
3. Demonstrar o DML em BolasRodada e como são gerados Chave e BolaNum.
4. Reconciliar Fl_Cancelar (adInteger com valor VT_BOOL) com Fl_Cancelada int, incluindo valores 0/-1/1 e semântica de cancelamento.
5. Reconstruir transação, atomicidade, idempotência, rollback e recuperação.
6. Correlacionar cada Execute com QtBolaSorteada, NBolaAtual, ID_Rodada e finalização de ganhadores.


A auditoria permanece READ-ONLY. Nenhum arquivo original, banco ou ambiente de produção foi alterado.