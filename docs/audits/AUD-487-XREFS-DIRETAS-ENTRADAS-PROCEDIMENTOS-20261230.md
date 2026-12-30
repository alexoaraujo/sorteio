# AUD-487 — XREFS DIRETAS E ENTRADAS DOS PROCEDIMENTOS VB6

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 5b8aaddff372b5911c87bac045d615c590baad77

## 1. Objetivo

Verificar se o inventario Ghidra de chamadas diretas registra callers para as entradas dos procedimentos usados na analise do slot `+0x37C`, distinguindo chamadas diretas nativas de despacho de eventos realizado pelo runtime VB6.

## 2. Fonte e metodo

Arquivo local: `D:\PROJETO-AUDITORIA\AUDITORIA\PEOS_SORTEIO\ghidra_call_xrefs.csv`.

O CSV contem 7.933 linhas, com colunas:
`FromAddress, FromFunction, ToAddress, ToFunction, ReferenceType`.

Foram filtradas as linhas em que `ToAddress` coincide exatamente com os enderecos de entrada dos cinco procedimentos abaixo. Tambem foi inspecionada a distribuicao das referencias internas em cada procedimento.

## 3. Resultado das referencias de entrada

| Entrada | Procedimento | Referencias de chamada direta para a entrada |
|---|---|---:|
| `0047B960` | `cboTipoRodada_UnknownEvent_10` | 0 |
| `0047BCB0` | `cmdAtualizar_UnknownEvent_9` | 0 |
| `0047D770` | `Form_Activate` | 0 |
| `0049E0A0` | `frmProgramacao.Proc_10_17_49E0A0` | 0 |
| `004BF5E0` | `frmSorteioRandomico.Proc_15_23_4BF5E0` | 0 |

O resultado significa apenas que o CSV de chamadas diretas nao contem uma linha cujo `ToAddress` seja exatamente uma dessas entradas. Nao prova que os procedimentos nunca sejam executados, nem que nao existam transferencias indiretas, callbacks, tabelas de eventos ou mecanismos internos do runtime VB6.

## 4. Referencias internas registradas

O mesmo inventario registra chamadas internas e imports dentro dos procedimentos:

| Procedimento | Quantidade de linhas com endereco de funcao correspondente |
|---|---:|
| `FUN_0047B960` | 7 |
| `FUN_0047BCB0` | 224 |
| `FUN_0047D770` | 220 |
| `FUN_0049E0A0` | 95 |
| `FUN_004BF5E0` | 140 |

Exemplos de chamadas internas observadas:
- `FUN_0047B960`: `__vbaChkstk`, `__vbaOnError`, `__vbaObjSet`, `__vbaLateIdSt`.
- `FUN_0047BCB0`: `__vbaObjSet`, `__vbaLateIdSt` e multiplas chamadas `__vbaLateIdCallLd`.
- `FUN_0047D770`: `__vbaCastObj`, `__vbaObjSet` e chamada direta `00481A90`.
- `FUN_0049E0A0`: `__vbaObjSet` e `__vbaLateIdSt`.
- `FUN_004BF5E0`: `__vbaNew2`, `__vbaLateIdCallLd` e `__vbaCastObjVar`.

## 5. Interpretacao

1. O inventario de chamadas diretas nao revela o mecanismo de entrada nos procedimentos de evento.
2. A ausencia de callers diretos e compativel com despacho indireto do runtime, mas essa explicacao ainda precisa ser confirmada por metadados de eventos/tabelas de callback.
3. Nao se deve concluir que `[EBP+8]` e um controle especifico, nem atribuir a ele o tipo `SSOleDBCombo`, somente com base no nome do procedimento.
4. A origem do receiver do slot `+0x37C` permanece pendente.
5. O fluxo de `Fl_ValorPremioFixo` permanece sem mapeamento comprovado para uma propriedade, controle ou membro COM.

## 6. Proxima etapa

Examinar as estruturas de eventos/descritores do formulario e os metadados de callback VB6, correlacionando:
- endereco do procedimento;
- nome do evento no bloco `Object`;
- identificadores de controle/evento nos descritores;
- forma como o runtime entrega o parametro de entrada ao procedimento.

Nao inferir dispatch ID a partir de coincidencias numericas isoladas. Nao executar o programa nem carregar OCX.

## 7. Integridade e seguranca

- Consulta somente leitura ao CSV de referencias cruzadas e ao inventario estatico.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
