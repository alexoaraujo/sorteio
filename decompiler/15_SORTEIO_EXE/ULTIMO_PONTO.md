# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 22e9842a081a62da016c735f0d1994f4b9ba7075.
Último commit de conteúdo antes deste marcador: 4f7a953505b449f48ab61df09f7cf58c430a5d27.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 49 módulos BAS, 8 classes, 24 suítes, 607 sites, 661 avaliações previstas, 0 executadas em VB6.
- ControlInfo anterior: 122 registros, 119 accessors. 306 candidatos, 305 padrão arg_8, 152 pares tardios. Revisão V2: 94 nomes candidatos (35 anteriores + 59), 58 pendentes (54 ID 8001000D e quatro 80011000).
- TDB inputs: 131 TypeInfos, 999 registros MSFT, 331 funções principais. ITDBDate/Time/Number DISPID 0 Value, Number 44h Text, Date 44h MinDate, Time 44h SelLength. ISSCommand Caption herdado de ISSButtonBase; três membros de ctrlCartela15/ctrlPainel corroborados diretamente.
- 0049E0A0 Habilitar: 22 atribuições ordenadas, quatro VT_BOOL NOT(arg_C), 18 VT_BYREF|VT_BOOL. 004BBFC0: cboProgramacao, ID 8001000D, VT_BOOL True. Enabled e SetFocus (80011000) hipóteses fortes, sem ID exato confirmado; tentativa de obter Sorteio/msvbvm60.dll retornou 404. Não confundir com HRESULT.
- IIDs 0104BAD2... e 00422B7C permanecem pendentes. _Timer.Enabled.put +5C identificado na revisão anterior; 21 valores imediatos recuperados (12 False, 9 True); 20 projeções estáticas em nove procedimentos, predicados locais recuperados; sem prova de satisfatibilidade/efeitos de chamadas. 00422B7C = D49C70ED-68CA-4721-9266-53697EED70A8, duplicado 00423FA5.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md), [TypeInfos](03_CONTRATOS/TDB_INPUT_TYPEINFOS.csv), [membros](03_CONTRATOS/TDB_INPUT_MEMBROS.csv), [pares V2](03_CONTRATOS/COM_LATEID_CORRELACAO_V2.csv), [Habilitar](03_CONTRATOS/HABILITAR_0049E0A0.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TDB_INPUTS_EXTENDER.json).
- Originais preservados. Nenhuma execução VB6/PE, COM, SQL, certificação; testes declarativos.

- Revisão de timers: [relatório](02_CODIGO/SORTEIO/REVISAO_TIMER_VALORES.md), [CSV](03_CONTRATOS/TIMER_ENABLED_VALORES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TIMER_VALORES.json). Nove procedimentos, 15 calls anteriores + seis novos. 004D0A2D excluído.

- [Revisão de fluxo](02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md), [20 sequências](03_CONTRATOS/TIMER_FLUXOS.csv), [IIDs](03_CONTRATOS/IID_PENDENTES_XREF.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TIMER_FLUXOS.json).

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Resolver produtores das condições 004B8F89/004B91C6 (ABI __vbaVarTstLt e cadeia 004A8C20/+54/+28/+34), var_2C ByRef de 0049EF10 em 004D13CF e var_148 de IniciaRodada; recuperar efeitos de chamadas, sem assumir CFG interprocedural. Refinar identidade dos IIDs 004196DC/00422B7C pelos duplicados e slots e aliases 8001000D/80011000 via runtime licenciado ou fixture isolada. Refinar TYPEDESC dos 94 pares, DSX/binders ADO e Form_Load/IniciaRodada/FinalizarRodada. Dez procedimentos sem tradução. Compilação isolada VB6 quando disponível (661 avaliações previstas). Atualizar marcador ao final.
