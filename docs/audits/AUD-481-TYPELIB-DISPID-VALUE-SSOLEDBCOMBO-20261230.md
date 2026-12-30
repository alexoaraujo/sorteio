# AUD-481 — DECODIFICACAO DA TYPELIB E CORRELACAO DISPID 0x2E COM VALUE

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 57b7c1545567cb4245e52562f15f15ced06db718

## 1. Objetivo

Decodificar estaticamente o recurso MSFT TypeLib embutido em `Sorteio/ssdw3bo.ocx` e confrontar a interface publicada pelo componente com o argumento imediato `0x2E` observado nas chamadas `__vbaLateIdCallLd` de `cmdAtualizar`.

## 2. Identidade da TypeLib

Recurso PE nomeado 5128, tipo 1, idioma 1033; offset de arquivo do payload 747080, tamanho 98176 bytes. O payload comeca por `MSFT`.

Campos do cabecalho MSFT decodificados:

- Nome da biblioteca: `SSDataWidgets_B_OLEDB`.
- LIBID: `4A4AA691-3E6F-11D2-822F-00104B9E07A1`.
- Versao: 3.0.
- LCID: 1033 (English - United States).
- SYSKIND: 1 (Win32).
- Flags: 2.
- Quantidade de TYPEINFO: 92.

A decodificacao usa o layout MSFT: cabecalho de 0x54 bytes, tabela de offsets TYPEINFO, diretorio de segmentos e registros de tipo. O ajuste de alinhamento do diretorio foi conferido contra os campos de cabecalho e tamanhos dos segmentos; a leitura inicial com deslocamento adicional de quatro bytes foi descartada.

## 3. Interfaces e coclass relevantes

TYPEINFO identificados no segmento de tipos:

| Indice | Tipo | Nome | GUID | Elementos |
|---:|---|---|---|---|
| 73 | TKIND_DISPATCH | `_DSSDBCombo` | `4A4AA698-3E6F-11D2-822F-00104B9E07A1` | 35 funcoes, 85 variaveis |
| 74 | TKIND_DISPATCH | `_DSSDBComboEvents` | `4A4AA699-3E6F-11D2-822F-00104B9E07A1` | 21 funcoes |
| 75 | TKIND_COCLASS | `SSOleDBCombo` | `4A4AA69A-3E6F-11D2-822F-00104B9E07A1` | 2 interfaces implementadas |

O catalogo do formulario ja havia identificado dois controles `SSDataWidgets_B_OLEDB.SSOleDBCombo`: `cboTipoSerie` e `cboTipoRodada`. A TypeLib confirma que o arquivo OCX contem a interface e a coclass com nomes correspondentes. Nao foi necessario carregar o OCX nem ativar COM.

## 4. Correspondencia do argumento 0x2E

Na interface `_DSSDBCombo`, a tabela de membros decodificada registra:

- Nome: `Value`.
- MEMBERID / DISPID: decimal 46.
- Hexadecimal: `0x2E`.
- Posicao na lista de membros: indice 42 (apos 35 entradas de funcao).

Nos callsites nativos do handler `cmdAtualizar`, o argumento imediato `0x2E` e preparado antes de chamadas `__vbaLateIdCallLd`. Em particular:

- `0047C63D`: chamada late-bound associada ao fragmento SQL `Fl_ValorPremioFixo =`.
- `0047C7D1`: chamada late-bound associada ao fragmento `TipoRodada =`.
- A auditoria AUD-469 ja demonstrou a repeticao do mesmo argumento `0x2E` em blocos distintos do handler.

A igualdade entre o argumento nativo `0x2E` e o MEMBERID 46 de `Value` na interface `_DSSDBCombo` e uma correspondencia objetiva e reproduzivel. Ela fornece evidencia forte de que a chamada late-bound esta solicitando a propriedade `Value` quando o receiver e uma instancia dessa interface.

## 5. Limites da conclusao

A TypeLib permite identificar o nome do membro para a interface `_DSSDBCombo`, mas ainda nao resolve por si so:

- qual objeto/controle concreto e o receiver no callsite `0047C63D`;
- se o receiver e `cboTipoRodada`, `cboTipoSerie` ou um objeto obtido por outro caminho;
- se a classe/objeto usado nesse callsite e definitivamente a coclass `SSOleDBCombo`, em vez de outra interface que reutilize MEMBERID 46;
- o valor efetivo retornado em tempo de execucao;
- a regra de negocio que transforma esse valor em `Fl_ValorPremioFixo`.

Portanto, nao se conclui ainda que a opcao `Especial (Prêmio Fixo)` seja a origem direta do campo SQL. A conclusao segura e: o argumento `0x2E` coincide com o DISPID `Value` na interface do combo SSDataWidgets; a identidade do receiver e o significado de negocio permanecem pendentes.

## 6. Proxima etapa

Correlacionar os objetos obtidos imediatamente antes de `0047C63D` com os descritores FRM/FRX dos dois combos e decodificar os metadados de invocacao (PROPERTYGET/PROPERTYPUT, tipo de retorno e flags) do membro `Value`. Depois, comparar o caminho do receiver no bloco `Fl_ValorPremioFixo` com os blocos `Vl_Cartela`, `Vl_Serie` e `TipoRodada`.

## 7. Decisao de engenharia e limites operacionais

Nenhuma alteracao funcional em VB6, C# ou Python nesta etapa. A identificacao do membro COM nao basta para reconstruir a regra de negocio ou atribuir o valor a um controle especifico.

- Somente parsing estatico dos bytes do OCX e do executavel ja inventariado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso a banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.
