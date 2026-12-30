# AUD-474 — CORRELACAO DO INVENTARIO DE CONTROLES DE frmConfigGeralRodada COM Fl_ValorPremioFixo

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 3317340e163b8670cf3917fcc5cda8d2369c4745

## 1. Objetivo

Verificar se o inventario de controles recuperados para `frmConfigGeralRodada` contem um controle explicitamente nomeado `Fl_ValorPremioFixo`, distinguindo esse resultado da evidencia de que o literal SQL existe no handler `cmdAtualizar`.

## 2. Fonte examinada

Arquivo local de auditoria:

`D:\\PROJETO-AUDITORIA\\AUDITORIA\\PEOS_SORTEIO\\CATALOGO_CONTROLES.csv`

O arquivo contem 277 linhas, incluindo cabecalho. Foram examinadas as linhas do bloco `frmConfigGeralRodada.frm`, que comeca na linha 3 e termina na linha 429 do arquivo de origem catalogado.

O catalogo registra, entre outros, os seguintes controles:

- `frmConfigGeralRodada` (VB.Form);
- `txtVl_Cartela`, `txtVl_Serie`, `txtVl_Linha`, `txtVl_Bingo`, `txtVl_Acumulado`, `txtVl_SuperBingo`;
- `txtQt_BolaMaxima` e `txtQt_CartJogador`;
- `cboTipoSerie` e `cboTipoRodada`;
- `cmdFechar` e `cmdAtualizar`;
- `chkHabilitarPreVenda`;
- `txtHr_ProxTurno` e `txtDt_ProxTurno`.

Nenhuma entrada do bloco catalogado tem `NomeControle=Fl_ValorPremioFixo`.

## 3. Correlacao com evidencia binaria anterior

AUD-464 documentou o literal SQL `Fl_ValorPremioFixo =` em `00419524`, referenciado no handler `cmdAtualizar` em `0047C64D`.

AUD-466 e AUD-467 documentaram o inventario de procedimentos e os campos explicitamente observados em `Form_Activate`. O nome `Fl_ValorPremioFixo` nao foi identificado como controle no bloco recuperado de `Form_Activate`.

A nova verificacao adiciona uma segunda fonte de evidencia negativa, agora pelo catalogo de controles recuperados do arquivo `.frm`. Ela nao altera o fato positivo de que o literal SQL esta presente no codigo nativo.

## 4. Conclusoes e limites

1. O inventario recuperado de controles de `frmConfigGeralRodada` nao contem controle nomeado `Fl_ValorPremioFixo`.
2. O handler nativo `cmdAtualizar` contem um literal SQL com esse nome de campo, conforme AUD-464.
3. As duas observacoes nao sao contraditorias: um campo persistido no SQL nao precisa ter um controle visual de mesmo nome.
4. A ausencia no catalogo nao prova que o campo nao seja alimentado por outro controle, propriedade, estado interno, valor default ou accessor COM.
5. Nao ha base para criar um CheckBox, TextBox ou outro controle VB6 chamado `Fl_ValorPremioFixo`, nem para atribuir a ele um valor default.
6. A origem semantica do valor concatenado no SQL permanece indeterminada.

## 5. Impacto nos projetos reconstruidos

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. O inventario VB6 deve continuar limitado aos controles comprovados. A camada de persistencia nao deve receber um valor presumido para `Fl_ValorPremioFixo`.

## 6. Seguranca e validacao

- Analise de artefatos estaticos e catalogo local; o executavel nao foi iniciado.
- Nenhuma DLL, OCX ou ActiveX foi carregada.
- Nenhuma alteracao de Registry ou acesso a banco de producao.
- Nenhum build ou teste foi executado.
- `main` permanece intocada; sem merge, promocao, reset ou force-push.

## 7. Proxima etapa

Cruzar o bloco completo de `frmConfigGeralRodada` em `CATALOGO_EVENTOS.csv` e `CATALOGO_PROCEDIMENTOS.csv` com as referencias nativas do handler, procurando somente correspondencias nominais e estruturais reproduziveis. Se nao houver correspondencia, manter a lacuna e nao inventar controle ou regra.
