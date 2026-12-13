# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 180074a30a940aec42158dd03ea402e7b2266d3b.
Último commit de conteúdo antes deste marcador: 72717e6628a3018f64f798495c04fbdf94e71a4a.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (agora inventariados estruturalmente); 132 abordados, 0 certificados.
- 41 módulos BAS, 8 classes, 19 suítes, 365 sites, 419 avaliações previstas, 0 executadas em VB6.
- 004D96F0: +14 VBGlobal.App, +E8 App.LegalCopyright, duas leituras. _App.Path/EXEName, _TextBox.Text, _CommandButton.Enabled/ToolTipText confirmados com referências externas. _Form.PrintForm compatível, IID custom ainda não validado.
- Accessors +314/+30C/+304 candidatos TxtErro/TxtCondErro/cmdEmail; confirmar tabela própria.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_COM_VBGUARD.md), [inventário dos dez](00_INVENTARIO/INVENTARIO_ESTRUTURAL_SENHA.csv), [validação](06_EQUIVALENCIA/VALIDACAO_COM_VBGUARD.json), [manifesto](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv).
- Sem extração local da TypeLib instalada, compilação VB6, execução PE ou COM. Sem implementar autenticação ou segredos. Original preservado.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Resolver tabela de controles e accessors próprios de frmVBGuard: +314/+30C/+304 e prefixo _Form para +2B8, começando pelo IID D49C70ED-68CA-4721-9266-53697EED70A8 em 00422B7C. Mapear tabela VB ObjectInfo/controle e membros, não inferir apenas pelo offset. Depois contratos Sheridan, binders DSX e testes de fluxo dos formulários principais. Revisar a compilabilidade da bancada (419 avaliações previstas), preparar execução diferencial isolada quando houver ambiente VB6. Os dez módulos/procedimentos de autenticação permanecem documentados estruturalmente sem tradução; não contar como implementação. Atualizar este marcador no final de cada revisão.
