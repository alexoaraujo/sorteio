# Propriedades públicas, agenda e projeções visuais

Base 47993cc44c0dff5e567ce4575ddc0c7ddfb22b4e. PE original blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; listing frmSorteioRandomico.frm blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840. Leitura estática, sem execução de original, SQL ou COM.

## PubVarDesc e FuncTypeDesc
ObjectInfo+0Ch -> PrivateObj; count WORD +10h; array +20h; entradas null ignoradas. PubVarDesc +0 nome, +12h vOff, +14h offset no objeto, +18h tipo interno (03 Boolean, 06 Integer, 08 Long, 0C Date). Cruzados 9 registros não nulos com 18 thunks de FORM_METHODLINKS_V2.csv por formulário, offset e slot Get/Let. Tipos coerentes com largura do helper. Referência estrutural: https://sandsprite.com/vbdec/VB6_FileFormat_Spec.html. Cinco formulários ancorados: os dois anteriores mais frmDtIniSorteio, frmSelecConfig e frmSenhaMes. Outros cinco objetos ainda têm base candidata. 4 FuncTypeDesc públicos corroborados por ProcNamesArray e vOff (bit baixo limpo); manter argSize/flags brutos, não decodificar protótipos sem parse de type stream. DataEnvironment_Initialize com descritor 004798D0 vOff=001Ch é evento e não serve de âncora da MethodLinkTable. Ver CSV de propriedades e descritores. As declarações UDT são lógicas, não layout de objetos nem autenticação reconstruída.

## Slots e agenda
+730 -> 004B2140 cmdPause_Click: 004B21B5 grava -1 no campo +6C; 004B2213 DISPID 8001000D em cmdPause (+3B0) recebe VT_BOOL False; 004B227A cmdPlay (+3B4) recebe True; 004B22C4 legenda lblProxSorteio = "Próx", 004B2344 método +1C8 (sem novo nome). Chamado por tmrHora_Timer, FinalizarRodada, VerHorarioSorteio. Não confirmar alias Enabled sem runtime.
+770 -> 004C1220 CalcValores: 004BF644 chama antes da leitura de venda; tipo Me+78=2 chama +784 (004C4800 CalcValoresPadraoSemIR) em ambos os resultados de comparação 004C12ED; tipos 3/4 chamam +794 (004CA3A0 CalcValoresPremioGarantidoSemIR) em ambos os resultados de 004C1352; demais tipos não chamam cálculo. Os nomes dos destinos vêm do manifesto, não do thunk. Ver oito arestas.
004D64C0: 004D6536 chama ProxSorteio; NOT do retorno Word -> VT_BOOL; 004D659E DateDiff("n", data servidor, Me+44), 004D65CE VarCmpGt com constante 20; 004D65D9 VarOr, 004D65E0 BoolVarNull. Se resultado zero 004D6610 salta a 004D688F (legenda e binder). Se não zero, 004D6626 cmdPause_Click, nova data servidor 004D666F, segundo DateDiff 004D66C1, VarTstGt 004D66E6 com 20. Zero -> 004D688A -> 004D6B0E; não zero -> UPDATE e mesmo ponto de saída. Não há chamada 004A3230 no ramo de ajuste direto. A comparação semântica DateDiff >20 continua candidata (ABI interna não verificada); modelo recebe resultados Boolean canônicos, não simula Null/erro. 
004D6824 Connection15.Execute +40: IID em 00418F44 = 00000515-0000-0010-8000-00AA006D2EA4, layout ADO https://sources.debian.org/src/wine/10.0~repack-6/include/msado15_backcompat.idl. Global 004DC0A8, criação 004D672F, receptor var_118; SQL prefix 004D67FA, fragmento fSQL 004D67D1 recebe Me+44. Sem WHERE no texto observado; não inferir escopo real, triggers ou resultado. 
004D6B09: sp_AtualizaSituacaoProgramacao 004A3230; Date ByRef Me+44, Integer ByRef 5; RET 8. CommandText UPDATE Programacao SET Situacao = ? WHERE Data = ? (004A341D), cache global 004DC138+34. Criar parâmetros na ordem Situacao (ADO 16, Input 1, Size 0, Variant VT_I2) em 004A352E e Data (ADO 7, Input 1, Size 0, VT_DATE) em 004A36B4; Append 004A35A0/004A3726; Execute 004A37C3. Reuso atualiza Data 004A39AC antes de Situacao 004A3B4D e Execute 004A3BEA. Sem copyback dos inputs. Adaptador AtualizaSituacaoProgramacaoMock já existente, mantido; novo recorte projeta argumentos da chamada de horário.

## UI
LimpaTela: 19 setters +54 com BSTR vazio 00418F58 (comprimento 0), incluindo quatro elementos de lblBolasRecentes; catálogo conserva chamadas individuais e nome do controle, sem inventar índices ou declarar todos os efeitos completos. Demais slots de imagem, geometria e formatação pendentes; LimpaControlesProprios permanece recorte de UI. VerValoresVenda: 10 setters finais de Caption, campos e formatação em CSV; cinco moedas, Qt_BolaMaxima conversão, quatro StrZero; não confundir com setters auxiliares nem executar cálculos/SQL reais.

## Integração
67 verificações novas, declarativas e sintéticas; não executadas em VB6. 142 VAs e classificações preservadas, oito evidências atualizadas. Cobertura por arquivo mantém denominadores e ganha referências de metadados, inclusive frmSenhaMes (continua sem tradução de procedimentos). Nenhum percentual de certificação aumentado. ABI, 58 aliases, DSX e dez corpos pendentes.

## Evidências anteriores
```csv
"SORTEIO","004B2140","cmdPause_Click","parcial","02_CODIGO/SORTEIO/REVISAO_CICLO_METADADOS.md","02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas"
"SORTEIO","004B7C50","tmrHora_Timer","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas"
"SORTEIO","004BCDF0","LimpaTela","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"SORTEIO","004BF5E0","VerValoresVenda","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"SORTEIO","004C1220","CalcValores","parcial","02_CODIGO/SORTEIO/PROCEDIMENTOS_RECONSTRUCAO.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004D1D50","FinalizarRodada","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basFinalizaRodadaClienteRecuperado.bas"
"SORTEIO","004D64C0","VerHorarioSorteio","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md","02_CODIGO/SORTEIO/basEventosVisuaisRecuperados.bas"
"ADO","004A3230","sp_AtualizaSituacaoProgramacao","adaptador_caminho_normal","02_CODIGO/SORTEIO/REVISAO_EVENTOS_VISUAIS_BINDERS.md","02_CODIGO/ADO/basBindersAuxiliaresRecuperados.bas"
```
