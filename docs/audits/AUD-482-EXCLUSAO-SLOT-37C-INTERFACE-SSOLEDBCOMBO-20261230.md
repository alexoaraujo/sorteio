# AUD-482 — EXCLUSAO DO SLOT 0x37C COMO MEMBRO DA INTERFACE SSOleDBCombo

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 4585a1bae822824ba9674ef7ea4ec324e13287ca

## 1. Objetivo

Confrontar o deslocamento indireto `+0x37C` observado no handler `cmdAtualizar` com o tamanho de vtable declarado para a interface `_DSSDBCombo`, agora identificada na TypeLib embutida em `ssdw3bo.ocx`.

## 2. Evidencias

### 2.1 Interface publicada pelo OCX

A TypeLib MSFT de `SSDataWidgets_B_OLEDB` foi decodificada estaticamente na AUD-481:

- Interface `_DSSDBCombo`, IID `4A4AA698-3E6F-11D2-822F-00104B9E07A1`.
- `TKIND_DISPATCH`.
- 35 funcoes e 85 variaveis.
- Campo `cbSizeVft` (tamanho declarado da vtable): 140 bytes.
- A propriedade `Value` aparece com MEMBERID 46 (`0x2E`).

### 2.2 Sequencia nativa

Na sequencia em torno de `0047C63D`, o binario:

1. prepara os imediatos `0` e `0x2E`;
2. prepara o receiver derivado do objeto recebido em `[EBP+8]`;
3. executa uma chamada indireta pelo deslocamento `+0x37C`;
4. passa o retorno por `__vbaObjSet`;
5. em seguida chama `__vbaLateIdCallLd` com o objeto/local VARIANT preparado.

A mesma forma geral ocorre no bloco associado a `TipoRodada`, no endereco `0047C7D1`. O argumento `0x2E` e consumido pela chamada indireta anterior ao helper late-bound; nao esta demonstrado como argumento direto do DISPID passado a `__vbaLateIdCallLd`.

### 2.3 Comparacao de tamanho

`0x37C` equivale a 892 bytes. O `cbSizeVft` declarado para `_DSSDBCombo` e 140 bytes. Assim, se o deslocamento `+0x37C` fosse interpretado como offset de entrada na vtable de `_DSSDBCombo`, estaria muito alem do tamanho declarado dessa interface.

Essa comparacao exclui a atribuicao simples de `+0x37C` a uma entrada normal da vtable `_DSSDBCombo`. Ela nao identifica, por si, a estrutura ou o contrato real usado pelo codigo nativo.

## 3. Conclusao

- A TypeLib identifica `Value` como MEMBERID 46 na interface `_DSSDBCombo`.
- O literal `0x2E` aparece no codigo nativo, mas e passado para a chamada indireta em `+0x37C`, antes da chamada `__vbaLateIdCallLd`.
- O deslocamento `+0x37C` nao cabe no tamanho de vtable de 140 bytes declarado para `_DSSDBCombo`; nao pode ser rotulado como membro dessa interface com a evidencia atual.
- A igualdade numerica `0x2E == MEMBERID(Value)` permanece coincidencia/pista, nao prova de que o callsite leia `Value`.
- O contrato e a identidade do objeto da chamada `+0x37C` continuam desconhecidos.

## 4. Proxima etapa

Investigar o objeto/estrutura que fornece o alvo indireto em `+0x37C`, usando os descritores VB6, os metadados do formulario e os callsites equivalentes. Separar explicitamente o contrato desse accessor do contrato IDispatch do objeto retornado. Somente depois disso correlacionar o VARIANT local com propriedades da TypeLib.

## 5. Decisao de engenharia e limites

Nenhuma alteracao funcional em VB6, C# ou Python. Nao atribuir `Fl_ValorPremioFixo` a `cboTipoRodada`, `cboTipoSerie` ou a propriedade `Value` ate que o caminho do receiver esteja provado.

- Parsing estatico apenas.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso a banco/Neon; nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.
