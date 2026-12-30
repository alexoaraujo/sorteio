# AUD-478 — CORRELACAO LIMITADA ENTRE OPCOES FRX E CAMPOS SQL DA RODADA

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 5fc6408f05a9ac6e7466952a4d53e462c6ed5021

## 1. Objetivo

Confrontar a nova evidencia textual recuperada do arquivo `frmConfigGeralRodada.frx` com os literais SQL nativos identificados em `cmdAtualizar`, para avaliar se ha base suficiente para reconstruir a regra de `Fl_ValorPremioFixo`.

## 2. Evidencias independentes

### 2.1 Designer textual

O arquivo `frmConfigGeralRodada.frm` declara:

- `cboTipoRodada` como `SSDataWidgets_B_OLEDB.SSOleDBCombo`, com referencia de blob `frmConfigGeralRodada.frx:1A62`;
- `chkHabilitarPreVenda` como `Threed.SSCheck`;
- nenhum controle com nome `Fl_ValorPremioFixo`.

A leitura direta do bloco designer foi registrada na AUD-476.

### 2.2 Strings do FRX

A extracao estatica ASCII do FRX, SHA-256 `9DFFAB6026D7B33E9A2A5BF48A631B5BE5B0D10B58B2E3AAC6F5C42C38717815`, recuperou:

- `Especial (Prêmio Fixo)` em `0x1F80`;
- `Padrão` em `0x1F99`;
- `Prêmio Garantido` em `0x1FA2`;
- `Especial (Pr.Garantido)` em `0x1FB5`;
- `TipoRodada` em `0x2030` e `0x203B`;
- `Cd_PreVenda` em `0x19A0`;
- `Descricao` em `0x1A00`;
- `Habilita a Pré-Venda ?` em `0x216C`.

Essas strings mostram que o formulario serializa opcoes/rotulos de dominio associados a tipo de rodada e pre-venda. A extracao de strings nao identifica, por si so, os limites de cada objeto/registro nem decodifica os valores internos dos itens.

### 2.3 Codigo nativo

A AUD-464 identificou no mesmo handler os fragmentos SQL distintos:

- `Fl_ValorPremioFixo =` no literal em VA `00419524`, referenciado em `0047C64D`;
- `TipoRodada =` no literal em VA `00419554`, referenciado em `0047C782`.

A AUD-468 documentou que o fragmento `Fl_ValorPremioFixo` recebe um valor originado de chamada late-bound, armazenado em VARIANT, submetido a comparacao/condicional e concatenacao. A AUD-469 mostrou que o mesmo argumento imediato `0x2E` e o mesmo slot de chamada indireta `+0x37C` tambem aparecem no bloco `TipoRodada`; portanto, esses elementos nao identificam um controle especifico.

## 3. Correlacao e limite

A opcao textual `Especial (Prêmio Fixo)` e semanticamente sugestiva e pode estar relacionada ao campo SQL `Fl_ValorPremioFixo`. A coexistencia, no formulario, de opcoes `TipoRodada` e de um fragmento SQL independente `Fl_ValorPremioFixo` torna essa relacao uma hipotese razoavel para investigacao.

Mas os dados disponiveis nao demonstram o elo causal. Em particular, nao foi provado:

1. que a lista de strings extraida pertence formalmente ao blob `1A62` de `cboTipoRodada` (a extracao ASCII nao decodifica o formato FRX);
2. que o texto `Especial (Prêmio Fixo)` e o valor efetivamente retornado pelo accessor lido em `0047C63D`;
3. que a escolha dessa opcao determine o valor concatenado depois de `Fl_ValorPremioFixo =`;
4. que o campo seja booleano, ou que seu valor seja `0/1`, `True/False` ou qualquer outro literal especifico;
5. que `chkHabilitarPreVenda` tenha relacao com o campo de premio fixo.

A ordem dos fragmentos SQL e a proximidade das strings no arquivo FRX nao substituem o rastreamento do valor e da condicao nativa.

## 4. Decisao de engenharia

Manter `Fl_ValorPremioFixo` como campo legado de semantica/origem ainda nao resolvida. Nao derivar esse campo a partir de `TipoRodada`, nao inferir valor booleano e nao vincular o checkbox de pre-venda.

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. A evidencia e registrada como pista para uma proxima etapa de resolucao do contrato COM e da origem do VARIANT.

## 5. Proxima etapa prioritaria

Obter uma decodificacao confiavel do FRX (formato VB6/OLE persistido) ou metadados independentes do controle `SSOleDBCombo`, sem carregar OCX/ActiveX. Em paralelo, resolver estaticamente os membros e argumentos das chamadas late-bound em `cmdAtualizar`. Somente depois correlacionar item selecionado, valor retornado e condicao que alimenta `Fl_ValorPremioFixo`.

## 6. Limites operacionais

- Analise somente estatica de arquivos e evidencias previamente coletadas.
- Nenhum executavel iniciado.
- Nenhuma DLL, OCX ou ActiveX carregada/instanciada.
- Nenhuma alteracao de Registry ou acesso a banco/Neon.
- Nenhuma execucao de SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao nos projetos VB6/C#/Python.
- `main` intocada; sem merge, promocao, reset ou force-push.
