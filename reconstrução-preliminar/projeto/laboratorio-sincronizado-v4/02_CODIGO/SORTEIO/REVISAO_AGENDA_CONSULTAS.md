# Revisão prioritária — agenda, encerramento da janela e consultas ADO

## Escopo e proveniência

Sorteio.exe: blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49 (main). Os listings originais de frmSorteioRandomico e qryBINGO permanecem preservados. [39 janelas de bytes](../../05_TESTES/PE_EVENTOS_PROGRAMACAO_REVISAO.csv) foram relidas do PE. Janela de oito bytes não significa comprimento de instrução. Os adaptadores são recortes de caminho normal, não substitutos dos formulários.

## 004B6F90 — Form_Unload

+36 não zero (004B7005/004B700B) aciona Beep e MsgBox (estilo 0x124 = YesNo + Question + DefaultButton2). Se resposta = 7 (vbNo, 004B70E2), arg_C recebe Word -1 em 004B712C e salta a 004B74AD, sem executar a limpeza. Nas demais respostas nesse ramo, chama Me.+724 com Variant Boolean False em 004B7158, distinto do Missing em cmdCancelar_Click. Se +36 = 0, não solicita confirmação nem chama +724. Depois há duas chamadas VBGlobal.+10 (candidatas a Unload) sobre os globais 004DC110 e 004DC16C; não atribuir nomes dos formulários sem verificar metadata. Em seguida desabilita os timers +2FC, +308 e +30C (004B735F, 004B73E1, 004B7463). Não há quarta desabilitação explícita nesse trecho.

## 004CFD50 — VerRodadaJogoValido

Consulta StatusRodada pelo ID e desconecta Recordset (004D0196). Após ler o campo, __vbaI4Var em 004D033C e MOV em 004D0345 gravam +7C (Long). Aceita exclusivamente os estados 10 e 11 (004D036E/004D0377). Fora da faixa, dois Beeps e MsgBox; 004D0447 grava Boolean False. O retorno do caminho normal é Variant VT_BOOL em 004D0475, movido para arg_10 em 004D0714–004D072B. O adaptador recebe valor já lido; não reproduz a consulta, os diálogos ou handler. Atribuição +7C é feita antes do teste de validade.

## 004D5EC0 — ProxSorteio

Copia +44 para Date local; 004D5F47 chama sp_AtuInfoRodada_Config com Date local, +60 e +66 por referência (os três copybacks ADO já verificados). Em 004D5F62/68 copia Date de volta a +44; 004D5F7C e 004D5F90 copiam +66 para +64 e +60 para +5C. 004D5F9A chama rsAcompProgramacao; devolve referência em +68. 004D602F atribui o objeto ao receptor tardio +3A0/DISPID 0x3F1. 004D60DC atribui Bookmark do Recordset a DISPID 9; 004D615D atribui ID_Programacao a DISPID 0x2E. 004D6173–004D6216 converte a data local via Trim e compara com BSTR vazio (00418F58, confirmado no PE). Retorno Boolean via arg_C (004D64A7), equivalente no caminho normal ao teste de texto não vazio, não ao teste de Date numérico diferente de zero. O runtime e locale precisam ser validados.

## 004D6DA0 — ProximaProgramacao

A entrada Date local vem do global de relógio 004DC284, não de +44. Chama o mesmo binder em 004D6E29, guarda a data em +44 e rsAcompProgramacao em +68. 004D6F18 lê EOF; 004D6F62 desvia se True. Sem EOF, atribui Bookmark (004D7002), ID_Programacao (DISPID 0x2E, 004D7176), lê Cd_Rodada para +66 (004D72FD) e ID_Programacao para +60 (004D7482). GET DISPID -517 (004D74AA/004D74CE) retorna texto convertido em Date, armazenado em +44 (004D74F3). Legenda contém "Próx " + Format(dd/mm) + " - " + Format(hh:mm:ss) (004D7664). Com EOF, zera DISPID 0x2E e +66/+60/+44 (004D7753, 004D776C, 004D777C, 004D77A4), legenda apenas "Próx " (004D77E2). Não modifica +5C/+64 no recorte após EOF. O nome cboProgramacao para receptor +3A0 é fortemente corroborado por evento CloseUp, KeyPress e designer SSOleDBCombo, mas nomes dos DISPIDs específicos ainda não confirmados pela TypeLib.

Fonte dos quatro recortes: [basAgendaEstadoRecuperado.bas](basAgendaEstadoRecuperado.bas).

## 004B4F50 — refinamento dos slots +50/+54

Em 004B5002, o receptor é Me (arg_8), não Command nem DataEnvironment. Slot +50 devolve BSTR em var_24. 004B5325–004B5402 concatena esse texto, " (", Major, ".", Minor, ".", Revision, ")" (as três conversões são __vbaStrI2). Slot +54 recebe a string em 004B5412. No designer o título é "Sorteio Virtual Randômico"; a interpretação Caption get/put é forte, mas ainda candidata (não uma interface externa confirmada). IID 0104BAD2-9AB4-4207-9093-899F473E8B02 aparece em dois offsets brutos do PE, 0x196DC e 0x2C0A1; não encontrado em ssa3d30.ocx, ssdw3bo.ocx, ctrlCartela15.ocx, ctrlPainel.ocx, gtdate32.ocx, SSLstBar.ocx ou MSDERUN.DLL (busca dos 16 bytes little-endian). Isso não prova que nenhuma TypeLib externa o contenha; reforça a hipótese de interface interna de formulário.

## 004D1D50 — gate de email

004D29A0 passa DISPID 0x2F, GET tardio em 004D29C1 sobre o acessor Me.+3AC (004D29AB), convertido a Long (004D29CB), depois a predicado de não zero. O único SSCheck declarado no designer é chkEnviarEmail. A associação é forte pela finalidade do INSERT em Rodada_EmailGanhador, mas ainda não está confirmada a correspondência accessor/controle e DISPID/método por TypeLib. Não renomear como Value confirmado. Nenhum email ou SQL executado.

## Binders de consulta

[basBindersConsultaRecuperados.bas](../ADO/basBindersConsultaRecuperados.bas) utiliza mocks injetados, contratos de SQL e metadados de cache existentes. A fábrica e os nomes dos adaptadores não são fontes originais. Erros propagados, sem emular Resume do VBGuard. Não usar com conexões reais.

| VA | Nome | Criação / reuso | Retorno normal |
|---|---|---|---|
| 004A1DE0 | Dt_Servidor | Open 004A211A; Requery 004A2196 | Date de Dt_Atual (004A233A) |
| 004A25E0 | rsPausa | Open 004A2C9D; parâmetro ID_Rodada Variant atualizado em 004A2E43; Requery 004A2EB4 | Clone(-1) 004A2F20 e cast 004A2F73 |
| 004A7190 | rsAcompProgramacao | Open 004A7801; Requery 004A787E | própria referência em +54, AddRef 004A78DD |
| 004A7BA0 | VerStatusRodada | Open 004A82B6; ID atualizado 004A8475; Requery 004A84E6 | Date ByRef 004A869B; Long StatusRodada (Null -> -1) |
| 004A8C20 | rsQtJogadorRodada | Open 004A91B2; Requery 004A922E | própria referência em +64, AddRef 004A928B |
| 004AC310 | rsInfoRodadaAtual | Open 004AC8C3; Requery 004AC940 | própria referência em +7C, AddRef 004AC99F |

As cinco consultas baseadas em Command e Dt_Servidor configuram ActiveConnection, CursorLocation, CursorType, LockType antes de Open. Open recebe Source (Command ou SQL string), ActiveConnection Missing, e três argumentos enum -1. Requery usa -1. A assinatura Clone(-1) decorre da chamada +13C de Recordset20 com um argumento enum e ponteiro de retorno; o cast ao final não é uma segunda consulta. A identidade dos retornos é importante para o compartilhamento de cursor/Bookmark. Os handlers, comportamento de falha parcial de cache e testes COM em runtime não foram reproduzidos integralmente.
