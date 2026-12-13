# AchaJogoRodadaAtual — fluxo, predicados e VBGuard

Base 139c1efeeb0ae7a95bc8660e790bc85759474712; PE original Sorteio/Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, 909312 bytes, ImageBase 00400000. Leitura direta de PE sem execucao; 89 desvios relativos dos mapas B5 conferidos byte a byte e destinos presentes como labels; 61 instrucoes/recortes criticos (algumas coincidem com os desvios) e oito BSTRs com prefixo de comprimento verificados. CSV de desvios nao constitui CFG completo: faltam arestas de fallthrough, excecao e retomada indireta, sem prova de viabilidade.

## 255 e retorno
004CEC85 literal BSTR 0041D8F0 = Cd_Jogada; Field.Value 004CED38; 004CED79 payload 255, 004CED83 marcador interno 8002h (nao tratar como VARTYPE Automation publico), 004CED98 __vbaVarTstEq, JZ 004CEDD8 -> 004CF023 quando zero. Caminho nao zero: Beeps 004CEDE5/004CEDF2, leitura de Descricao (004CEE94, BSTR 00421D3C), Left(...,10) e lblStatus.Caption (004CEF34 +334, 004CEF99 _Label +54), DoEvents 004CF018; JMP 004CF01E -> 004CFA5C, retorno Boolean False. Codigo 255 sem significado de negocio comprovado; Null/coercao do helper nao certificados.

## Sem Jogo
004CF6A5/AC/B3 = NOT(BOF AND EOF) do rsqryBuscaCadJogada (0583 e 04E1 sao receptores distintos); JZ 004CF6EC -> 004CF995 se resultado zero. 004CF9A5 Me+334 = lblStatus (ObjectInfo); 004CF9BC literal 00421D54 = Sem Jogo; 004CF9D0 _Label +54 Caption.put. Converge em 004CFA1A, limpa alias, define VT_BOOL True em 004CFA37/41. O caminho nao vazio tambem converge apos 004CF990. Nao identificar Sem Jogo com retorno False. 004CF932 literal vazio, aplicado a lblQtArmado (+310). 004CFD44 RET 0Ch confirma tres DWORDs de argumentos fisicos (Me, ponteiro ID, ponteiro retorno); nao prova visibilidade da declaracao.

## Binder manual
004CE901 zera Word local; 004CE90E I2Var(Cd_Jogada), 004CE914 guarda Word; 004CE91B/91F/926 empilham ID ByRef, Word zero ByRef e Word codigo ByRef; 004CE92D rel32 -> 004A9530. Binder le [EBP+08/+0C/+10] nos sites 004A97D6/9958/9AE6 e 004A9E32/9FD3/AA180; PARAMETROS_ADO.csv confirma StatusRodada adTinyInt(16)/I2 inicial, Fl_Interrompida adInteger(3)/Boolean inicial, ID_Rodada adInteger(3)/I4 inicial, todos Input. Nao confundir binder com DSX 046F, cujo SQL semelhante nao prova chamada. Helper offline representa argumentos logicos, nao executa persistencia nem simula coercao do provider.

## VBGuard
004CFAB6 -> 004D89D0, strings frmSorteioRandomico / AchaJogoRodadaAtual verificadas. 3 -> 004CFB0D (Err.Number via +1C 004CFB93, Err.Raise +44 004CFBFD); 4 -> 004CFC71, PUSH -2/ __vbaResume 004CFC7A; 5 -> 004CFC82, PUSH -1/ __vbaResume 004CFC8B; outro -> 004CFC91 (__vbaExitProc). Todos convergem estruturalmente ou transferem controle pelo runtime; nao simular retomada efetiva. Reusar DespachoVBGuard como metadata; nao alterar handler original.

## Limites
Projecoes offline com dados sinteticos, somente Integer normal na comparacao 255; 16 novas assercoes declarativas. Nenhum teste VB6, PE, SQL ou COM executado. Sem nova chamada DSX: 32 sites/11 comandos, 23 pendentes. Cobertura funcional preservada. Nenhuma credencial extraida ou publicada.
