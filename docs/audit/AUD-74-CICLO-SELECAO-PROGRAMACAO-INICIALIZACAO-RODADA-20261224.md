# AUD-74 — Ciclo de seleção, programação atual e inicialização da rodada — 2026-12-24

## Escopo
Rastreamento estático do fluxo entre `cmdProgramacao`, o conjunto `rsAcompProgramacao`, os globais da programação atual/próxima e `Proc_15_19_4BA3C0`.

## 1. Atualização da lista
O evento recuperado como `cmdProgramacao_UnknownEvent_9` (endereço `0x004B3B00`) chama `Proc_11_8_4A7190(1)`, que constrói/atualiza a consulta de até oito programações futuras. Em seguida, configura a propriedade do combo com `global_92` e lê a data/hora selecionada para atualizar `global_68`. Se a data não estiver disponível, usa a data/hora corrente como fallback. Depois chama `Proc_15_44_4D5EC0` para sincronizar a seleção/horário seguinte.

O evento bloqueia a atualização da lista quando há rodada em andamento e o sorteio já está ativo; apresenta mensagem de que não é possível refazer programações com a venda em andamento.

## 2. Estado da programação atual
Na rotina `Proc_15_19_4BA3C0`, quando `global_58` indica a condição correspondente:
- lê `ID_Programacao` do registro corrente e grava em `global_92`;
- lê `Cd_Rodada` do registro corrente e grava em `global_100`;
- lê `Dt` e atualiza `global_68`, `global_76` e `global_80`.

Isto confirma que os globais de programação atual e próxima são pares separados:
- atual: `global_92 = ID_Programacao`; `global_100 = Cd_Rodada`;
- próxima: `global_96 = ID_Programacao`; `global_102 = Cd_Rodada`.

## 3. Seleção da próxima programação
Em `Proc_15_46_4D6DA0`:
- a primeira leitura de `ID_Programacao` alimenta a propriedade de seleção do combo;
- a leitura seguinte de `Cd_Rodada` é convertida e atribuída a `global_102`;
- uma nova leitura de `ID_Programacao` é convertida e atribuída a `global_96`;
- a data selecionada alimenta `global_68` e o rótulo `lblProxSorteio`;
- no estado vazio, a rotina limpa a seleção e zera `global_102`, `global_96` e `global_68`.

## 4. Inicialização da rodada
A rotina `Proc_15_19_4BA3C0` também lê, a partir do conjunto de dados atual, os campos `ID_Rodada`, `Dt_IniRodada`, `Cd_Rodada`, `TipoRodada`, `Vl_Linha` e `Vl_Bingo`; atualiza os globais/labels correspondentes e avança o fluxo de venda/início do sorteio. Quando o caminho não é de recuperação/continuação, a rotina chama `Proc_15_44_4D5EC0` e usa `global_100` na rotina `Proc_11_1_4A11E0`.

A leitura estática permite separar a programação (ID) do código da rodada (Cd_Rodada), mas não demonstra por si só o significado de todos os parâmetros posicionais nem a semântica dos VCalls COM.

## 5. Contrato de reconstrução
- Manter dois pares tipados: `currentProgramacaoId/currentRoundCode` e `nextProgramacaoId/nextRoundCode`.
- A chave de seleção do combo é o ID da programação, nunca o texto `Dt`.
- Atualizar a lista respeitando a condição de bloqueio durante venda/sorteio.
- Preservar o estado vazio sem reaproveitar IDs antigos.
- Não persistir automaticamente os globais entre sessões: não foi localizada gravação durável nesta trilha.
- Resolver a origem/semântica dos objetos COM e validar com testes diferenciais antes de substituir o controle legado.

## Testes de regressão
1. Programação atual e próxima com IDs e códigos de rodada diferentes.
2. Atualização da lista com/sem rodada em andamento e com/sem sorteio ativo.
3. Seleção do ID atual após refresh.
4. Seleção de outra programação e atualização independente de ID e código.
5. Lista vazia e limpeza integral do estado.
6. Data/hora nula ou indisponível e fallback para relógio corrente.
7. Inicialização de rodada com campos de tipo/valores coerentes com o registro selecionado.
8. Reentrada/retomada de rodada sem trocar os pares atual/próximo.

## Limites
- O ProgID literal correspondente aos globais de criação dinâmica ainda não foi decodificado diretamente.
- Os DISPIDs/VCalls do `SSOleDBCombo` e dos objetos de dados continuam sem mapeamento confiável.
- A consulta de programação não prova o significado do código de situação 2.
- Nenhum teste runtime diferencial foi possível neste passo por bloqueios do designer/ActiveX.

## Integridade
Somente leitura de fontes do workspace. Nenhum banco original, executável, Registro ou componente COM foi alterado.
