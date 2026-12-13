# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 7cdaf0335a9d4dbca3625306b84755e41ce8e2c0.
Último commit de conteúdo antes deste marcador: c537e1c068329349588ec79e970249d41db5d2ab.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 43 módulos BAS, 8 classes, 20 suítes, 389 sites, 443 avaliações previstas, 0 executadas em VB6.
- ObjectInfo frmVBGuard 0040E73C, OptionalObjectInfo 0040E774, 10 ControlInfo em 0040E7F8; +304 cmdEmail, +30C TxtCondErro, +314 TxtErro identificados. +2B8 PrintForm associação estática forte, não ABI dinâmica.
- 00422BAC C27D95D3-A34C-4A9F-BF58-E7F5076D0FDA é IID padrão, não 00422B7C D49C70ED-68CA-4721-9266-53697EED70A8 (papel exato pendente).
- Sheridan: +3AC chkEnviarEmail, +3A0 cboProgramacao; frmProgramacao +38C grd True OLE DBGrid, 5 DISPIDs da TypeLib direta. 15 registros de controle e 13 chamadas tardias selecionadas.
- Auditoria estrutural de 49 fontes baseline, 24 novos sites, oito comentários ASCII normalizados. Sem compilação VB6, runtime, PE, SQL, COM ou impressão.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_OBJECTINFO_COM.md), [ControlInfo](03_CONTRATOS/OBJECTINFO_CONTROLES.csv), [DISPIDs](03_CONTRATOS/COM_DISPIDS_CONTROLES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_OBJECTINFO_COM.json), [manifesto](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv).

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Expandir a decodificação ControlInfo de frmProgramacao (00411288 / 00411308, 43 registros) e frmSorteioRandomico (004151B0 / 00415230, 69 registros), correlacionar TODOS os accessors usados nos timers e fluxos Form_Load/IniciaRodada/FinalizarRodada por receptor e DISPID. Começar pelo slot +3A0 do cboProgramacao, DISPID 8001000D no helper 004BBFC0 (ainda sem interface), e pelas chamadas grd +38C; identificar também o papel de 00422B7C e IID 0104BAD2... sem inferir identidade apenas pelo offset. Expandir TypeLib TrueDB e Sheridan, distinguir propriedades/métodos e flags de Invoke. Depois DSX/binders e revisão de tipos/ByRef da bancada, compilação real VB6 em VM isolada quando disponível (443 avaliações previstas). Os dez procedimentos de autenticação permanecem inventariados estruturalmente sem tradução. Atualizar marcador ao final.
