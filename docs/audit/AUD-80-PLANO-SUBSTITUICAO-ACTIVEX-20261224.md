# AUD-80 — PLANO DE SUBSTITUIÇÃO DOS CONTROLES ACTIVEX BLOQUEADORES — 2026-12-24

## Objetivo
Definir uma rota de reconstrução da interface VB6 sem depender de controles ActiveX cuja licença/design-time não foi comprovada. Este documento é especificação de migração, não implementação concluída.

## Evidência de origem
O inventário estático dos nove formulários recuperados contabiliza 266 controles:
- 177 controles nativos VB6;
- 31 `Threed.SSPanel`;
- 20 `Threed.SSCommand`;
- 2 `Threed.SSCheck`;
- 6 `TDBDate6Ctl.TDBDate`;
- 6 `TDBTime6Ctl.TDBTime`;
- 15 `TDBNumber6Ctl.TDBNumber`;
- 5 `SSDataWidgets_B_OLEDB.SSOleDBCombo`;
- 2 `TrueOleDBGrid60.TDBGrid`;
- 1 `Cartela15.ctrlCartela15`;
- 1 `Painel.ctrlPainel`.

O parser estrutural validou 104 blocos `OleObjectBlob` dos FRX: cabeçalhos válidos, offsets dentro dos arquivos e sem sobreposição. Isso valida a estrutura dos blobs, não a interpretação integral de cada propriedade.

## Bloqueios de build confirmados
- O projeto completo não carrega `envJogoBingo.dsr`: classe Data Environment não carregada.
- A instalação do VB6 existe, mas o registro do designer está incompleto.
- `ssa3d30.ocx` e `ssdw3bo.ocx` contêm indicadores internos de cópia demo/não ativada.
- Os controles Apex TDB contêm mensagens de licença inválida/máquina; não há licença válida comprovada no conjunto examinado.
- Smokes de módulo sem ActiveX e de `frmFundo` compilaram; o formulário com controles bloqueadores não gerou EXE funcional.

## Matriz de substituição proposta

| Controle legado | Substituição candidata | Contrato que precisa ser preservado |
|---|---|---|
| SSPanel | Frame/PictureBox + layout próprio | borda, caption, alinhamento, enabled/visible, ordem de tabulação |
| SSCommand | CommandButton nativo | click, estado, foco, teclas aceleradoras, dimensões |
| SSCheck | CheckBox nativo | Boolean/Variant, Null se aplicável, eventos |
| TDBDate | TextBox + parser/validador de data | formato exibido, locale, vazio/Null, limites e eventos |
| TDBTime | TextBox + parser/validador de hora | formato, precisão, vazio/Null, validação |
| TDBNumber | TextBox + parser decimal tipado | escala, precisão, separador decimal, negativo, vazio/Null |
| SSOleDBCombo | ComboBox + camada de binding tabular | chave estável, colunas exibidas, seleção, navegação e estado vazio |
| TDBGrid | grid próprio/licenciado | colunas, ordenação, seleção, edição, validação e atualização |
| Cartela15 | preservar controle próprio enquanto proveniência/licença forem verificadas | desenho e interação da cartela |
| Painel | preservar controle próprio enquanto proveniência/licença forem verificadas | desenho, estados e eventos do painel |

## Contratos já recuperados que devem orientar a implementação
1. `frmProgramacao`: campos e parâmetros de programação, defaults de data/hora, persistência de preferências e atualização por intervalo. A operação de substituir o intervalo deve ser transacional na nova camada.
2. `cboProgramacao`: fonte é uma consulta tabular com até oito programações futuras; a chave é `ID_Programacao`, distinta de `Cd_Rodada`. O texto de data/hora é somente apresentação.
3. A seleção mantém pares tipados de programação atual/próxima; limpar seleção deve limpar os identificadores correspondentes.
4. Durante venda/rodada ativa, o fluxo legado bloqueia reprogramação; a substituição deve preservar o bloqueio.
5. O grid de programação contém campos de inconsistência, modalidade, valores e flags de venda; a reconstrução não pode reduzir o grid a uma lista textual.

## Plano de implementação incremental
- Fase A — extrair para cada controle suas propriedades persistidas do FRM/FRX e eventos/call sites do código.
- Fase B — criar wrappers próprios com interfaces de domínio independentes da UI.
- Fase C — substituir um formulário por vez em branch de trabalho, sem tocar no executável original.
- Fase D — executar testes de contrato para seleção/chaves, locale, Null/Empty, edição, navegação por teclado, foco, resize e persistência.
- Fase E — compilar o projeto isolado e comparar fluxos com fixtures sintéticas.
- Fase F — somente após todos os formulários e contratos passarem, considerar build candidato para homologação.

## Critérios de aceite
- Nenhum controle substituto depende de OCX demo ou de licença não comprovada.
- Não há perda de IDs, tipos, precisão numérica, estados vazios ou eventos.
- Todos os formulários abrem, salvam e navegam em ambiente isolado.
- Testes de regressão de fluxo passam; logs registram diferenças.
- O executável original e os bancos originais permanecem intocados.

## Estado
**Especificação concluída; implementação pendente.** A reconstrução do projeto completo continua bloqueada até substituir os controles não licenciados e resolver o designer Data Environment por procedimento oficial em ambiente isolado. Nenhum registro, instalador ou ActiveX foi alterado nesta etapa.
