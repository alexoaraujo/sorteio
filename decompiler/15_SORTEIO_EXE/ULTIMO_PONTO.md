# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 7cfc4f0a55448374ee80aecf3d7f18b79ba2335e.
Último commit de conteúdo antes deste marcador: 607e03d94f1b9baee1d8aeca3a8f1413a8fb4e0e.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 somente rastreados; 132 abordados, 0 certificados.
- 39 módulos BAS, 8 classes, 18 suítes, 350 sites, 404 avaliações previstas, 0 executadas em VB6.
- Revisão frmVBGuard: 004D9B60 cmdEmail_Click, 004DA2B0 Proc_17_6 (registro de erro, nome candidato), 004DA760 SetProgrammerData, 004DA8A0 ErrDetails Property Let, 004DA960 cmdImprimir_Click (contrato), 004DA9F0 Form_Load.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_FRM_VBGUARD.md), [validação](06_EQUIVALENCIA/VALIDACAO_FRM_VBGUARD.json), [manifesto](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv).
- PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49: 16 BSTR e 11 recortes de bytes verificados. Sem desmontagem integral.
- Exports, binários e Project.vbp original preservados. Sem MAPI, impressora, gravação de log, SQL, COM real, execução PE ou compilação VB6.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

004D96F0 modVBGuard: resolver getters +14/+E8 por TypeLib/receptor; depois confirmar identidade dos slots +314/+30C/+304, +A0/+A4, +8C/+174 e +2B8 de frmVBGuard. Não confundir offsets de receptores diferentes.

Em paralelo, inventário estrutural das 10 entradas restantes de basSenhaMes/frmSenhaMes, sem extrair segredos, fabricar chaves ou contornar autenticação; preservar nomes, assinaturas, interfaces e dependências de forma segura.

Entradas ainda rastreadas:
- basSenhaMes.bas | 00489B40 | Proc_8_0_489B40
- basSenhaMes.bas | 0048D1E0 | Proc_8_1_48D1E0
- basSenhaMes.bas | 0048D730 | Proc_8_2_48D730
- basSenhaMes.bas | 0048DDD0 | Proc_8_3_48DDD0
- basSenhaMes.bas | 0048F4B0 | Proc_8_4_48F4B0
- basSenhaMes.bas | 0048F850 | Proc_8_5_48F850
- basSenhaMes.bas | 0048FEA0 | Proc_8_6_48FEA0
- frmSenhaMes.frm | 004902C0 | cmdOK_Click
- frmSenhaMes.frm | 00490700 | Form_Load
- frmSenhaMes.frm | 00490AB0 | Proc_9_2_490AB0

Depois: contratos COM Sheridan, binders DSX e fluxos principais, compilação VB6 e testes diferenciais com fixtures. Atualizar manifesto e bancada apenas conforme evidência, registrar limitações e atualizar este marcador no final.
