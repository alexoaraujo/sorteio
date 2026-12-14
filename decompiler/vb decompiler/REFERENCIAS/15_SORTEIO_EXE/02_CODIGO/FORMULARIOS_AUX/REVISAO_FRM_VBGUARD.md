# Revisão frmVBGuard — seis procedimentos

Base 7cfc4f0a55448374ee80aecf3d7f18b79ba2335e. Listing decompiler/02_CODIGO_RECUPERADO/frmVBGuard.frm blob 38554154dc710dffdeb9489585ce55276a343ea4. PE main Sorteio/Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, image base 00400000. Leitura de 16 BSTRs e 11 recortes de seis bytes do PE, não desmontagem integral.

## 004D9B60 cmdEmail_Click
Global 004DCB20 getter +14 (004D9C6F), getter +58 (004D9C99), UpperCase 004D9CB8 e sufixo 004233F0 em 004D9CCF. Accessors +314/+30C e getters +A0 (004D9D44/8F); corpo concatenado com CRLF duplo, título de condições e CRLF duplo (004D9DBF..004D9E2C). Destinatário usa +38 com prefixo SMTP: em 004D9EB0, nome +34 em 004D9EDF. Conversão UDT Unicode/ANSI 004D9F19, MAPISendMail 004D9F24, teste retorno zero 004D9F63/65. Somente zero alcança mensagem de sucesso 004D9FE4; não confundir retorno MAPI não zero com exceção VB. Handler distinto em 004DA022, Err slots +1C/+2C, Str(I4) 004DA0C8, mensagem 004DA13B. Modelo assunto, corpo, predicado e texto do erro; não envia e-mail, não monta UDT real nem reproduz ANSI/handler. Não inferir identidade do getter +58.

## 004DA2B0 Proc_17_6 (nome original ainda desconhecido; candidato RegistroErro)
String(78,"-") em 004DA311/314; FreeFile 004DA356. Global +14, getter +50 em 004DA3B4, concatena "\Erros.txt" 004DA3D5. FileOpen 004DA408 (imediato modo 8 em 004DA406, sem validar semântica do runtime). PrintFile detalhe 004DA461 e vazio 004DA488, Trim do texto de condições 004DA4CC, só quando não vazio imprime texto original 004DA566 e vazio 004DA58C. Argumento BSTR por referência impresso 004DA5AC, separador 004DA5BF, FileClose 004DA5C9. Modelo de caminho e ordem de payloads, não escrita física, codificação, modo de abertura ou fechamento em exceção.

## 004DA760 SetProgrammerData
arg_C usado por __vbaVarIndexLoad (004DA7C4 índice I2 zero; 004DA81F índice I2 um); conversões BSTR, gravações +34 (004DA7E4) e +38 (004DA83F). Ordem preservada: falha no índice 1 pode deixar +34 modificado. Nome e endereço usados no email; sem prevalidar limites, não reproduz semântica completa de conversão de Variant/object.

## 004DA8A0 ErrDetails
Export Property Let, não Get. accessor +314 em 004DA8DD, arg_C desreferenciado 004DA8F3, setter +A4 em 004DA8F9. Compatível com Text de TxtErro pelo designer e leitura posterior +A0; identidade do receptor ainda candidata. Modelo atribuição String ByRef em memória, sem HRESULT.

## 004DA960 cmdImprimir_Click
Me+2B8 em 004DA9A3, teste HRESULT 004DA9AD e __vbaHresultCheckObj 004DA9BB. Compatível com PrintForm, não resolvido por TypeLib nesta etapa. Apenas contrato_slot, nenhuma impressão ou chamada COM.

## 004DA9F0 Form_Load
GetPrivateProfileInt("MAIL","MAPI",-1,"WIN.INI") em 004DAA74; compara resultado exatamente com 1 em 004DAAAE, setter +8C em 004DAABC no receptor +304. Compara +38 com BSTR vazio (sem Trim) em 004DAAEC; se vazio força False no mesmo setter 004DAB17 e escreve texto de aviso via +174 em 004DAB5A. Modelo registra valor inicial, final e se emite aviso, sem consultar INI ou controles. Enabled/ToolTipText candidatos, nomes não confirmados por TypeLib.

## Limites
Cinco parciais e um contrato_slot, nenhum certificado. A suite usa strings sintéticas e não executa MAPI, arquivos de log, impressão, COM ou sistema operacional. 23 verificações previstas, não executadas. O getter +14/+E8 de 004D96F0 segue pendente; não confundir slots em receptores diferentes. Nomes originais do manifesto preservados.
