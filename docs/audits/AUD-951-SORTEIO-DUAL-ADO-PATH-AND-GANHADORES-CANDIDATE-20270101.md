# AUD-951 — Duplo caminho de execução do Command sp_SORTEIO e cadeia candidata de ganhadores

Data: 2027-01-01
Branch de trabalho: reconstruction/vb6-source-parser-20261230
Branch SQL consultada: origin/decompiler, HEAD b1dcefca3f9e28227c91d5b49edd0e5bcad50248

## 1. Resultado principal

Proc_11_0_49EF10 contém dois callsites Command.Execute (+0x44) em caminhos alternativos, mas ambos usam o mesmo objeto ADODB.Command:

- O objeto é criado por __vbaNew em 0049EF8D e armazenado no slot global 004DC138 em 0049EFAB (Set 5095736 = var_2C; 5095736 decimal = 004DC138).
- var_D0 recebe uma referência ao slot global em 0049EFD1.
- CommandType=4 e CommandText=sp_SORTEIO são configurados em 0049F0B0 e 0049F10C.
- O primeiro Execute ocorre em 0049FC95 através de var_D0.
- O caminho alternativo volta a carregar o mesmo slot 004DC138 para var_D4 em 0049FD14 e executa em 004A08EB.
- O salto incondicional em 0049FD08 para 004A095E evita o segundo caminho quando o primeiro é tomado.

Portanto, var_D0 e var_D4 são aliases do mesmo objeto CMD-01/sp_SORTEIO. Os dois callsites são caminhos alternativos, não duas execuções sequenciais nem dois objetos distintos. O motivo/condição que escolhe o caminho permanece pendente.

## 2. Slot global e aliases

O listing Sorteio.bas confirma o armazenamento por slots globais:

| Slot | VA de atribuição | Procedimento | Objeto |
|---|---|---|---|
| 004DC138 (+0x00) | 0049EFAB | Proc_11_0_49EF10 | CMD-01, sp_SORTEIO |
| 004DC140 (+0x08) | 004A127F | Proc_11_1_4A11E0 | CMD-02, sp_NovaRodada |

A segunda atribuição demonstra que 004DC138 funciona como base de slots de objetos; apenas +0x00 e +0x08 foram mapeados aqui. Não extrapolar os demais offsets sem crosswalk individual.

## 3. Caminho A — alias local var_D0

- __vbaNew: 0049EF8D.
- Armazenamento global: 0049EFAB, slot 004DC138.
- Alias local: 0049EFD1, var_D0 = 004DC138.
- CommandType setter: 0049F0B0, valor 4 (adCmdStoredProc).
- CommandText setter: 0049F10C, texto sp_SORTEIO.
- Execute: 0049FC95, receiver var_D0, IID _Command15.
- Parâmetros: ID_Rodada, BolaSorteada, Fl_Cancelar, Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada.

## 4. Caminho B — alias global var_D4

- O caminho alternativo começa em 0049FD0D.
- Em 0049FD14, o código carrega novamente o slot global 004DC138 para var_D4.
- Execute: 004A08EB, receiver var_D4, IID _Command15.
- O caminho usa os mesmos sete nomes de parâmetros do CMD-01.
- Não há novo CommandText setter porque var_D4 aponta para o mesmo objeto já configurado como sp_SORTEIO.
- Os caminhos convergem em 004A095E.

A identidade e o CommandText do objeto global estão resolvidos: var_D4 é o mesmo CMD-01/sp_SORTEIO, não um comando independente do DataEnvironment.

## 5. Comparação com DSX e SQL candidates

### 5.1 DSX sp_BolaSorteada

O comando persistido no DSX tem texto:

    {? = CALL dbo.sp_BolaSorteada( ?, ?, ?) }

Os metadados serializados listam RETURN_VALUE, Id_Rodada, @BolaSorteada e Cancelar: um retorno e três argumentos. Isso não corresponde ao contrato de sete parâmetros de CMD-01. A semelhança dos três parâmetros de entrada não basta para identificar sp_BolaSorteada como sp_SORTEIO.

### 5.2 SQL candidate sp_SORTEIO

O script candidato em origin/decompiler declara sete parâmetros: três entradas e quatro saídas. A aridade coincide com CMD-01. Permanecem as diferenças observadas em AUD-950: @Cancelar versus Fl_Cancelar e @FimRodada smallint OUTPUT versus adInteger.

O corpo candidato insere em BolasRodada no caminho normal, atualiza Cartelas, trata cancelamento por Fl_Cancelada e chama sp_SORTEIO_Ganhadores passando ID_Rodada, BolaSorteada e os quatro parâmetros de saída.

### 5.3 SQL candidate sp_SORTEIO_Ganhadores

O script candidato declara seis parâmetros:

- @ID_Rodada int
- @BolaNum int
- @Cd_Jogada int OUTPUT
- @Qt_JogadoresParaBater int OUTPUT
- @Cartela varchar(255) OUTPUT
- @FimRodada smallint OUTPUT

Os quatro outputs correspondem aos quatro outputs do binder ADO de sp_SORTEIO. Os dois inputs do child são ID_Rodada e BolaNum; o parent usa Fl_Cancelar localmente e não o passa ao child. A assinatura de seis parâmetros não corresponde ao contrato de sete parâmetros do CMD-01.

## 6. Lógica candidata e Fl_Jogou

O corpo candidato de sp_SORTEIO_Ganhadores:

1. Verifica StatusRodada e Qt_BolaMaxima.
2. Trata os estados de Linha (10) e Bingo (11), insere registros em GanhadoresRodada e atualiza Qt_BolasLinha/Qt_BolasBingo.
3. Quando há transição de jogo, procura a próxima jogada com Fl_Jogou = 0 e Cd_Jogada diferente de 255, ordenada por Ordem.
4. Atualiza Rodadas.StatusRodada para a próxima Cd_Jogada e marca essa jogada como Fl_Jogou = -1.
5. Se não houver próxima jogada, define FimRodada = -1, Cd_Jogada = 255 e StatusRodada = 255.

O binder cliente qryAtuJogoRodadaAtual também atualiza Fl_Jogou = -1 para o ID_Rodada/Cd_Jogada fornecidos. As duas atualizações podem representar transições complementares: o binder marca a jogada indicada pelo cliente, enquanto o SQL candidate marca a próxima após uma vitória. A ordem exata e a identidade do SQL implantado não foram provadas. A suspeita de conflito de AUD-938 não deve ser tratada como defeito confirmado.

## 7. Proveniência e confiança

Os scripts sp_SORTEIO e sp_SORTEIO_Ganhadores estão em origin/decompiler e foram adicionados no commit fe0a47cb6f5e20c94b329853c5ade76a1d67080e (Add files via upload). Seus blobs são:

- sp_SORTEIO: af78b61a4615bdac3428502ca7d1c13f6d5cc490
- sp_SORTEIO_Ganhadores: b6dab9661aa2141b6ab7c4e8f392bbde166bb8e8

O catálogo da cópia MDF/LDF auditada reportou zero módulos. Assim, os dois corpos permanecem SQL_CANDIDATE_ONLY, apesar da compatibilidade estrutural com o binder nativo.

## 8. Pendências

1. Determinar a condição que seleciona o caminho direto ou alternativo de Execute.
2. Reconciliar a assinatura DSX sp_BolaSorteada (3 argumentos) com o contrato nativo sp_SORTEIO (7 parâmetros).
3. Obter fonte SQL implantada/backup autoritativo para validar sp_SORTEIO e sp_SORTEIO_Ganhadores.
4. Confirmar a conversão de FimRodada smallint SQL para adInteger ADO.
5. Resolver a ordem entre o binder qryAtuJogoRodadaAtual e a transição candidata de sp_SORTEIO_Ganhadores.

Nenhum banco foi conectado ou modificado. Nenhum binário, DSR, DSX, formulário ou FRX foi alterado.
