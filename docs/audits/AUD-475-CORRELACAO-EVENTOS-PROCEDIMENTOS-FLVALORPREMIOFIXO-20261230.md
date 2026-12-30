# AUD-475 — CORRELACAO DE EVENTOS E PROCEDIMENTOS DE frmConfigGeralRodada

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 73c763ea64a3f5c36748d1bed77b151844232fcb

## 1. Objetivo

Cruzar os inventarios recuperados de controles, eventos e procedimentos de `frmConfigGeralRodada`, verificando se ha evento ou procedimento declarado com nome associado a `Fl_ValorPremioFixo`.

## 2. Fontes locais examinadas

- `PEOS_SORTEIO/CATALOGO_CONTROLES.csv` — 277 linhas incluindo cabecalho.
- `PEOS_SORTEIO/CATALOGO_EVENTOS.csv` — 105 linhas incluindo cabecalho.
- `PEOS_SORTEIO/CATALOGO_PROCEDIMENTOS.csv` — 143 linhas incluindo cabecalho.

Os blocos relativos a `frmConfigGeralRodada.frm` foram lidos diretamente no dispositivo de auditoria.

## 3. Eventos catalogados

O bloco de `CATALOGO_EVENTOS.csv` para `frmConfigGeralRodada.frm` apresenta:

- `Form_Activate` (linha 443 do arquivo fonte catalogado);
- `txtVl_Linha_UnknownEvent_11`;
- `txtVl_Serie_UnknownEvent_11`;
- `cboTipoRodada_UnknownEvent_10`;
- `cmdAtualizar_UnknownEvent_9`;
- `cmdFechar_UnknownEvent_9`;
- `txtVl_Cartela_UnknownEvent_11`;
- `txtVl_Bingo_UnknownEvent_11`;
- `txtVl_Acumulado_UnknownEvent_11`;
- `txtVl_SuperBingo_UnknownEvent_11`;
- `Proc_2_10_47FC00`;
- `Proc_2_11_4819C0`.

Nao ha entrada de evento com nome `Fl_ValorPremioFixo` nem handler explicitamente associado a esse nome.

## 4. Procedimentos catalogados

O bloco correspondente em `CATALOGO_PROCEDIMENTOS.csv` confirma os mesmos procedimentos e enderecos principais:

- `Form_Activate` — `0047D770`;
- `cboTipoRodada_UnknownEvent_10` — `0047B960`;
- `cmdAtualizar_UnknownEvent_9` — `0047BCB0`;
- `cmdFechar_UnknownEvent_9` — `0047D3E0`;
- handlers dos campos de valores identificados;
- `Proc_2_10_47FC00` e `Proc_2_11_4819C0`.

O catalogo nao declara procedimento denominado `Fl_ValorPremioFixo`.

## 5. Correlacao entre as fontes

Com AUD-474, ha tres inventarios recuperados convergentes:

1. O catalogo de controles nao lista controle `Fl_ValorPremioFixo`.
2. O catalogo de eventos nao lista evento/handler com esse nome.
3. O catalogo de procedimentos nao lista procedimento com esse nome.

Em paralelo, AUD-464 documenta o literal SQL `Fl_ValorPremioFixo =` em `00419524` e sua referencia em `cmdAtualizar` em `0047C64D`.

Essa convergencia sustenta que o nome do campo SQL nao e, nos artefatos recuperados, o nome de um controle ou procedimento do formulario. Ela nao revela qual propriedade, accessor, valor interno ou outro controle fornece o valor concatenado.

## 6. Conclusoes e limites

1. Nao foi encontrado controle, evento ou procedimento explicitamente nomeado `Fl_ValorPremioFixo` nos tres catalogos examinados.
2. O codigo nativo continua contendo o literal SQL desse campo.
3. A ausencia nominal nao prova que o valor nao seja obtido por binding, propriedade de outro objeto, estado interno ou chamada COM tardia.
4. Nao se atribui o campo a `chkHabilitarPreVenda` nem a qualquer outro controle; proximidade funcional ou textual nao e evidencia suficiente.
5. Nao ha fundamento para adicionar controle, handler, propriedade ou regra de negocio homonima ao projeto VB6 reconstruido.

## 7. Impacto nos projetos reconstruidos

Nenhuma alteracao funcional em VB6, C# ou Python. Preservar o inventario conhecido e a lacuna de proveniencia do valor.

## 8. Seguranca e validacao

- Analise estatica dos catalogos e artefatos existentes; executavel nao iniciado.
- Nenhuma DLL, OCX ou ActiveX carregada.
- Nenhum acesso a banco de producao ou alteracao de Registry.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.

## 9. Proxima etapa

A proxima investigacao deve concentrar-se na estrutura do descriptor/metadata VB6 e na correlacao entre registros de controles e os objetos temporarios usados nos callsites de `cmdAtualizar`. Se nao houver mapeamento direto verificavel, documentar a lacuna sem atribuir semantica.
