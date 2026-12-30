# AUD-488 — LIMITES DO INVENTARIO DE XREFS E CORRELACAO DOS METADADOS DE EVENTOS

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: b6e32c4779d102139b62fd86871887a979979421

## 1. Objetivo

Reavaliar o resultado de AUD-487 a luz do formato de exportacao Ghidra e correlacionar os inventarios locais de controles e eventos de `frmConfigGeralRodada`. O objetivo e determinar exatamente o que a ausencia de chamadas diretas permite concluir e quais dados ainda faltam para reconstruir o despacho VB6.

## 2. Fontes examinadas

Arquivos locais, somente leitura:

- `CATALOGO_CONTROLES.csv` — 277 linhas.
- `CATALOGO_EVENTOS.csv` — 105 linhas.
- `CATALOGO_PROCEDIMENTOS.csv` — 143 linhas.
- `COMPARACAO_PROCEDIMENTOS_GHIDRA.csv` — 143 linhas.
- `ghidra_function_inventory.csv` — 158 linhas.
- `ghidra_call_xrefs.csv` — 7.933 linhas.
- Script `ghidra-scripts/ExportPeosGhidra.java` — 44 linhas.

## 3. Correlacao de controles e eventos

O catalogo de controles identifica no formulario:

| Controle | Tipo declarado | Offset no catalogo |
|---|---|---:|
| `cboTipoSerie` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` | `00027375` |
| `cboTipoRodada` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` | `00027B59` |
| `cmdAtualizar` | `Threed.SSCommand` | `00027680` |
| `cmdFechar` | `Threed.SSCommand` | `000275ED` |

O catalogo de eventos do mesmo formulario registra:
- `Form_Activate`, linha 443;
- `cboTipoRodada_UnknownEvent_10`, linha 3339;
- `cmdAtualizar_UnknownEvent_9`, linha 3572;
- `cmdFechar_UnknownEvent_9`, linha 5166.

O catalogo de procedimentos e a comparacao Ghidra associam esses nomes aos enderecos `0047D770`, `0047B960`, `0047BCB0` e `0047D3E0`, respectivamente. A correspondencia de enderecos no CSV de comparacao esta marcada como verdadeira para esses procedimentos.

Nao ha evento nominal `cboTipoSerie` no catalogo de eventos, embora o controle exista no catalogo de controles. Isso indica que o conjunto de eventos extraidos nao e uma lista completa de todos os controles declarados; nao prova que o combo nao tenha eventos ou que nao seja usado.

## 4. Limite tecnico do inventario Ghidra

O script `ExportPeosGhidra.java` exporta:
1. inventario de funcoes;
2. referencias de instrucoes para as quais `ReferenceType.isCall()` e verdadeiro;
3. strings reconhecidas como dados definidos pelo Ghidra.

O script nao exporta:
- referencias de dados que nao sejam chamadas;
- tabelas de ponteiros/callbacks;
- descritores de eventos VB6;
- estruturas de metadados de formularios;
- campos de relocacao ou inicializacao de objetos;
- referencias de fluxo que o Ghidra nao tenha classificado como chamadas.

Consequentemente, os zero callers diretos observados em AUD-487 significam somente que o CSV gerado por esse script nao contem chamadas cujo destino seja exatamente a entrada do procedimento. Nao demonstram ausencia de ligacao por tabela, callback, despacho do runtime ou referencia indireta.

## 5. O que a evidencia estabelece

1. Os controles `cboTipoSerie` e `cboTipoRodada` estao declarados como instancias da classe `SSOleDBCombo` no catalogo.
2. O inventario de eventos associa nominalmente `cboTipoRodada` ao procedimento `0047B960`.
3. Os eventos de botoes e ativacao tambem estao associados aos enderecos de procedimento indicados na secao 3.
4. O inventario de xrefs usado anteriormente e incompleto para investigar ligacoes de eventos, pois filtra chamadas e nao referencias de dados/metadados.
5. Nenhuma dessas evidencias identifica o receiver de `[EBP+8]` como um dos controles; para isso e necessaria a ligacao binaria entre descriptor/control ID e parametro do procedimento.

## 6. Proxima etapa

Criar uma exportacao Ghidra estritamente estatica, sem modificar o programa analisado, para inventariar:
- referencias de dados para enderecos dos procedimentos;
- blocos de dados definidos em torno dos registros de formulario;
- referencias de leitura/escrita para os offsets catalogados;
- relocations/imports que possam apontar para tabelas de callback.

Se a estrutura de metadados nao estiver definida no projeto Ghidra, localizar os registros no arquivo PE por offsets/bytes e validar as referencias cruzadas antes de atribuir semantica. Nao executar o EXE, nao carregar OCX e nao tratar um offset do catalogo como endereco virtual sem confirmar a base.

## 7. Integridade e seguranca

- Consulta somente leitura a inventarios e script de exportacao existente.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
