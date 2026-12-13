# Revisão prioritária — eventos visuais, agenda, venda e binders auxiliares

Proveniência: Sorteio.exe, main, blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; frmSorteioRandomico.frm blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840; qryBINGO.bas blob 9611d8c76bc6657c6c6f2aab93a6e7615ff6b147. [119 janelas PE](../../05_TESTES/PE_EVENTOS_VISUAIS_BINDERS.csv) associadas a labels dos listings. As janelas não são comprimentos de instruções nem uma segunda decodificação independente. A VA candidata 004BCF98 não consta como label e foi excluída. Exports e executável preservados.

## 004B1690 — cmdDt_Click
- 004B1753: put DISPID 8001000D, VT_BOOL False, receptor +408 (nome não confirmado).
- 004B176C–004B177F: permite alterar somente se +36=0 ou +38<>0. Se bloqueado, salta a 004B1E61, sem mensagem neste trecho.
- 004B179B/004B17B1: lê texto do combo +3A0, DISPID -517; converte a Date e compara com +44 (004B17D9). Só segue se diferente (004B182C).
- 004B1884 grava +44; 004B18B9 chama slot +7C0 com endereço de retorno Word; depois formata Próx + dd/mm - hh:mm:ss para +31C.
- No comando já criado em Form_Load, +A4, atualiza primeiro ID_Rodada com Long de +70 em 004B1BB2, depois Dt_IniSorteio com Date de +44 em 004B1D5E, Execute 004B1E01. Não confundir ordem dos Value com a ordem dos parâmetros SQL.

## 004B3B00 — cmdProgramacao_Click
- Mesmo gate de +36/+38 em 004B3B7B/004B3B86; bloqueio exibe aviso de venda em andamento (004B438A–004B4410).
- 004B3B93 chama rsAcompProgramacao, preserva referência em +68; atribui objeto em DISPID 3F1 e ID de +5C em 2E (004B3C16/004B3C7F).
- 004B3CF9 testa Trim(texto) contra vazio. Não vazio: Date em +44 (004B3D83); vazio: copia relógio 004DC284 (004B3DB3/004B3DBC).
- 004B3DD6 chama +7C0; legenda no mesmo formato. Comando +A4: ID_Rodada Value 004B40CF, Dt_IniSorteio Value 004B427B, Execute 004B431E. O adaptador isola os argumentos, não grava banco nem executa o slot.

## 004BCDF0 — LimpaTela
- 15 setters de Caption vazio: accessors +324,+334,+394,+390,+304,+340,+348,+350,+368,+360,+358,+384,+37C,+380,+36C, todos com método +54 e IID apontado por 00419F6C.
- +328/slot +5C recebe BSTR 00421028 e índice 0; +330 retorna controles indexados 1..4 que recebem BSTR vazio. +390/+6C recebe 0; +390/+7C e +8C recebem bits Single 42F00000 (120) e 437F0000 (255); +304/+6C recebe 0 e +EC recebe 2. Nomes destas propriedades ainda não validados.
- 004BDD2F: Me+39C, DISPID 60030009, Bilhete.Inicializa, argc=0. 004BDDA9/004BDDF3/004BDE3D: Me+3D0, DISPID 68030002/1/0, CorSorteada/CorUltimaSorteada/CorNaoSorteada = FFFFFF/FFFFFF/C0C0C0. 004BDE58: Painel.ZeraPainel, DISPID 60030006.
- Os métodos próprios foram correlacionados novamente com [TypeLib Cartela](../../../02_CODIGO_RECUPERADO/COM/ctrlCartela15.typelib.md), [TypeLib Painel](../../../02_CODIGO_RECUPERADO/COM/ctrlPainel.typelib.md) e TYPELIB_MEMBROS_META.csv; a identificação já existia na revisão dos OCXs. O avanço aqui é o recorte executável em mocks, não uma nova extração TypeLib.

## 004BF5E0 — VerValoresVenda
- 004BF644 chama +770; em seguida usa objeto global 004DC064, ainda sem todos os DISPIDs resolvidos.
- Lê Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado e Vl_SuperBingo, com prefixo R$ e máscara #0.00; accessors +340,+348,+350,+368,+360, respectivamente.
- Qt_BolaMaxima -> +358. CartelaInicial, CartelaFinal, QtCartelas, QtJogadores -> +37C,+380,+384,+36C; StrZero largura 5 em 004C095B, 004C0B35, 004C0D0F e 004C0EE9.
- Adaptadores só de formatação. Não recuperar a consulta inteira a partir dos nomes das colunas.

## 004CE2B0 — AchaJogoRodadaAtual
- Testes BOF e EOF combinados por AND em 004CE663, com desvio 004CE6A7. Se ambos True, dois Beeps, mensagem "Não existem Jogos Cadastrados ou Jogos já realizados para a Rodada !" e retorno Variant Boolean False (004CFA63).
- Lê Cd_Jogada e chama 004A9530 em 004CE92D com ID por referência, flag False e código convertido para Integer. Outro bloco compara Cd_Jogada com 255 (004CED98); significado do código e todas as condições de escolha ainda não comprovados.
- 004CF553 grava Cd_Jogada convertido para Long em Me+7C. O retorno normal True está em 004CFA37; há caminho com legenda "Sem Jogo" (004CF9BC). Não confundir essa legenda com o retorno False de consulta vazia.
- Adaptador cobre gate e atribuição, não o fluxo de escolha/alteração de estado no banco.

## 004D38A0 — MostraBilheteMaisAvancado
- 004D394F testa Trim(BSTR) contra vazio; 004D396E salta se vazio, sem Inicializa.
- 004D3987/004D39BE: Mid(texto,7,Len(texto)-10). 004D3A13/004D3A1D: Right(texto,10) convertido para Integer.
- Loop 1..15 (004D3A44), extrai pares sucessivos de dois caracteres, aplica StrZero largura 2 (004D3AE1), grava BSTR no array (004D3B37), incrementa posição por 2.
- 004D3BF0 extrai Mid(texto,1,5); 004D3C99 chama Bilhete.NumerosCartela (DISPID 6003000D) com três argumentos. Array local indexado de 0..15, posição zero não preenchida no loop; validar ABI/ByRef com OCX isolado antes de integrar.
- O adaptador retorna os três valores de exibição. A máscara não é interpretada como regra de pagamento.

## 004D4230 — AchaQtJogadoresBaterLinhaBingo
- Status +7C=10 e contador +9C>=4: lê QtJogadoresLinha e converte a Integer em global 004DC0A0 (004D4588).
- Status +7C=11 e contador +9C>=14: lê QtJogadoresBingo e converte a Integer em global 004DC0A2 (004D4A28).
- Se valor >0, atualiza Caption de +310 com contagem e sufixo correspondente (004D4626 / 004D4AC6); caso contrário chama slot +1C8 (004D46B9 / 004D4B59), não atribuir Caption vazio nesse caso. Nenhuma contagem ou consulta real executada.
- São gates de consulta/exibição, não prova de regra de premiação. Sem consulta não modificar globais no adaptador.

## 004D64C0 — VerHorarioSorteio
- 004D651B lê servidor, 004D6536 chama +7C0 com retorno Word; NOT do retorno e DateDiff("n",data servidor,+44) são combinados com comparação envolvendo Integer 20 (004D65A4/004D65CE). A ordem dos pushes indica candidato 20 > diferença; não certificar direção do runtime sem confirmação independente.
- Se predicado combinado passa, chama +730 (004D6626), lê novamente data do servidor em 004D666F, repete DateDiff e comparação em 004D66E6. Ramo em 004D6824 atualiza Rodada_Config.Dt_ProxTurno (via fSQL). Ramo alternativo atualiza legenda e chama binder de Programacao com Situacao=5 em 004D6B09.
- Adaptador só calcula DateDiff em minutos; não reproduz as transições de persistência ou a condição completa. Falta validar ordem de operandos da comparação e identificar slots internos.

## 004A3230 — binder UPDATE Programacao
Cache +34, CommandType 1. Append Situacao (16,1,0, VT_I2), Data (7,1,0, VT_DATE) em 004A352E/004A36B4. Reuso: Data (004A39AC) antes de Situacao (004A3B4D). Execute 004A37C3/004A3BEA, ramos exclusivos.

## 004A5D70 — binder sp_EfetivaCompraCartelas
Cache +40, CommandType 4. Quatro adInteger Input, size 4; Cd_Jogador I4, Qt I2, ambos flags BOOL na criação (004A6349/004A64E3). Reuso: Cd_Jogador (004A6842), Qt (004A69EF), Fl_VendaAntecipada (004A6BC1) e Fl_ProcessandoPreReserva (004A6DAA). Os dois últimos passam por rtcImmediateIf com -1/0 VT_I2 (004A6B89/004A6D72), diferente da criação. Execute 004A6655/004A6E5E. 004A715F copia Variant de retorno a arg_8: o recorte não reconstrói o conteúdo desse Variant ou o handler. Não confundir contexto sp_CompraCartelas com CommandText. Fonte de teste com mocks, não usar para compra real.

## 004A9530 — binder UPDATE Rodadas
Cache +68, CommandType 1. Append StatusRodada (16,1,0,I2), Fl_Interrompida (3,1,0,BOOL), ID_Rodada (3,1,4,I4); Prepared True. Reuso 004A9E87, 004AA028, 004AA1D3 na mesma ordem; Execute 004A9CA4/004AA270. Status não é constante; argumento ByRef é lido. Nenhum SQL real executado.

Fontes: [basEventosVisuaisRecuperados.bas](basEventosVisuaisRecuperados.bas) e [basBindersAuxiliaresRecuperados.bas](../ADO/basBindersAuxiliaresRecuperados.bas). Os oito métodos de formulário e o binder de compra permanecem parciais, enquanto os dois UPDATEs têm adaptadores de caminho normal. Não são fontes originais nem equivalência funcional certificada. Handlers, mocks COM executáveis, testes de precisão/locale, integração com VBP e TypeLib Sheridan completa ainda pendentes.
