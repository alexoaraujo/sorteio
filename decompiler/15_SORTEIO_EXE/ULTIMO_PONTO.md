# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 0c714a9fd0d1608da4b22845d85bc6c457230e2a.
Último commit de conteúdo antes deste marcador: 7a4119fab406647aba2e4d26d5d4c9c671a71742.
Este marcador será atualizado ao final de cada revisão solicitada. O commit do próprio marcador é consultável no histórico da branch; não tentar incluir seu próprio SHA dentro do arquivo.

## Estado verificado

- 142 VAs únicas; 88 parciais, 20 adaptadores, 13 contratos, 5 caminhos sem corpo, 16 somente rastreados; 126 abordados, 0 certificados.
- 37 módulos BAS, 8 classes, 17 suítes, 327 sites, 381 avaliações previstas, 0 executadas em VB6.
- Revisão concluída: 00485DD0 IniVarConexao, 00486EA0 DescJogada, 004872C0 DescTipoRodada, 00487650 RodadaEmPausa (recortes parciais), mais delimitadores de 004D96F0.
- [Relatório](02_CODIGO/ROTINAS/REVISAO_ROTINAS_BINGO.md), [validação](06_EQUIVALENCIA/VALIDACAO_ROTINAS_BINGO.json), [manifesto](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv).
- PE blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. 14 BSTR e cinco destinos de jump table conferidos diretamente. Sem nova desmontagem integral.
- Preservados exports, binários e Project.vbp original. Sem SQL, registro, COM real, compilação VB6 ou execução PE.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

frmVBGuard.frm:
1. 004D9B60 cmdEmail_Click — contrato e fluxo offline, sem envio.
2. 004DA2B0 Proc_17_6 — identificar nome e corpo.
3. 004DA760 SetProgrammerData.
4. 004DA8A0 ErrDetails.
5. 004DA960 cmdImprimir_Click — contrato, sem impressão real.
6. 004DA9F0 Form_Load.

Depois: resolver getters +14/+E8 de 004D96F0; mapear os dez procedimentos de basSenhaMes/frmSenhaMes sem reproduzir segredos ou contornar autenticação; resolver contratos COM Sheridan e fluxos parciais; validar compilação VB6 e equivalência diferencial com fixtures.

Critério para próxima revisão: evidências por VA, atualização do manifesto e bancada quando cabível, classificação conservadora, novo marcador com o ponto exato de retomada.
