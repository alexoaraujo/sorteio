# AUD-949 — Inventário dos 15 comandos ADO dinâmicos e reconciliação DSX

Data: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Fontes: Sorteio.exe, qryBINGO.bas, AUD-946, AUD-948 e inventário DSX AUD-941.

## 1. Resultado

O listing qryBINGO.bas contem 15 callsites explicitos de criacao/configuracao via __vbaNew, CommandType e CommandText, com 27 parametros mapeados. CMD-01/sp_SORTEIO usa o slot global 004DC138 com teste de Nothing para inicializacao/reutilizacao; var_D0 e var_D4 sao aliases de caminhos mutuamente exclusivos. AUD-951 documenta o cache.

- 8 comandos com CommandType = 4 (adCmdStoredProc).
- 7 comandos com CommandType = 1 (adCmdText).
- 27 parametros ADO: 7 em CMD-01, 2 em CMD-02, 1 em CMD-03, 2 em CMD-04, 1 em CMD-05, 3 em CMD-06, 4 em CMD-07, 1 em CMD-09, 3 em CMD-11 e 1 em cada CMD-12, CMD-13 e CMD-14.
- 19 callsites Command.Execute confirmados por IID em AUD-948. Consultas também usam ADO Recordset.Open; não presumir que todo CommandText setter é seguido por Execute.

As 15 definicoes explicitas sao identificadas pelos CommandType/CommandText setters e pelo census de parametros. O cache global de CMD-01 nao cria um segundo objeto.

## 2. Inventario das 15 definicoes explicitas de comando

| ID | Procedure | Tipo | CommandType VA | CommandText VA | Parâmetros |
|---|---|---|---|---|---:|
| CMD-01 | Proc_11_0_49EF10 | StoredProc 4 | 0049F0B0 | 0049F10C | 7 |
| CMD-02 | Proc_11_1_4A11E0 | StoredProc 4 | 004A1385 | 004A13E1 | 2 |
| CMD-03 | Proc_11_2_4A1DE0 | Text 1 | 004A2788 | 004A27FB | 1 |
| CMD-04 | Proc_11_4_4A3230 | Text 1 | 004A33D5 | 004A3431 | 2 |
| CMD-05 | Proc_11_5_4A3EE0 | StoredProc 4 | 004A4085 | 004A40E1 | 1 |
| CMD-06 | Proc_11_6_4A4860 | StoredProc 4 | 004A4A11 | 004A4A6D | 3 |
| CMD-07 | Proc_11_7_4A5D70 | StoredProc 4 | 004A5F21 | 004A5F7D | 4 |
| CMD-08 | Proc_11_8_4A7190 | Text 1 | 004A7341 | 004A744D | 0 |
| CMD-09 | Proc_11_8_4A7190 | Text 1 | 004A7D4E | 004A7DAA | 1 |
| CMD-10 | Proc_11_10_4A8C20 | Text 1 | 004A8DC5 | 004A8E38 | 0 |
| CMD-11 | Proc_11_10_4A8C20 | Text 1 | 004A96D5 | 004A9731 | 3 |
| CMD-12 | Proc_11_12_4AA570 | StoredProc 4 | 004AA715 | 004AA771 | 1 |
| CMD-13 | Proc_11_13_4AAF50 | StoredProc 4 | 004AB0F5 | 004AB151 | 1 |
| CMD-14 | Proc_11_14_4AB930 | StoredProc 4 | 004ABAD5 | 004ABB31 | 1 |
| CMD-15 | Proc_11_15_4AC310 | Text 1 | 004AC4B5 | 004AC53F | 0 |

### 2.1 Stored procedures

1. CMD-01: sp_SORTEIO
2. CMD-02: sp_NovaRodada
3. CMD-05: sp_FinalizaRodada
4. CMD-06: sp_AtuInfoRodada_Config
5. CMD-07: sp_EfetivaCompraCartelas
6. CMD-12: sp_InterrompeRodada
7. CMD-13: sp_RestartaVendaRodada
8. CMD-14: sp_AtuTempoRodada

### 2.2 SQL textual recuperado

**CMD-03 — consulta de rodadas pausadas**

    Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa
    From Rodadas_Pausadas
    left join Usuarios on Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa
    Where ID_Rodada = ?

**CMD-04 — atualização de Programacao**

    UPDATE Programacao SET Situacao = ? WHERE Data = ?

**CMD-08 — próximas oito programações**

    Select Top 8 ID_Programacao,
      Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) as Dt,
      TpRodada.Descricao As TipoRodada, Cd_Rodada, Vl_Linha, Vl_Bingo,
      Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada,
      Situacao, StProgramacao.Descricao as DescSituacao
    From Programacao Prog
    left join DescTipoRodada TpRodada on TpRodada.Cd_TipoRodada = TipoRodada
    left join DescSituacaoProgramacao StProgramacao on StProgramacao.Cd_SituacaoProgramacao = Situacao
    Where Data > getDate() and Situacao <> 2
    Order BY Data

O filtro Situacao <> 2 é literal construído por __vbaStrI4; não é parâmetro ADO.

**CMD-09 — status e hora da rodada**

    Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada,
      getDate() as Dt

**CMD-10 — contagem de jogadores distintos**

    Select Count(Distinct Cd_Jogador) as Qt
    From Cartelas
    Where Not Cd_Jogador is Null

**CMD-11 — atualização do status e interrupção**

    Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ?
    Where ID_Rodada = ?

**CMD-15 — última rodada**

    Select Top 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada,
      StatusRodada, Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda
    From Rodadas Order By ID_Rodada Desc

### 2.3 Cache global do CMD-01 em Proc_11_0

AUD-951 identificou um teste de Nothing sobre o slot global 004DC138 em 0049EF75. O decompilador expressa a condicao como __vbaObjIs(004DC138, Nothing) = 0, com desvio para 0049FD0D. O caminho de resultado zero reutiliza o objeto armazenado; o caminho alternativo cria um novo ADODB.Command em 0049EF8D, grava-o no slot em 0049EFAB e configura CommandText=sp_SORTEIO em 0049F10C.

No caminho de inicializacao, var_D0 recebe o objeto e executa em 0049FC95. No caminho de reutilizacao, var_D4 recarrega o slot em 0049FD14 e executa em 004A08EB. O JMP 0049FD08 leva o caminho de inicializacao a 004A095E, portanto os dois Execute sao alternativas, nao execucoes sequenciais nem objetos distintos.

O slot 004DC140 (+0x08) e atribuido a CMD-02/sp_NovaRodada em 004A127F, confirmando a base de slots globais. AUD-952 mapeia os 15 slots associados as definicoes explicitas.

## 3. Parâmetros por comando

Os tipos/direções abaixo vêm dos 27 calls CreateParameter de AUD-946, confirmados como método _Command15 em AUD-948.

| Comando | Parâmetro | Tipo ADO | Direção | Size bruto |
|---|---|---|---|---:|
| CMD-01 | ID_Rodada | adInteger | Input | 0 |
| CMD-01 | BolaSorteada | adUnsignedTinyInt | Input | 0 |
| CMD-01 | Fl_Cancelar | adInteger | Input | 0 |
| CMD-01 | Cd_Jogada | adInteger | Output | 0 |
| CMD-01 | Qt_JogadoresParaBater | adInteger | Output | 0 |
| CMD-01 | Cartela | adVarChar | Output | 255 |
| CMD-01 | FimRodada | adInteger | Output | 0 |
| CMD-02 | Cd_Rodada | adInteger | Input | 0 |
| CMD-02 | Dt_IniSorteio | adDBTimeStamp | Input | 0 |
| CMD-03 | ID_Rodada | adInteger | Input | 4 |
| CMD-04 | Situacao | adTinyInt | Input | 0 |
| CMD-04 | Data | adDate | Input | 0 |
| CMD-05 | ID_Rodada | adInteger | Input | 4 |
| CMD-06 | Data | adDate | InputOutput | 0 |
| CMD-06 | Id_Programacao | adInteger | InputOutput | 4 |
| CMD-06 | Cd_Rodada | adInteger | InputOutput | 4 |
| CMD-07 | Cd_Jogador | adInteger | Input | 4 |
| CMD-07 | Qt | adInteger | Input | 4 |
| CMD-07 | Fl_VendaAntecipada | adInteger | Input | 4 |
| CMD-07 | Fl_ProcessandoPreReserva | adInteger | Input | 4 |
| CMD-09 | ID_Rodada | adInteger | Input | 4 |
| CMD-11 | StatusRodada | adTinyInt | Input | 0 |
| CMD-11 | Fl_Interrompida | adInteger | Input | 0 |
| CMD-11 | ID_Rodada | adInteger | Input | 4 |
| CMD-12 | ID_Rodada | adInteger | Input | 4 |
| CMD-13 | ID_Rodada | adInteger | Input | 4 |
| CMD-14 | ID_Rodada | adInteger | Input | 4 |

CMD-08, CMD-10 e CMD-15 não têm CreateParameter callsite no census.

## 4. Reconciliação com os 34 comandos DSX

O inventário DSX AUD-941 contém 34 comandos: 26 queries e 8 stored procedures. O inventário dinâmico ADO acima é uma lista distinta e não deve ser fundido automaticamente com o designer.

### 4.1 Stored procedures

| Dynamic ADO | DSX | Resultado |
|---|---|---|
| sp_NovaRodada | sp_NovaRodada | Nome exato; ADO/candidate usam Cd_Rodada e Dt_IniSorteio; DSX tem retorno + 2 placeholders, mas os rotulos serializados sao Dt_IniRodada e Dt_IniSorteio |
| sp_AtuInfoRodada_Config | sp_AtuInfoRodada_Config | Nome exato; texto DSX tem retorno + 1 placeholder, mas metadados serializados listam Data, Id_Programacao e Cd_Rodada; associacao pendente |
| sp_SORTEIO | — | Sem nome correspondente no DSX |
| sp_FinalizaRodada | — | Sem nome correspondente no DSX |
| sp_EfetivaCompraCartelas | — | Sem nome correspondente no DSX |
| sp_InterrompeRodada | — | Sem nome correspondente no DSX |
| sp_RestartaVendaRodada | — | Sem nome correspondente no DSX |
| sp_AtuTempoRodada | — | Sem nome correspondente no DSX |

Somente 2 dos 8 nomes coincidem. Os seis stored procedures DSX sem nome correspondente nesta lista dinâmica são sp_BolaSorteada, sp_IniciarVenda, sp_ProvaveisCartelas_OLD, sp_VenderCartelasPreVenda, sp_Chat e sp_AtuConfigRodadaEmVenda.

O caso sp_AtuInfoRodada_Config e uma divergencia material: o texto DSX contem retorno + 1 placeholder, enquanto os metadados serializados exibem Data, Id_Programacao e Cd_Rodada; o binder nativo cria tres parametros InputOutput. Nao declarar equivalencia ate decodificar a associacao dos tres registros aos placeholders.

### 4.2 Queries

- Correspondência textual exata: CMD-11 corresponde a qryAtuStatusRodada.
- Correspondências parciais:
  - CMD-09 é relacionada a qryVerStatusRodada, mas acrescenta a coluna getDate() as Dt.
  - CMD-10 compartilha o COUNT(DISTINCT Cd_Jogador) e o filtro de jogador não nulo com qryCartelasRodada, mas retorna somente Qt.
  - CMD-15 é relacionada a qryNRodadaAtual; a consulta dinâmica inclui Dt_IniRodada, ausente no texto DSX.
- Sem correspondente evidente no inventário DSX: CMD-03, CMD-04 e CMD-08.

Resultado textual: 1 correspondência exata, 3 parciais e 3 sem correspondente evidente. Isso não prova que os comandos sem correspondência não sejam usados pelo DataEnvironment; prova apenas que não aparecem com a mesma definição no inventário DSX recuperado.

## 5. Implicações para a reconstrução

1. A identidade dos objetos dinâmicos é ADODB.Command, confirmada pelo CLSID 00000507 e IID _Command15 em AUD-948.
2. O módulo qryBINGO.bas constrói comandos dinâmicos próprios. Não se deve assumir que cada objeto seja uma instância de um Command persistido no envJogoBingo.dsx.
3. A assinatura dinâmica de sp_AtuInfoRodada_Config exige investigação da versão do procedimento SQL e do significado dos três parâmetros InputOutput.
4. O comando CMD-11 é uma correspondência direta entre o código nativo e qryAtuStatusRodada do DSX.
5. As 23 pendências DSX permanecem abertas; este inventário esclarece o lado ADO dinâmico, mas não resolve a identidade dos demais comandos do designer.

Fontes: AUD-941, AUD-946, AUD-948, MSADO20/MSADO21 TypeLib e listing qryBINGO.bas. Nenhum binário, banco, DSR/DSX, formulário ou FRX foi alterado.
