# AUD-688 — Análise estática de sp_SORTEIO, programação e copyback

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Escopo e método

Leitura estática de `Sorteio/decompile/Sorteio.bas` no HEAD conferido antes desta auditoria. Nenhum executável, DLL, OCX, ActiveX, banco, SQL ou timer foi executado. Nenhuma regra funcional foi portada.

## Evidências observadas

1. O binder `Proc_11_0_49EF10` (objeto `qryBINGO`) constrói a chamada identificada como `sp_SORTEIO` (linhas 9559–9563; VA `004A0F5E`–`004A0F89`). O trecho anterior prepara parâmetros nomeados, incluindo `Qt_JogadoresParaBater`, `Cartela` e `FimRodada`, por meio de chamadas COM indiretas (linhas 9395–9449 e 9537–9551).
2. A listagem registra a preparação de `FimRodada` em mais de um caminho interno do binder (linhas 9440–9453 e 9543–9555). Isso não revela por si só o tipo ADO, direção, valor efetivo, nem se há leitura posterior do parâmetro de saída.
3. O corpo do binder usa chamadas `Unknown_VTable_Call` para configurar e invocar a operação. A interface, coclass, métodos e slots não foram identificados independentemente. Portanto, não é possível provar o copyback de parâmetros de saída, a atualização de variáveis VB6 ou a semântica de retorno.
4. `Proc_15_44_4D5EC0` é chamado pelo evento `cmdProgramacao_UnknownEvent_9` (VA `004B3DD6`) e por `Proc_15_45_4D64C0` (VA `004D6536`). O seu corpo acessa o controle/propriedade `ProxSorteio` e termina sem uma instrução SQL nominal visível (linhas 23348–23441). Isso não exclui efeitos encapsulados em COM/helpers.
5. `tmrHora_Timer` chama `Proc_15_46_4D6DA0` (VA `004B85F3`), calcula diferenças de data e, em ramo condicional, monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...` e encaminha a string a `Unknown_VTable_Call[ecx+40h]` (linhas 13884–13928).
6. `Proc_15_45_4D64C0` também monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...` e usa `Unknown_VTable_Call[edx+40h]` (linhas 23443–23505). Os dois callsites não identificam conexão, executor, transação, parâmetros, resultado ou commit.
7. `Proc_15_46_4D6DA0` lê propriedades nomeadas `ID_Programacao` e `Cd_Rodada` por chamadas COM indiretas e atualiza apresentação `Próx` (linhas 23594–23724). O ramo alternativo menciona `ProximaProgramacao` (linhas 23747–23790).
8. A rotina de persistência de propriedades enumera separadamente `Dt_IniProxSorteio`, `Dt_IniSorteioAtual`, `ID_ProgramacaoAtual`, `ID_ProxProgramacao`, `Cd_RodadaProgramacao` e `Cd_RodadaProxProgramacao` (linhas 23915–23989). A enumeração não prova igualdade, relacionamento relacional ou correspondência com `Rodada_Config.Dt_ProxTurno`.

## Conclusões e limites

- O fluxo temporal contém pelo menos dois pontos que montam atualização de `Dt_ProxTurno`; ambos delegam a execução a slots COM desconhecidos.
- A associação de programação exibida por `Proc_15_46_4D6DA0` não pode ser convertida em regra de seleção de programação sem resolver as propriedades e os objetos COM.
- O binder `sp_SORTEIO` comprova o nome da operação e a preparação de parâmetros nomeados, mas não o copyback de outputs nem os valores/direções/tipos efetivos.
- A divergência documental `FimRodada` (`adInteger` no binder transcrito versus `smallint` na assinatura SQL documentada) permanece aberta; esta leitura não resolve o contrato primário.
- Nenhum código VB6/C#/Python foi alterado. Não se deve implementar copyback, seleção de programação, persistência temporal ou tipos ADO por inferência.

## Próximas evidências necessárias

Obter o projeto VB6 original e seus FRM/FRX/classes/controles e typelibs para identificar a cadeia COM; obter o export SQL original, com proveniência e hash, para validar assinatura e corpo de `sp_SORTEIO`; então rastrear os valores antes/depois da chamada e confrontá-los com a semântica documentada.

## Integridade

Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, 24.574 linhas.  
Análise exclusivamente estática. Nenhuma execução de SQL ou acesso ao banco.
