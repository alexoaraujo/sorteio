# Revisão dos formulários auxiliares — 13/12/2026

PE original blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Listings: frmDtIniSorteio.frm blob 29c3c3d2ad6cb814c78fa66e99b30f2b71964bda; frmSelecConfig.frm eee9f96f856e15dc0fd37fb130cdf14cb441c23c; frmConfigGeralRodada.frm e6e84ec231d1133e0a1a15da219cd245cbe30600. Os nomes de eventos foram correlacionados com strings dos handlers; rótulos originais do manifesto permanecem para rastreabilidade. Recortes para testes isolados, não fontes integrais. Não executar persistência ou controles reais.

## 0047A0D0 — cmdCancelar_Click
0047A145 escreve Boolean True em +34, 0047A15B chama accessor +2B4; handler usa 004D89D0. Helper DtIniCancelar apenas grava flag.

## 0047A420 — cmdOK_Click
0047A495 grava False em +34; 0047A4AB chama +2B4. Efeitos de fechamento e handler ainda não reproduzidos; helper DtIniConfirmar.

## 0047A770 — Form_Load
0047A800 ConfiguraFormSQL; rtcGetPresentDate 0047A819, pushes 0047A823/0047A828 compõem Double 120, rtcDateAdd("s") 0047A833. __vbaDateVar 0047A83D. O mesmo Date é passado a DISPID 0 em receptores +308 (0047A8AA/0047A8BC) e +300 (0047A91C/0047A92E). 0047A947 limpa +34. O helper recebe o valor presente como fixture, sem consultar relógio nem COM. Os bytes dos dois imediatos foram conferidos no PE.

## 0047ABD0 — registro de variáveis
0047AC21 nome Fl_Cancelar, 0047AC4E offset +34, 0047AC51 VT_BOOL ByRef 400B, rtcArray 0047AC7C, escrita global 004DC038 em 0047AC90. Catálogo estático, não referência real.

## 00487CB0 — cmdCancelar_Click
Pergunta "Sair sem escolher a Configuração ?" em 00487D6E, MsgBox 00487D9A, resposta 6 em 00487DA2. Apenas ramo afirmativo escreve True em +34 (00487DE1) e chama +2B4 (00487DF7). Não executa fechamento no modelo.

## 004880B0 — cmdConfirmar_Click
00488125 limpa +34 antes das leituras. Campos Data (00488132), Cd_Rodada (00488229), ID_Programacao (00488321) lidos por cadeia late-bound. Conversões e escritas: Date em +38 (004881E8/004881F1), I2 em +40 (004882DF/004882E8), I4 em +44 (004883D7/004883E0). Helper mantém ordem de conversões e efeitos parciais, mas não modela falhas de getters intercalados nem fechamento.

## 004886E0 — Form_Load
00488770 configura formulário; rtcGetPresentDate 00488789, string "23:59:59" 0048878F e slot +724 004887C1. 004887F6 chama slot +68 de rsGrid (+48), resultado Long zero (00488837) provoca aviso "Não há programação definida." (00488897) e atribui False a DISPID 8001000D no accessor +30C (0048892A/0048893C). Não deduzir um filtro de limite final da presença do texto: o corpo Abre_rsGrid abaixo não usa segundo argumento para construir a consulta no trecho visto.

## 00488BC0 — Abre_rsGrid
Configura slots F0/4C/5C com 3/1/4 (00488D45, 00488DA4, 00488DFD). Em 00488E7B testa Date inicial contra zero (VT_EMPTY); ramo verdadeiro usa "Select Top 0 * From Programacao" (00488E8F); outro ramo concatena "Select * From Programacao Where Data >= " + fSQL(data inicial) + " Order By Data" (00488F42..00488FB6). Não há limite superior nessa montagem. Open +A0 em 004890B1, setter de conexão +2C em 0048913F. Fonte isolada expõe somente decisão e tupla de cursor; SQL e ligação da grade não executados.

## 004894B0 — registro de variáveis
Cinco pares: rsGrid +48 4009; Fl_Cancelou +34 400B; Dt +38 4007; Cd_Rodada +40 4002; ID_Programacao +44 4003. rtcArray 00489702, escrita em 004DC038 00489733. Os seis descritores (incluindo Fl_Cancelar do outro formulário) foram verificados diretamente no PE por BSTR, displacement/imediato de offset e VARTYPE. Ver FORMULARIOS_AUX_VARIAVEIS.csv. O registro de objeto usa temporário/cast; catálogo não reproduz aliases.

## 0047B960 — cboTipoRodada_KeyPress
VT_BOOL True 0047B9D2/0047B9D9, DISPID 15 0047BA03, accessor +37C 0047BA0E, setter 0047BA20. Contrato apenas, sem mutação de KeyAscii observada no caminho normal.

## 0047BCB0 — cmdAtualizar_Click
0047BD73/0047BDEC setters False de DISPID 8001000D em +36C/+368; 0047BE2D chama +708. Em seguida montagem de UPDATE Rodada_Config: Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, Fl_ValorPremioFixo, TipoRodada, Fl_HabilitarPreVenda, Dt_ProxTurno (0047BE66..0047CACF). O ramo IsNull em 0047C921/0047C949 usa literal Null; alternativo formata data/hora. Após operação externa, mensagem de atualização 0047CCBB/0047CCF0. Dois getters de outro objeto global +700 e +708 (0047CD6B, 0047CE05), teste em 0047CE4C..0047CE69: somente primeiro Word não zero e segundo zero chega à pergunta de alteração da configuração da rodada em venda. Resposta 6 em 0047CEF5 condiciona chamada +714 em outro receptor (0047CF81); não confundir com o slot homônimo deste formulário. Depois +708 local, setters True em +36C/+368 (0047D046/0047D0BF) e DISPID 80011000 em +368. Helper apenas predicados; não implementa UPDATE, efeitos financeiros ou alteração da rodada em venda.

## 0047D3E0 — cmdFechar_Click
Global 004DCB20 criado se Nothing, Me AddRef 0047D497, chamada +10 em 0047D4AD. Compatível com VBGlobal.Unload; nome ainda candidato. Contrato somente.

## 0047D770 — Form_Activate
0047D800 ConfiguraFormSQL, 0047D82E chama +708 com Word zero. Objeto via global 004DC064 e DISPID 558; getter +DC e eventual +80, chamada DISPID 4AC em 0047D9BA. Dois getters +34 e +50 (0047D9E0, 0047DA37), quando ambos Words não zero, dois Beeps e mensagem de configuração inexistente (0047DA78..0047DB2C). Ramo normal lê campos e usa formato #0.00 para seis valores monetários, #0 para Qt_BolaMaxima e Qt_CartJogador. TipoSerie comparado em 0047EC96/0047EFCE, rótulos 12000 cartelas e 24000 cartelas; não inferir valores sem decodificar constantes e tipos dos controles. Fl_HabilitarPreVenda e Dt_ProxTurno também lidos (0047F269, 0047F3DA), IsNull 0047F489. Helper limitado a predicado e formato Currency já convertido; setters e handlers incompletos.

## 0047FC00 — HabilitaControles
O handler contém nome HabilitaControles (004803F8). Oito pares de accessors: 2FC/32C, 300/334, 304/33C, 308/344, 30C/34C, 310/354, 314/35C, 318/364. Primeiro receptor recebe Word via slot +94, segundo recebe Variant 400B por DISPID 8001000D, ambos derivados do Boolean ByRef arg_C. Chamadas primeiros/segundos 0047FC64/0047FD26, 0047FD57/0047FE19, 0047FE4A/0047FF0C, 0047FF3D/0047FFFF, 00480030/004800F2, 00480123/004801E5, 00480216/004802D8, 00480309/004803CB. Catálogo mantém ordem e valor sem alterar controles.

## 00480660 — txtVl_Acumulado_KeyPress
004806D2..004806DF passa arg_C ByRef ao slot +714. Nome no handler 0048072D. Contrato, corpo do slot não resolvido.

## 004809A0 — txtVl_Bingo_KeyPress
00480A12..00480A1F passa arg_C ByRef ao mesmo slot +714. Nome 00480A6D. Contrato.

## 00480CE0 — txtVl_Cartela_KeyPress
00480D52 carrega BSTR ".", rtcAnsiValueBstr, compara Word em 00480D60; quando igual, 00480D6C carrega BSTR "," e 00480D7A escreve Word convertido. Ambas strings confirmadas diretamente no PE (004193D0/004193C8). Helper reproduz substituição de ponto por vírgula, sem handler.

## 00481000 — txtVl_Linha_KeyPress
00481072..0048107F passa arg_C ByRef ao slot +714. Nome 004810CD. Contrato.

## 00481340 — txtVl_Serie_KeyPress
004813B2..004813BF passa arg_C ByRef ao slot +714. Nome 0048140D. Contrato.

## 00481680 — txtVl_SuperBingo_KeyPress
004816F2..004816FF passa arg_C ByRef ao slot +714. Nome 0048174D. Contrato.

## 004819C0 — registro vazio
00481A0D BSTR "Empty", VARTYPE 8 em 00481A14; rtcArray 00481A3C, global 004DC038 00481A50. Array de um texto, não VT_EMPTY. Helper somente array, sem escrever global.

## Limites
14 recortes parciais e 7 contratos de slot nesta revisão (5 delegações KeyAscii, 1 setter combo e 1 fechamento). Nenhum procedimento certificado integralmente. Os três módulos analíticos não substituem os exports, não executam banco, não reproduzem handlers completos e não resolvem identidade COM. A validação dos seis descritores e constantes indicadas foi binária; demais evidências acima são dos listings. Compilação VB6 não realizada.


## Validação e atualização do manifesto

[VALIDACAO_FORMULARIOS_AUX.json](../../06_EQUIVALENCIA/VALIDACAO_FORMULARIOS_AUX.json) registra 142 VAs únicas, 21 referências alteradas com endereço presente na fonte e relatório, nenhuma referência VBP ausente e todos os pins dos testes adicionais correspondentes. [basEquivFormulariosAux.bas](../../06_EQUIVALENCIA/basEquivFormulariosAux.bas) acrescenta 28 avaliações previstas, incluindo a mudança de dia ao somar 120 segundos, efeito parcial de conversão I2 inválida, predicados e catálogos. O manifesto agora registra 79 parciais, 20 adaptadores, cinco caminhos sem corpo, 13 contratos e 25 rastreados. Não houve compilação VB6, execução do PE, SQL ou COM real. O teste de formatação Currency é de regressão do helper, não um oráculo independente da implementação nativa.
