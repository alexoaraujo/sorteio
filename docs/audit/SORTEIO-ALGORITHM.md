# P0 — Engenharia reversa do sorteio e persistência

## Escopo desta evidência

Análise estática de Sorteio.exe, Sorteio.bas, Sorteio.txt e Sorteio.vdd. Nenhum executável foi iniciado. Nenhum sorteio foi executado. Nenhum banco foi alterado.

## Fluxo de chamada observado

| Origem | Destino / evidência | Interpretação limitada |
|---|---|---|
| tmrSorteio_Timer | chama Proc_15_19_4BA3C0 | Timer encaminha o fluxo para a rotina principal de inicialização/controle |
| Proc_15_19_4BA3C0 | chama Proc_15_21_4BCDF0 na linha 17.077 | Atualização/reset da apresentação da bola antes da geração |
| Proc_15_19_4BA3C0 | chama Proc_15_20_4BC830 na linha 17.433 | Rotina candidata a gerar a sequência aleatória |
| Proc_15_19_4BA3C0 | chama Proc_15_23_4BF5E0 na linha 17.460 | Atualiza valores e parâmetros exibidos na tela; não é a rotina geradora |
| tmrIniSorteio_Timer | chama Proc_15_19_4BA3C0 em ramo de execução | Timer de início também participa do fluxo |
| Proc_15_22_4BE0F0 | SELECT em PreReserva | Consulta pré-reservas por data e ordena por Chave |

Referências de linha no arquivo Sorteio.bas:
- tmrSorteio_Timer: linhas 14097–14206; chamada de Proc_15_19 na linha 14125.
- tmrIniSorteio_Timer: linhas 14208–14501; chamada de Proc_15_19 na linha 14365.
- Proc_15_19_4BA3C0: linhas 16947–17527; chamadas para Proc_15_21, Proc_15_20 e Proc_15_23.
- Proc_15_20_4BC830: linhas 17529–17653.
- Proc_15_21_4BCDF0: linhas 17655–17958.
- Proc_15_22_4BE0F0: linhas 17960–18275; consulta PreReserva na linha 18010.

## Identificação de SortearTodasBolas

A rotina descompilada Proc_15_20_4BC830 é a candidata central para SortearTodasBolas:

1. Contém a chamada Randomize.
2. Contém três ocorrências de Rnd no arquivo completo, incluindo o trecho da rotina.
3. Calcula um valor com CInt e Rnd.
4. Escreve um valor em uma estrutura indexada, representada pelo descompilador como eax+ecx*4.
5. No tratamento de erro, registra o nome SortearTodasBolas e o formulário frmSorteioRandomico.
6. Sorteio.vdd contém o símbolo 00420FEC: SortearTodasBolas, próximo aos metadados de Proc_15_20 e Proc_15_21.
7. Sorteio.vdd também contém os símbolos SortearBolaOLD e ProxSorteio, que devem ser mapeados para as rotinas e endereços correspondentes.

Expressão preservada literalmente do descompilador:

    CInt(((var_2C+var_D4+var_DC * Rnd(10)) + 1))

A expressão acima é preservada como saída literal do descompilador, não como fórmula final. A Evidência U abaixo resolve a chamada em assembly: o executável importa por ordinal `rtcRandomize` (#594) e `rtcRandomNext` (#593); ambos recebem um Variant `VT_ERROR` / `DISP_E_PARAMNOTFOUND`, portanto sem argumento explícito. A conversão real observada é `Fix(i * Rnd()) + 1`, usando `__vbaFPFix` e `__vbaFpI2`, não a expressão `CInt(...)` impressa pelo descompilador.

### O que está comprovado

- A rotina usa Randomize e Rnd.
- Há conversão para inteiro com CInt.
- Há escrita em memória indexada.
- O tratamento de erro identifica SortearTodasBolas.
- O fluxo de timer chama Proc_15_19, que chama Proc_15_20.
- Proc_15_21 atualiza imgBolaSorteada e lblBolasRecentes, portanto é evidência da apresentação visual da bola.

### O que ainda não está comprovado

- Faixa numérica efetiva e inclusão dos extremos.
- Se a faixa é 1..N, 0..N-1 ou outra.
- Semente efetiva e determinismo entre execuções.
- Algoritmo PRNG exato.
- Eliminação de repetidas.
- Exclusões e tratamento de bolas canceladas.
- Ordem final da sequência.
- Quantidade máxima por tipo de rodada.
- Relação com Qt_BolaMaxima e Qt_BolaSuperBingo.
- Se o array é inicializado, embaralhado ou preenchido por amostragem.
- Persistência, transação e recuperação após falha.

## Evidência de interface e consultas

Strings recuperadas de Sorteio.exe incluem:
- rsqryJogadoresBaterBingo
- rsqryBuscaJogoRodada
- rsqryNRodadaAtual
- rsqryBuscaCadJogada
- rsqryVerBolaSorteada
- rsqryCadConfigGeralRodada
- rsqrySeleTodasCartelas
- rsqryAchaVlArrecRodada
- rsqrySeleJogadorPreVenda
- rssp_ProvaveisCartelas_OLD
- rsqryCadJogoRodadaAtual
- rsqryCadTipoJogada
- rsqryBuscaVlConfigRodadaGeral
- rsqryCadConfigGeralPreVenda
- rsqryVerStatusRodada
- rsqryBuscaConfigRodada
- rsqryBuscaValoresRodada
- rsqryCartelasRodada
- rsqryJogadoresBaterLinha

Esses nomes identificam objetos de consulta/procedure referenciados pelo executável, mas não seus corpos SQL.

### Consulta de acompanhamento e dependências SQL recuperadas por UTF-16LE

Uma varredura complementar de strings UTF-16LE em Sorteio.exe recuperou:
- rsAcompanhaRodada no offset decimal 121.624.
- Início do SQL no offset decimal 121.664.
- sp_BolaSorteada no offset decimal 121.188.
- sp_SORTEIO no offset decimal 120.988.

SQL recuperado:

    SELECT TOP 1 *
    FROM BolasRodada
    WHERE ID_Rodada = ?
      AND Fl_Cancelada = 0
      AND BolaNum > ?
    ORDER BY BolaNum DESC;

A consulta é um caminho de leitura confirmado. Os dois parâmetros são posicionais. O filtro elimina registros cancelados e limita a busca à rodada. ORDER BY usa BolaNum em ordem decrescente.

**Inferência a validar:** BolaNum pode representar a posição/ordem da bola na rodada e BolaSorteada o valor sorteado. Essa interpretação é compatível com o filtro e a ordenação, mas depende de recuperar o writer sp_BolaSorteada e seus parâmetros.

O executável contém 24 nomes com prefixo sp_. A lista integral, com offsets, está em SQL-DEPENDENCIES.csv. As referências mais relevantes para o sorteio incluem sp_SORTEIO, sp_BolaSorteada, sp_NovaRodada, sp_ProvaveisCartelas, sp_PausaRodada, sp_FinalizaRodada, sp_AtuTempoRodada, sp_AtuStatusRodada e sp_InterrompeRodada.

Nenhum desses nomes foi encontrado como definição CREATE PROCEDURE nos anexos dbBingo.sql e dvVideoBingo.sql. A consulta rsAcompanhaRodada prova leitura de BolasRodada, não gravação. sp_BolaSorteada é uma candidata natural para o caminho de escrita, mas seu corpo T-SQL, assinatura e chamada de execução ainda não foram recuperados.

Sorteio.bas contém SQL inline direcionado a Programacao, Rodadas, Rodada_Config, Rodadas_Pausadas, Rodada_Jogadas, PreReserva, Cartelas, Usuarios, Versao e Jogador. A ausência de BolasRodada nesse arquivo é compatível com a consulta estar embutida como propriedade de um objeto DataEnvironment/ADO no executável, hipótese ainda a confirmar.

## Persistência — BolasRodada

O DDL de dbBingo.sql define:

| Campo | Tipo | Nulidade |
|---|---|---|
| Chave | int | NOT NULL |
| ID_Rodada | int | NOT NULL |
| BolaNum | tinyint | NOT NULL |
| BolaSorteada | tinyint | NOT NULL |
| Fl_Cancelada | int | NOT NULL |

O trecho está nas linhas 2405–2429 do anexo dbBingo.sql. O DDL não declara chave primária, chave estrangeira ou índice para essa tabela.

Tabelas relacionadas no mesmo DDL:
- Rodadas: 38 colunas, incluindo ID_Rodada, Qt_BolaMaxima, Qt_BolaSuperBingo, Qt_BolasLinha, Qt_BolasBingo, StatusRodada, Dt_IniSorteio, Fl_Interrompida e ID_Programacao.
- Programacao: 18 colunas, incluindo Qt_BolaMaxima, Qt_BolaSupoerBingo (grafia do schema), TipoRodada e ID_Programacao.
- Rodada_Jogadas: ID_Rodada, Cd_Jogada, Ordem e Fl_Jogou.
- PremiosGanhos: Cd_PremiosGanhos, ID_Rodada, Cd_Jogador, Cd_Jogada e Vl_Premio.

### Resultado da busca estática

Não há referência literal a BolasRodada, PremiosGanhos, TransFinan ou SaldoLiquido em Sorteio.bas. O executável contém a consulta de leitura rsAcompanhaRodada para BolasRodada e a referência sp_BolaSorteada.

Sorteio.bas contém SQL inline direcionado a Programacao, Rodadas, Rodada_Config, Rodada_Jogadas, PreReserva, Cartelas, Usuarios, Versao e Jogador. A ausência de BolasRodada nesse arquivo não prova que não haja persistência por ADO, consulta encapsulada, DLL, OCX, stored procedure ou outro módulo.

## Cruzamento com Gerencial.bas no repositório histórico loto

A branch loto do repositório alexoaraujo/loto contém Gerencial/Gerencial.bas (4.689.630 bytes; Git blob SHA-1 f99358d5a888170a9496b21c73d8aff05ab415a6). O arquivo contém duas consultas adicionais à tabela BolasRodada:

    SELECT *
    FROM BolasRodada
    WHERE ID_Rodada = <ID_Rodada>
      AND Fl_Cancelada = 0
    ORDER BY BolaNum;

Referências:
- Proc_52_3_6F4CF0: linhas 57.138–57.142.
- Proc_56_3_70E2E0: linhas 63.551–63.555.

As duas rotinas também chamam GetSaveFileName, o que é compatível com exportação/relatório. A varredura encontrou exatamente duas ocorrências de BolasRodada no arquivo e ambas são SELECT. Não foi encontrado INSERT/UPDATE/DELETE literal nessa tabela em Gerencial.bas.

O ORDER BY BolaNum sem direção explícita usa ASC por padrão no SQL Server. Em conjunto com a consulta de Sorteio.exe que usa BolaNum > ? e ORDER BY BolaNum DESC, isso fortalece a hipótese de BolaNum ser posição/ordinal da sequência e BolaSorteada ser o valor sorteado. Continua sendo inferência até recuperar o writer e os consumidores.

## Contrato ADO reconstruído do comando qryBINGO / sp_SORTEIO

O call site interno está confirmado: Proc_15_38_4D0750 (SortearBola) chama Proc_11_0_49EF10 em VA 0x004D13CF / raw offset 0x000D13CF, alvo VA 0x0049EF10. A chamada passa sete referências: ID_Rodada, BolaSorteada, Fl_Cancelar, Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada.

### Interface ADO e execução

A ordem da vtable é compatível com ADO Command15/_ADO, _Parameter e Parameters:
- Command.put_ActiveConnection: vtable +0x28.
- Command.put_CommandText: +0x30, string sp_SORTEIO.
- Command.put_Prepared: +0x40, recebe True.
- Command.Execute: +0x44, VAs 0x0049FC95 e 0x004A08EB.
- Command.CreateParameter: +0x48.
- Command.get_Parameters: +0x4C.
- Command.put_CommandType: +0x50, recebe 4 (adCmdStoredProc).
- Parameter.get_Value/put_Value: +0x28/+0x2C.

### Sete parâmetros

| Ordem | Nome | DataTypeEnum | Direção | Size | VARTYPE inicial |
|---:|---|---|---|---:|---|
| 1 | ID_Rodada | 3 / adInteger | 1 / Input | 0 | 3 / VT_I4 |
| 2 | BolaSorteada | 17 / adUnsignedTinyInt | 1 / Input | 0 | 17 / VT_UI1 |
| 3 | Fl_Cancelar | 3 / adInteger | 1 / Input | 0 | 11 / VT_BOOL |
| 4 | Cd_Jogada | 3 / adInteger | 2 / Output | 0 | 2 / VT_I2 |
| 5 | Qt_JogadoresParaBater | 3 / adInteger | 2 / Output | 0 | 2 / VT_I2 |
| 6 | Cartela | 200 / adVarChar | 2 / Output | 255 | 8 / VT_BSTR |
| 7 | FimRodada | 3 / adInteger | 2 / Output | 0 | 11 / VT_BOOL |

A primeira leitura confundiu VARTYPE dos valores com DataTypeEnum. Os argumentos nativos de CreateParameter(Name, Type, Direction, Size, Value) mostram três Inputs e quatro Outputs. O binder lê os quatro Outputs depois de Execute por Parameters.Item e Parameter.get_Value. O detalhe por VA está em SP-SORTEIO-ADO-PARAMETERS.csv.

O comando executa com Options=-1; os argumentos opcionais RecordsAffected e Parameters estão como VT_ERROR/DISP_E_PARAMNOTFOUND. O corpo T-SQL não está no dbBingo.sql examinado: a busca em 3.148 linhas não localizou CREATE/ALTER PROCEDURE, VIEW, TRIGGER ou FUNCTION, nem a string sp_SORTEIO.

### Limites ainda abertos

- Copyback/coerção final dos quatro Outputs para a memória do chamador.
- Conversão de Fl_Cancelar (adInteger com valor VT_BOOL) para a coluna Fl_Cancelada int.
- Conversão de FimRodada (adInteger Output) para a flag booleana consumida pelo chamador.
- Efeito real de sp_SORTEIO em BolasRodada, inclusive geração de Chave e BolaNum.
- Transação, atomicidade, cancelamento, rollback e recuperação.

Referências de interface/contrato: Wine msado15 IDL, MinGW adoint.h, CreateParameter, DataTypeEnum e ParameterDirectionEnum na documentação Microsoft Learn.

## Máquina de estados dos temporizadores

O evento tmrSorteio_Timer (linhas 14.097–14.207) desativa tmrSorteio, chama Proc_15_19 e reativa tmrIniSorteio. O evento tmrIniSorteio_Timer (linhas 14.208–14.501) desativa seu próprio timer, compara datas/horários, verifica a programação e, conforme o ramo, habilita tmrSorteio ou agenda nova verificação.

No fluxo de horário perdido, tmrIniSorteio_Timer constrói a atualização:

    UPDATE Rodadas
    SET Fl_Interrompida = -1
    WHERE ID_Rodada = <ID_Rodada>;

Proc_15_45_4D64C0 (linhas 23.443–23.592) atualiza o horário seguinte com o fragmento:

    UPDATE Rodada_Config
    SET Dt_ProxTurno = <valor calculado>;

e chama VerHorarioSorteio/ProxSorteio para atualizar a interface. O texto SQL é dinâmico e o fragmento completo/parametrização ainda precisa ser reconstituído.

A ordem observada separa o agendamento da rodada (tmrIniSorteio/tmrSorteio), a inicialização/geração (Proc_15_19 → Proc_15_20) e a atualização visual (Proc_15_21/Proc_15_23). Não foi identificado nesse fluxo um timer explícito por bola nem a chamada de gravação em BolasRodada. Portanto, não tratar tmrSorteio como prova de temporizador individual de cada bola.

## Proc_15_23 — atualização dos valores exibidos

Proc_15_19 chama Proc_15_23_4BF5E0 na linha 17.460, depois da chamada a Proc_15_20. O corpo (linhas 18.277–18.729) atualiza propriedades e rótulos do formulário, incluindo:
- Vl_Cartela → lblVl_Cartela
- Vl_Linha → lblVl_Linha
- Vl_Bingo → lblVl_Bingo
- Vl_Acumulado → lblVl_Acumulado
- Vl_SuperBingo → lblVl_SuperBingo
- Qt_BolaMaxima → lblQt_BolaMaxima
- CartelaInicial / CartelaFinal
- QtCartelas / QtJogadores

A rotina também chama Proc_15_24_4C1220 e Proc_004D89D0 com o identificador VerValoresVenda e o formulário frmSorteioRandomico. Isso demonstra atualização/consulta de valores de venda e premiação para a interface, mas não revela as fórmulas financeiras nem prova que Proc_15_23 faça o sorteio.

## Comparação com motores .NET correlatos — não equivalência

O inventário IL/BD de lotogames-next (commit 4c5e6d80b42c0d341d56268b0a75cc50309dd23b) registra em crazybingo.dll e SuperBingo.dll os métodos BD.Sorteio → sp_Sorteio, BD.BolaSorteada → sp_BolaSorteada e BD.SortearBolas → sp_SortearBolas, todos NonQuery. Esses módulos consultam JogoSorteio/Jogo, e não há evidência de que usem dbBingo.BolasRodada.

Em VideoBingo.dll, VideoBingoOp.SortearTodasBolas tem 257 bytes de IL/128 instruções e nenhum ADO call listado no inventário; CriaInfraEstrutura registra separadamente sp_Sorteio e sp_BolaSorteada. Isso é compatível com geração em memória e persistência separada em uma implementação .NET correlata. Não prova que o VB6 execute a mesma lógica.

O DDL de Projeto_VideoBingo.dbo.JogoSorteio usa Ordem tinyint e BolaSorteada char(2), enquanto Projeto_Auditoria.dbo.BolasRodada usa BolaNum tinyint e BolaSorteada tinyint. Os nomes sugerem semântica semelhante, mas os modelos são distintos e o mapa PEOS v10 mantém BolasRodada BLOQUEADO. Não importar nem equiparar automaticamente.

## basSORTEIO.Proc_13_0 — relógio do servidor

Sorteio.txt identifica o objeto basSORTEIO e Proc_13_0_4A1DE0. O corpo descompilado (linhas 9.798–9.930) configura o objeto qryBINGO com o texto:

    Select getDate() as Dt_Atual

Em seguida lê o campo Dt_Atual do recordset. O tratamento de erro identifica Dt_Servidor/qryBINGO. Isso caracteriza um helper de obtenção da data/hora do SQL Server, não a rotina geradora de bolas.

Não foi encontrado call site estático de Proc_13_0 no BAS. Portanto, não se afirma que o horário do servidor seja usado como semente de Randomize; a relação permanece não demonstrada.

## Tipos COM do estado de frmSorteioRandomico

Proc_15_48_4D7D70 monta um mapa de 26 propriedades do formulário. Os flags de tipo observados são códigos COM VARTYPE:
- matBolasSorteadas = 0x6008 = VT_ARRAY | VT_BYREF | VT_BSTR.
- QtBolaSorteada = 0x4002 = VT_BYREF | VT_I2.
- NBolaAtual = 0x4008 = VT_BYREF | VT_BSTR.
- Fl_* = 0x400B = VT_BYREF | VT_BOOL.
- Dt_* = 0x4007 = VT_BYREF | VT_DATE.
- ID_* e alguns códigos/status = 0x4003 = VT_BYREF | VT_I4.
- Cd_* = 0x4002 = VT_BYREF | VT_I2.
- rsProgramacao, qryAtu_DtHrSorteio, sp_Creditos e qryRodada_EmailGanhador = 0x4009 = VT_BYREF | VT_DISPATCH.

O inventário completo está em SORTEIO-STATE.csv. O flag de matBolasSorteadas é consistente com um SAFEARRAY de BSTR passado por referência; o código não revela ainda os limites, número de elementos, índice inicial nem se todos os valores são strings formatadas ou conversões de números. QtBolaSorteada é um I2 por referência, mas seu significado exato (contador, índice ou quantidade restante) não está provado. NBolaAtual é um BSTR, semanticamente compatível com a bola atual, sem prova de formato.

## Estado interno de frmSorteioRandomico e mapeamento de rotinas

Proc_15_48_4D7D70 (Sorteio.bas, linhas 23.855–24.172) constrói um mapa de propriedades/estado associado ao formulário. Entre os nomes recuperados:
- Fl_AguardandoInicio
- Fl_RodadaEmAndamento
- Fl_SorteioEmAndamento
- Fl_PrimeiraRodada
- Dt_IniRodada
- Dt_IniProxSorteio
- Dt_IniSorteioAtual
- Dt_UltSorteio
- ID_ProgramacaoAtual
- ID_ProxProgramacao
- Cd_RodadaProgramacao
- Cd_RodadaProxProgramacao
- rsProgramacao
- Fl_Pausa
- ID_Rodada
- Cd_Rodada
- StatusRodada
- matBolasSorteadas
- QtBolaSorteada
- NBolaAtual
- qryAtu_DtHrSorteio
- sp_Creditos

Metadados de tipo preservados no descompilado:
- matBolasSorteadas: flag &H6008, compatível com array ByRef de BSTR sob VARTYPE OLE Automation; confirmar no typelib/runtime.
- QtBolaSorteada: flag &H4002, compatível com inteiro ByRef.
- NBolaAtual: flag &H4008, compatível com BSTR ByRef.
- qryAtu_DtHrSorteio e sp_Creditos: flag &H4009, compatível com objeto IDispatch ByRef.

Esses valores são metadados de propriedades, não valores em runtime. O executável também contém strings NBolaSorteada, SaiuLinha, HrIniRodada, NRodadaAtual, tQtJogadoresBaterLinha e tQtJogadoresBaterBingo; a associação de cada uma a um campo/propriedade ainda precisa ser reconstruída.

### Separação das rotinas relacionadas

- Proc_15_20_4BC830: rotina candidata a SortearTodasBolas; contém Randomize/Rnd/CInt e escrita em array.
- Proc_15_39_4D1A90: o corpo descompilado (linhas 22.500–22.557) contém essencialmente tratamento de erro com o rótulo SortearBolaOLD e saída; não foi recuperada lógica de sorteio substantiva nessa rotina.
- Proc_15_44_4D5EC0: o rótulo ProxSorteio aparece no tratamento de erro; a rotina manipula lblProxSorteio.Backdrop e lblProxSorteio.Standing. Isso é evidência de atualização visual/estado do rótulo, não prova que ela gere a próxima bola.
- Proc_15_48_4D7D70: monta o mapa de estado e os objetos associados ao formulário.

O call site de Proc_15_20 está em Proc_15_19, linha 17.433, com os argumentos descompilados Me, var_C8, var_54 e Format(8, 9). A semântica e os tipos desses argumentos ainda não foram recuperados; não usar esses valores para inferir o intervalo do sorteio.

O conjunto de nomes matBolasSorteadas, QtBolaSorteada e NBolaAtual sustenta a hipótese de que o formulário mantém uma matriz de bolas, um contador e um valor atual. A relação exata entre a matriz, o array de 32 bits observado em Proc_15_20 e a persistência SQL permanece pendente.

## Contagens estáticas de Sorteio.bas

| Padrão | Ocorrências |
|---|---:|
| On Error Resume Next | 137 |
| DoEvents | 8 |
| Randomize | 1 |
| Rnd | 3 |
| CInt | 34 |
| SortearTodasBolas | 1 |
| BolasRodada | 0 |
| Rodada_Jogadas | 3 |
| INSERT INTO | 2 |
| UPDATE | 23 |
| DELETE FROM | 1 |
| SELECT | 18 |
| PremiosGanhos | 0 |
| TransFinan | 0 |
| SaldoLiquido | 0 |

As ocorrências de SQL incluem linhas duplicadas, fragments e concatenações; não devem ser interpretadas como 45 comandos independentes executados.

## Próxima extração técnica

1. Reconstruir a assinatura e os parâmetros efetivos de Proc_15_20.
2. Identificar o array, seu tamanho, inicialização, índice e política de substituição.
3. Desmontar o fluxo completo entre Proc_15_19, Proc_15_20 e Proc_15_21.
4. Mapear SortearBolaOLD e ProxSorteio.
5. Extrair a definição de rsqryVerBolaSorteada e demais objetos ADO.
6. Rastrear INSERT/UPDATE de BolasRodada em todos os componentes e bibliotecas.
7. Relacionar cada bola à ordem, cancelamento, ID_Rodada e estado da rodada.
8. Só então formular testes de unicidade, limites, repetição, cancelamento e recuperação.

Nenhuma regra de sorteio será certificada apenas com base na expressão aleatória descompilada.

## Evidência T — DataEnvironment, ADO e limite da persistência

A revisão de `Sorteio.txt` e `Sorteio.bas` identificou a fronteira de dados que não aparece como SQL inline no procedimento gerador:

- `envJogoBingo` é listado como objeto DataEnvironment; `Proc_1_0` mapeia os nomes de propriedades `Data Source`, `Initial Catalog`, `User ID` e `Password`. Os valores efetivos não foram recuperados.
- `Proc_11_0` configura um ADO Command com CommandText=sp_SORTEIO, CommandType=4 e Prepared=True; Command.Execute está confirmado nos VAs 0x0049FC95 e 0x004A08EB.
- Os sete parâmetros foram reconstruídos como três Input e quatro Output; os quatro Outputs são lidos depois de Execute. Consulte SP-SORTEIO-ADO-PARAMETERS.csv.
- `sp_BolaSorteada` e `rsqryVerBolaSorteada` são referências binárias, sem corpo T-SQL ou call site recuperado. O `SELECT TOP 1` de `rsAcompanhaRodada` é somente leitura.
- A chamada descompilada de `Proc_15_20` em `Proc_15_19` (linha 17.433) mostra `Me, var_C8, var_54, Format(8, 9)`; esses argumentos não têm semântica confiável. `var_C8` é formado a partir de valores de formatação de data/hora e `var_54` é um objeto de controle, portanto não devem ser usados para inferir limites do PRNG.

O executável foi reanalisado como PE32 x86: ImageBase `0x00400000`, entry point VA `0x0040CC20`, três seções e um descritor estático de importação para `MSVBVM60.DLL` com 237 entradas. A análise permaneceu estática; nenhum binário, componente COM ou conexão foi executado.

Detalhes, offsets, linhas e próximos passos: [P0-DATAENVIRONMENT.md](P0-DATAENVIRONMENT.md).


## Evidência U — reconstrução x86 do embaralhamento

A desmontagem estática dos bytes originais de `Sorteio.exe` refinou a reconstrução de `Proc_15_20_4BC830` (VA `0x004BC830`, offset de arquivo `0x000BC830`). A rotina corresponde, com alta confiança, ao gerador identificado pelo rótulo `SortearTodasBolas`.

### Inicialização

- O código define limite superior 90, índice inicial 1 e incremento 1.
- Para cada índice de 1 a 90, converte o inteiro para BSTR por `__vbaStrI2` e copia o resultado para a estrutura indexada em `Me+0x90`, usando `__vbaStrCopy`.
- A operação é consistente com a propriedade `matBolasSorteadas` (VARTYPE `0x6008 = VT_ARRAY | VT_BYREF | VT_BSTR`); a correspondência direta do offset de campo `Me+0x90` ao nome simbólico ainda depende de confirmação de layout/typeinfo.

### Embaralhamento descendente

O fluxo nativo configura limite inferior 1, passo -1 e índice inicial 90. Para cada `i` de 90 até 1:

```text
j = Fix(i * Rnd()) + 1
temp = CInt(A[i])
A[i] = A[j]
A[j] = CStr(temp)
```

A sequência de chamadas confirma a troca:
- `rtcRandomNext` fornece o valor pseudoaleatório.
- `__vbaFPFix` trunca o produto `i * Rnd()`.
- O endereço VA `0x004090DC` contém o float IEEE-754 `1.0` (bytes `00 00 80 3F`), somado ao resultado antes da conversão por `__vbaFpI2`.
- `__vbaI2Str` converte o BSTR lido de `A[i]` para inteiro temporário.
- `__vbaStrCopy` copia `A[j]` para `A[i]`.
- `__vbaStrI2` converte o temporário de volta para BSTR e `__vbaStrCopy` grava em `A[j]`.

Como `Rnd()` produz valor no intervalo `[0,1)`, `Fix(i * Rnd()) + 1` escolhe um índice entre 1 e i. A operação é o Fisher–Yates descendente. Partindo da matriz inicial única 1..90, as trocas preservam a permutação e não introduzem duplicações.

### Resolução das funções do runtime VB6

A import table de `Sorteio.exe` usa ordinais do `MSVBVM60.DLL`:
- IAT `0x004010D8` → ordinal #593 → `rtcRandomNext`.
- IAT `0x004010E8` → ordinal #594 → `rtcRandomize`.

A tabela de exports do DLL foi analisada; ordinal base 100, 1.911 funções exportadas e 635 nomes exportados. Os ordinais #593/#594 resolvem para os nomes acima.

Nos call sites de `Randomize` (offset `0x000BC957`) e `Rnd` (offset `0x000BC9C6`), o argumento Variant contém `VT_ERROR = 10` e `scode = 0x80020004` (`DISP_E_PARAMNOTFOUND`). Portanto, ambos são chamados sem argumento explícito. Não foi identificada semente literal 10.

### Limites remanescentes

- O array em `Me+0x90` é manipulado como slots BSTR; a associação formal com `matBolasSorteadas` ainda requer confirmação do layout da classe.
- O algoritmo gera a permutação completa 1..90; não contém filtro de cancelamento ou exclusão. Regras externas de consumo podem limitar a quantidade efetivamente sorteada.
- A ordem de consumo da matriz e a atualização de `NBolaAtual`/`QtBolaSorteada` ainda precisam ser rastreadas.
- O corpo de `Proc_15_20` não chama ADO nem contém write SQL; persistência em `BolasRodada` continua em outro ponto ainda não localizado.
- A análise é estática. Não foram executados o EXE, o runtime VB6 ou sorteios; a qualidade estatística e o estado interno do PRNG não foram testados.

Detalhamento dos bytes, IAT, offsets e conversões: [P0-SHUFFLE-RECONSTRUCTION.md](P0-SHUFFLE-RECONSTRUCTION.md).

## Evidência V — consumo por SortearBola e chamada do comando

O procedimento Proc_15_38_4D0750 consome a matriz produzida por Proc_15_20_4BC830:
- Me+0x9C corresponde ao contador QtBolaSorteada; o código o incrementa antes de ler.
- Me+0x90 é o array BSTR de bolas.
- A posição correspondente é copiada para Me+0xA0, consistente com NBolaAtual.
- O fluxo converte NBolaAtual de BSTR para inteiro e depois para UI1, formando o argumento BolaSorteada.

Portanto, a permutação é consumida em ordem crescente de índice: A[1], A[2], A[3]... A chamada do consumidor também passa ID_Rodada por referência e os argumentos Fl_Cancelar, Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada ao binder qryBINGO / sp_SORTEIO. Ver P0-BALL-CONSUMER-AND-SP-SORTEIO.md.

O call site e Command.Execute confirmam a execução ADO por bola, mas não provam DML em BolasRodada. O parâmetro BolaNum não aparece entre os sete nomes únicos do binder; sua derivação permanece pendente.

## Evidência X — correlação com o DDL de BolasRodada

O arquivo dbBingo.sql (linhas 2412–2418) define BolasRodada com:
- Chave int NOT NULL;
- ID_Rodada int NOT NULL;
- BolaNum tinyint NOT NULL;
- BolaSorteada tinyint NOT NULL;
- Fl_Cancelada int NOT NULL.

O export não declara IDENTITY, DEFAULT, PK, FK ou índice para a tabela. O binder de sp_SORTEIO recebe ID_Rodada e BolaSorteada, mas não recebe Chave nem BolaNum. Fl_Cancelar é ADO adInteger com valor inicial VT_BOOL, enquanto Fl_Cancelada é int; a conversão numérica (0/-1/1) ainda precisa ser testada. A geração de Chave, a derivação da posição BolaNum e a conversão da flag só podem ser confirmadas pelo corpo T-SQL ou por outra evidência de persistência.
