# AUD-64 — Inventário consolidado de controles e plano de substituição nativa
Data: 2026-12-24

## Escopo e preservação
Leitura estática dos nove formulários VB6 em `_build_validation_20261224\project`. A contagem usa declarações `Begin <tipo> <nome>` nos arquivos FRM. Não houve edição de VBP/FRM/FRX, registro COM, banco ou executável original.

## Resultado consolidado
Foram contadas 266 declarações de controles nos nove formulários.

| Tipo | Quantidade | Tratamento proposto |
|---|---:|---|
| Threed.SSPanel | 31 | Substituir por VB.Frame ou PictureBox; preservar container, posição, dimensões e ordem Z. |
| Threed.SSCommand | 20 | Substituir por VB.CommandButton; mapear Caption, Enabled, Visible, ToolTipText, Default/Cancel e eventos. |
| Threed.SSCheck | 2 | Substituir por VB.CheckBox; preservar Value, Caption e eventos. |
| TDBDate6Ctl.TDBDate | 6 | TextBox + parser/validação explícita de data; preservar formato, nulos e limites. |
| TDBTime6Ctl.TDBTime | 6 | TextBox + parser/validação explícita de hora; preservar precisão e cultura. |
| TDBNumber6Ctl.TDBNumber | 15 | TextBox + parser decimal explícito; preservar escala, separador decimal, limites e moeda. |
| SSDataWidgets_B_OLEDB.SSOleDBCombo | 5 | VB.ComboBox ou controle próprio; reconstruir binding, colunas, seleção e comportamento de lista. |
| TrueOleDBGrid60.TDBGrid | 2 | Grade própria/licenciada; mapear colunas, ordenação, seleção, edição, formatação e eventos. |
| Cartela15.ctrlCartela15 | 1 | Preservar o OCX próprio e testar seu contrato COM; não é classificado como componente de terceiros não licenciado. |
| Painel.ctrlPainel | 1 | Preservar o OCX próprio e testar seu contrato COM; não é classificado como componente de terceiros não licenciado. |
| VB.* nativos | 177 | Preservar: Label 64, Image 92, PictureBox 3, TextBox 4, CommandButton 6, Frame 2, Line 2, Timer 4. |

## Distribuição por formulário
- frmConfigGeralRodada: 11 painéis, 2 comandos, 1 checkbox, 8 campos numéricos, 1 data, 1 hora, 2 combos e 10 labels.
- frmDtIniSorteio: 1 painel, 2 comandos, 1 data e 1 hora.
- frmProgramacao: 1 painel, 6 comandos, 4 datas, 4 horas, 7 campos numéricos, 2 combos, 1 grade, 17 labels e 2 linhas.
- frmSelecConfig: 1 painel, 2 comandos, 1 grade e 1 label.
- frmSorteioRandomico: 17 painéis, 8 comandos, 1 checkbox, 1 combo, 1 controle Cartela15, 1 controle Painel, 1 imagem, 1 PictureBox, 1 TextBox, 4 timers e 35 labels.
- frmFundo, frmImgBola, frmSenhaMes e frmVBGuard usam controles VB nativos na declaração analisada.

## Estratégia de reconstrução
1. Não substituir controles por simples stubs sem comportamento. Criar wrappers/classes VB6 próprias para data, hora e decimal, com testes de locale e limites.
2. Mapear eventos dos comandos e checks para os controles nativos mantendo os nomes dos controles sempre que possível, reduzindo mudanças nos handlers.
3. Converter painéis para Frame/PictureBox e validar containers, coordenadas, TabIndex, foco e pintura.
4. Tratar combos e grades como migração funcional independente: reconstruir DataSource/Recordset, colunas, seleção e operações de edição; não assumir equivalência visual como equivalência de dados.
5. Manter Cartela15 e Painel como dependências próprias, sujeitas a inspeção de interface e testes de contrato; não as remover junto com as bibliotecas de terceiros.
6. Compilar cada formulário isoladamente e depois o conjunto, em staging. Executar testes de interação e regressão antes de promover qualquer artefato.

## Limitações e estado
- A contagem é estática das declarações presentes nos nove FRM; não conta controles criados dinamicamente nem prova cobertura de todos os eventos.
- As propriedades internas dos blobs FRX ainda precisam ser decodificadas e associadas às propriedades/versões dos controles.
- Os contratos de binding das grades e combos ainda não foram reconstruídos integralmente.
- Nenhuma substituição foi aplicada; nenhum executável integral foi produzido.
- Build integral continua BLOQUEADO pelo Data Environment ausente e pelos controles de terceiros não licenciados/incompatíveis no ambiente atual.

## Próxima etapa prioritária
Decodificar os blocos OLEObjectBlob dos FRX dos formulários críticos e construir uma matriz por controle: nome, tipo, propriedades persistidas, eventos/handlers, chamadas de dados e substituto nativo. Começar por frmSorteioRandomico e frmProgramacao, que concentram a maior parte da superfície de UI.
