# AUD-476 — INSPECAO DIRETA DO BLOCO DESIGNER frmConfigGeralRodada.frm

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 35bb89459ede032f3e1d42e7e473218cd971aecc

## 1. Objetivo

Confirmar diretamente no bloco designer do arquivo `frmConfigGeralRodada.frm` quais controles foram declarados, distinguindo controles visuais declarados de campos SQL e de propriedades internas de controles ActiveX.

## 2. Fonte e escopo

Arquivo local:

`D:\\PROJETO-AUDITORIA\\novo-projeto\\decompiler-original\\Loto\\Sorteio\\frmConfigGeralRodada.frm`

Leitura direta do arquivo: 7.075 linhas totais. Foi examinado integralmente o bloco designer inicial, linhas 1 a 432, que termina com os dois `End` de fechamento do formulario/container. A partir da linha seguinte comeca `Attribute VB_Name` e o codigo de `Form_Activate`.

O arquivo declara o formulario `frmConfigGeralRodada`, um `SSPanel` raiz e os controles abaixo. Os objetos ActiveX sao apenas inventariados; nao foram carregados nem instanciados nesta auditoria.

## 3. Controles explicitamente declarados

### Controles de valores e quantidades

- `txtVl_Cartela` — `TDBNumber6Ctl.TDBNumber`
- `txtVl_Serie` — `TDBNumber6Ctl.TDBNumber`
- `txtVl_Linha` — `TDBNumber6Ctl.TDBNumber`
- `txtVl_Bingo` — `TDBNumber6Ctl.TDBNumber`
- `txtVl_Acumulado` — `TDBNumber6Ctl.TDBNumber`
- `txtVl_SuperBingo` — `TDBNumber6Ctl.TDBNumber`
- `txtQt_BolaMaxima` — `TDBNumber6Ctl.TDBNumber`
- `txtQt_CartJogador` — `TDBNumber6Ctl.TDBNumber`

### Combos

- `cboTipoSerie` — `SSDataWidgets_B_OLEDB.SSOleDBCombo`
- `cboTipoRodada` — `SSDataWidgets_B_OLEDB.SSOleDBCombo`

### Comandos, checkbox e data/hora

- `cmdFechar` — `Threed.SSCommand`
- `cmdAtualizar` — `Threed.SSCommand`
- `chkHabilitarPreVenda` — `Threed.SSCheck`
- `txtHr_ProxTurno` — `TDBTime6Ctl.TDBTime`
- `txtDt_ProxTurno` — `TDBDate6Ctl.TDBDate`

O designer tambem declara paineis `SSPanel1`, `pnlVlCartela`, `pnlVlSerie`, `pnlVlLinha`, `pnlVlBingo`, `pnlVlAcumulado`, `pnlVlSuperBingo`, `pnlQtBolaMaxima`, `pnlTipoSerie`, `pnlQt_CartJogador` e `SSPanel2`, alem dos labels associados.

## 4. Resultado da busca nominal

No bloco designer completo examinado, nao existe declaracao:

- de controle chamado `Fl_ValorPremioFixo`;
- de label chamado `lblFl_ValorPremioFixo`;
- de outro controle com nome explicitamente equivalente ao campo SQL `Fl_ValorPremioFixo`.

O unico checkbox declarado nesse formulario e `chkHabilitarPreVenda`. O fato de ser checkbox nao demonstra qualquer relacao com `Fl_ValorPremioFixo`; nenhuma associacao e feita neste relatorio.

## 5. Metadados e blobs do designer

O bloco inclui referencias `OleObjectBlob` para o arquivo companheiro `frmConfigGeralRodada.frx`, incluindo blobs dos painéis, combos, controles numericos, comandos, checkbox e campos de data/hora. A existencia desses blobs comprova que parte das propriedades serializadas dos controles esta armazenada fora do texto `.frm`.

Nao foi feita interpretacao binaria dos blobs `.frx` nesta etapa. Portanto, este relatorio nao afirma que todos os valores/propriedades internos dos controles ActiveX foram recuperados, nem que os blobs nao possam conter dados adicionais. Tambem nao atribui semantica COM aos offsets `OleObjectBlob`.

## 6. Correlacao com auditorias anteriores

- AUD-464: o literal SQL `Fl_ValorPremioFixo =` existe no codigo nativo de `cmdAtualizar`.
- AUD-474: o catalogo de controles nao lista controle com esse nome.
- AUD-475: os catalogos de eventos e procedimentos tambem nao listam declaracao com esse nome.
- AUD-476: a inspecao direta do bloco designer original/decompilado confirma que nao ha controle visual explicitamente declarado com esse nome.

A conclusao e mais forte que a simples ausencia em um catalogo: o proprio bloco designer textual recuperado foi examinado. Ainda assim, a ausencia de controle homonimo nao identifica a fonte do valor usado na concatenacao SQL.

## 7. Impacto nos projetos reconstruidos

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. Nao criar controle homonimo nem mapear `chkHabilitarPreVenda` para o campo SQL sem prova adicional. Os controles ActiveX permanecem documentados como dependencias legadas, sem instanciacao.

## 8. Seguranca e validacao

- Inspecao estatica de arquivo de texto e referencias de blob.
- Nenhum executavel iniciado.
- Nenhuma DLL, OCX ou ActiveX carregada/instanciada.
- Nenhuma alteracao de Registry ou acesso a banco de producao.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.

## 9. Proxima etapa

Inspecionar estaticamente a estrutura binaria do arquivo `frmConfigGeralRodada.frx` e os registros de controle serializados, se houver parser/documentacao segura. Correlacionar apenas propriedades efetivamente decodificadas com os acessos tardios do handler. Nao inferir que o checkbox de pre-venda alimenta o campo de premio fixo.
