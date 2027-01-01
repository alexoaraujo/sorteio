# AUD-951 — Duplo caminho ADO de sp_SORTEIO, comando global e cadeia candidata de ganhadores

Data: 2027-01-01
Branch de trabalho: reconstruction/vb6-source-parser-20261230
Branch SQL consultada: origin/decompiler, HEAD b1dcefca3f9e28227c91d5b49edd0e5bcad50248

## 1. Resultado principal

Proc_11_0_49EF10 contém dois callsites Command.Execute (+0x44) em caminhos alternativos:

- 0049FC95 / linha 873 executa var_D0, um ADODB.Command criado/configurado localmente com CommandText sp_SORTEIO e sete parâmetros.
- 004A08EB / linha 1639 executa var_D4, um Command obtido de uma referência global 004DC138, também com sete parâmetros de mesmos nomes.
- Após o primeiro Execute, o código faz JMP em 0049FD08 para 004A095E, saltando sobre o segundo caminho. Portanto os dois Execute não são duas execuções sequenciais; são caminhos alternativos que convergem.

O CommandText do objeto global var_D4 não é configurado neste procedimento. Sua identidade e seu CommandText continuam sem resolução. O inventário AUD-949 contém 15 configurações explícitas de CommandText, não uma contagem fechada de todos os objetos Command usados pelo módulo.

## 2. Caminho A — Command criado localmente

- __vbaNew descriptor callsite: 0049EF8D.
- CommandType setter: 0049F0B0, valor 4 (adCmdStoredProc).
- CommandText setter: 0049F10C, texto sp_SORTEIO.
- Execute: 0049FC95, receiver var_D0, IID _Command15.
- Contrato: ID_Rodada, BolaSorteada, Fl_Cancelar, Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada.

Este caminho corresponde à definição explícita CMD-01 de AUD-949.

## 3. Caminho B — Command global

- O caminho alternativo começa em 0049FD0D.
- Em 0049FD14, o código lê a referência global 004DC138 e atribui o objeto a var_D4 por __vbaObjSetAddref.
- Execute: 004A08EB, receiver var_D4, IID _Command15.
- O código usa a coleção Parameters e os sete nomes ID_Rodada, BolaSorteada, Fl_Cancelar, Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada.
- Não há CommandText setter local para var_D4 neste procedimento.
- A execução retorna ao fluxo comum em 004A095E.

A semelhança de sete parâmetros com CMD-01 é forte, mas não identifica o CommandText do objeto global. Não o nomear como sp_SORTEIO, sp_BolaSorteada ou sp_SORTEIO_Ganhadores sem evidência adicional.

## 4. Comparação com DSX e SQL candidates

### 4.1 DSX sp_BolaSorteada

O comando persistido no DSX tem texto:

    {? = CALL dbo.sp_BolaSorteada( ?, ?, ?) }

Os metadados serializados associados listam RETURN_VALUE, Id_Rodada, @BolaSorteada e Cancelar: um retorno e três argumentos explícitos. Isso não corresponde ao contrato de sete parâmetros do objeto global var_D4. A semelhança dos três parâmetros de entrada não basta para identificá-los como o mesmo comando.

### 4.2 SQL candidate sp_SORTEIO

O script candidato em origin/decompiler declara sete parâmetros: três entradas e quatro saídas. A aridade coincide com CMD-01 e com o contrato de var_D4. Permanecem as diferenças observadas em AUD-950: @Cancelar versus Fl_Cancelar e @FimRodada smallint OUTPUT versus adInteger.

O corpo candidato insere em BolasRodada no caminho normal, atualiza Cartelas, trata cancelamento por Fl_Cancelada e chama sp_SORTEIO_Ganhadores passando ID_Rodada, BolaSorteada e os quatro parâmetros de saída.

### 4.3 SQL candidate sp_SORTEIO_Ganhadores

O script candidato declara seis parâmetros:

- @ID_Rodada int
- @BolaNum int
- @Cd_Jogada int OUTPUT
- @Qt_JogadoresParaBater int OUTPUT
- @Cartela varchar(255) OUTPUT
- @FimRodada smallint OUTPUT

Os quatro outputs correspondem aos quatro outputs do binder ADO de sp_SORTEIO. Os dois inputs do child são ID_Rodada e BolaNum; o parent usa Fl_Cancelar localmente e não o passa ao child. A assinatura de seis parâmetros não corresponde ao contrato de sete parâmetros do objeto global var_D4.

## 5. Lógica candidata e Fl_Jogou

O corpo candidato de sp_SORTEIO_Ganhadores:

1. Verifica StatusRodada e Qt_BolaMaxima.
2. Trata os estados de Linha (10) e Bingo (11), insere registros em GanhadoresRodada e atualiza Qt_BolasLinha/Qt_BolasBingo.
3. Quando há transição de jogo, procura a próxima jogada com Fl_Jogou = 0 e Cd_Jogada diferente de 255, ordenada por Ordem.
4. Atualiza Rodadas.StatusRodada para a próxima Cd_Jogada e marca essa jogada como Fl_Jogou = -1.
5. Se não houver próxima jogada, define FimRodada = -1, Cd_Jogada = 255 e StatusRodada = 255.

O binder cliente qryAtuJogoRodadaAtual também atualiza Fl_Jogou = -1 para o ID_Rodada/Cd_Jogada fornecidos. As duas atualizações podem representar transições complementares: o binder marca a jogada indicada pelo cliente, enquanto o SQL candidate marca a próxima após uma vitória. A ordem exata e a identidade do SQL implantado não foram provadas. A suspeita de conflito de AUD-938 não deve ser tratada como defeito confirmado.

## 6. Proveniência e confiança

Os scripts sp_SORTEIO e sp_SORTEIO_Ganhadores estão em origin/decompiler e foram adicionados no commit fe0a47cb6f5e20c94b329853c5ade76a1d67080e (Add files via upload). Seus blobs são:

- sp_SORTEIO: af78b61a4615bdac3428502ca7d1c13f6d5cc490
- sp_SORTEIO_Ganhadores: b6dab9661aa2141b6ab7c4e8f392bbde166bb8e8

O catálogo da cópia MDF/LDF auditada reportou zero módulos. Assim, os dois corpos permanecem SQL_CANDIDATE_ONLY, apesar da compatibilidade estrutural com o binder nativo.

## 7. Pendências

1. Identificar a origem de 004DC138 e o CommandText associado ao objeto var_D4.
2. Determinar se o objeto global é uma instância compartilhada, um Command do DataEnvironment ou outro wrapper.
3. Reconciliar a assinatura DSX sp_BolaSorteada (3 argumentos) com o contrato nativo de sete parâmetros.
4. Obter fonte SQL implantada/backup autoritativo para validar sp_SORTEIO e sp_SORTEIO_Ganhadores.
5. Confirmar a conversão de FimRodada smallint SQL para adInteger ADO.
6. Resolver a ordem entre o binder qryAtuJogoRodadaAtual e a transição candidata de sp_SORTEIO_Ganhadores.

Nenhum banco foi conectado ou modificado. Nenhum binário, DSR, DSX, formulário ou FRX foi alterado.
