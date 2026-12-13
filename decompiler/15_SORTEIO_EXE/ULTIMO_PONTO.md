# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 4dc85c511035fed7a7a58be66070f0d61503315f.
Último commit de conteúdo antes deste marcador: 41bcd74cc8ee03014cc5981a2905ad2d4654f7db.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 44 módulos BAS, 8 classes, 21 suítes, 505 sites, 559 avaliações previstas, 0 executadas em VB6.
- ControlInfo integral: 43 frmProgramacao (00411308), 69 frmSorteioRandomico (00415230), 10 frmVBGuard (0040E7F8); 122 registros, 119 accessors por formulário, três sentinelas.
- 306 callsite candidates, 305 padrão léxico arg_8; 152 pares tardios, 35 nomes candidatos únicos, 117 sem nome único. Não equivale a análise integral de fluxo de dados.
- _Timer IID 0042050C (33AD4F29-6699-11CF-B70C-00AA0060D393), +5C Enabled.put associado a 15 chamadas selecionadas; não validar valores por mera posição.
- DISPID 8001000D: 54 atribuições; hipótese de propriedade do extender Enabled, mas ID público 8001300D difere. Sem nome definitivo. IID 0104BAD2-9AB4-4207-9093-899F473E8B02 localizado em 004196DC/0042C0A1, interface pendente. Papel de 00422B7C pendente.
- TrueDB ITrueDBGridCtrl 183 registros raw e campos (55 funcs, 128 vars). Sheridan cruzado com catálogos existentes; não nova extração Sheridan.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md), [ControlInfo](03_CONTRATOS/OBJECTINFO_CONTROLES_COMPLETO.csv), [calls](03_CONTRATOS/ACCESSORS_CALLS_COMPLETO.csv), [pares](03_CONTRATOS/COM_LATEID_CORRELACAO.csv), [TrueDB](03_CONTRATOS/TRUE_DB_GRID_MEMBROS_DECODE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_CONTROLINFO_COMPLETO.json).
- Originais preservados. Sem VB6, PE, SQL, COM real ou certificação; testes de mapa declarativos.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Resolver 0049E0A0 (Proc_10_17) e 004BBFA0/004BBFC0 (IniciaRodada), identificação de DISPID 8001000D por metadados internos do runtime/controle, sem confundir com HRESULT nem ID público 8001300D. Prosseguir pelo catálogo de interfaces dos TDBDate6/TDBTime6/TDBNumber6 e cadeia tardia 00000000 (primeira chamada selecionada 00494E79), 80011000 e 600300xx; resolver 117 pares restantes com receptor e assinatura, identificar 0104BAD2... e 00422B7C. Expandir chamadas diretas dos timers e validar ordem/valores de Enabled por fluxo de dados. Depois DSX, binders ADO e corpos de Form_Load/IniciaRodada/FinalizarRodada, revisão de tipos/ByRef e compilação isolada VB6 quando disponível (559 avaliações previstas). Dez procedimentos de autenticação permanecem inventariados estruturalmente sem tradução. Atualizar este marcador ao final de cada revisão.
