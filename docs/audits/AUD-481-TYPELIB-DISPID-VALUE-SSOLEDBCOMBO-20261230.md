# AUD-481 — DECODIFICACAO DA TYPELIB E INVENTARIO DO DISPID VALUE

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: a69a68d7b1671632503213f8eeaae18487e1a6da

## 1. Objetivo

Decodificar estaticamente o recurso MSFT TypeLib embutido em `Sorteio/ssdw3bo.ocx` e comparar seus metadados com os argumentos e chamadas late-bound observados em `cmdAtualizar`, sem atribuir semantica a um argumento apenas por coincidencia numerica.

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

A decodificacao usa o layout MSFT: cabecalho de 0x54 bytes, tabela de offsets TYPEINFO, diretorio de segmentos e registros de tipo. O diretorio inicia imediatamente apos a tabela de offsets, sem campo adicional neste recurso, pois a flag HELPDLLFLAG nao esta ativa. A leitura inicial com deslocamento adicional de quatro bytes foi descartada.

## 3. Interfaces e coclass relevantes

TYPEINFO identificados no segmento de tipos:

| Indice | Tipo | Nome | GUID | Elementos |
|---:|---|---|---|---|
| 73 | TKIND_DISPATCH | `_DSSDBCombo` | `4A4AA698-3E6F-11D2-822F-00104B9E07A1` | 35 funcoes, 85 variaveis |
| 74 | TKIND_DISPATCH | `_DSSDBComboEvents` | `4A4AA699-3E6F-11D2-822F-00104B9E07A1` | 21 funcoes |
| 75 | TKIND_COCLASS | `SSOleDBCombo` | `4A4AA69A-3E6F-11D2-822F-00104B9E07A1` | 2 interfaces implementadas |

O catalogo do formulario identifica dois controles `SSDataWidgets_B_OLEDB.SSOleDBCombo`: `cboTipoSerie` e `cboTipoRodada`. A TypeLib confirma que o arquivo OCX contem interface e coclass com nomes correspondentes. Nenhum carregamento do OCX ou ativacao COM foi realizado.

## 4. Membro Value na interface

Na tabela de membros de `_DSSDBCombo`, foi decodificado:

- Nome: `Value`.
- MEMBERID: decimal 46.
- Hexadecimal: `0x2E`.
- Posicao na lista de membros: indice 42 (apos 35 entradas de funcao).

Isto identifica com seguranca o MEMBERID atribuido a `Value` na interface `_DSSDBCombo`. Nesta etapa, ainda nao foram decodificados integralmente o registro VARDESC/FUNCDESC correspondente, o INVOKEKIND, os tipos e as flags de parametros.

## 5. Comparacao com o codigo nativo — ressalva essencial

O argumento imediato `0x2E` aparece nas sequencias nativas do handler, incluindo os blocos associados aos fragmentos SQL `Fl_ValorPremioFixo =` e `TipoRodada =`. Contudo, a disassemblagem mostra que esse valor e passado primeiro para a chamada indireta pelo slot de vtable `+0x37C`; somente depois do retorno dessa chamada ocorre `__vbaObjSet` e, em seguida, `__vbaLateIdCallLd`.

Portanto, `0x2E` nao esta demonstrado como argumento direto de DISPID para `__vbaLateIdCallLd`. A coincidencia com MEMBERID 46 de `Value` e uma pista numerica, nao uma identificacao comprovada do membro invocado naquele callsite. O significado do slot `+0x37C` permanece desconhecido e precisa ser resolvido antes de correlacionar o valor com a propriedade `Value`.

A auditoria AUD-469 tambem mostra que `0x2E` se repete em blocos diferentes do handler; essa repeticao, por si so, nao distingue controle nem propriedade.

## 6. Limites e proxima etapa

Ainda nao estao demonstrados:

- qual objeto/controle concreto e o receiver no callsite `0047C63D`;
- se o receiver e `cboTipoRodada`, `cboTipoSerie` ou outro objeto;
- qual contrato COM implementa o slot `+0x37C`;
- se o valor retornado pelo accessor e a propriedade `Value`;
- o valor efetivo retornado em tempo de execucao;
- a regra de negocio que transforma esse valor em `Fl_ValorPremioFixo`.

Proxima etapa: identificar estaticamente o contrato do slot `+0x37C`, mapear o objeto que ele retorna e decodificar o VARDESC/FUNCDESC de `Value` para determinar INVOKEKIND, tipo de retorno e flags. Correlacionar entao o caminho do receiver com os descritores FRM/FRX dos dois combos e os blocos `Vl_Cartela`, `Vl_Serie` e `TipoRodada`.

Nao se conclui que a opcao `Especial (Prêmio Fixo)` seja a origem direta do campo SQL.

## 7. Decisao de engenharia e limites operacionais

Nenhuma alteracao funcional em VB6, C# ou Python nesta etapa. A existencia da interface e do membro `Value` nao resolve o contrato do accessor nativo nem a regra de negocio.

- Somente parsing estatico dos bytes do OCX e do executavel ja inventariado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso a banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.
