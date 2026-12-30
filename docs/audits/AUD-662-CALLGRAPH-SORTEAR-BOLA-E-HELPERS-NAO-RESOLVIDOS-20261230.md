# AUD-662 — Call graph de SortearBola e helpers não resolvidos

**Data:** 30/12/2026  
**Fonte:** `Sorteio/decompile/Sorteio.bas`  
**Blob da fonte:** `633dd994a7db6d281533b3d517be53262a5ba8e3`  
**Branch:** `docs/aud-242-form-descriptor-20261228`

## Escopo

Correlacionar o caminho de sorteio com `Proc_15_40_4D1D50` (analisado em AUD-661) e classificar helpers referenciados, mas sem declaração nomeada encontrada na listagem principal.

## Call graph observado

- `Proc_15_38_4D0750` chama `Proc_15_40_4D1D50` em VA `004D17E5`, passando os argumentos decompilados `Me, 0042050Ch, 0000005Ch, Me`.
- O contexto do chamador é identificado por `var_38 = "SortearBola"` e `var_34 = "frmSorteioRandomico"`, usados no caminho de logging de erro.
- Dentro de `Proc_15_40_4D1D50`, há chamadas para:
  - `Proc_004A3EE0` em `004D1F3F`;
  - `Proc_00487650` em `004D2CA4`, seguido por teste do retorno em `004D2CAE`;
  - `Proc_004A1DE0` em `004D33FA` e `004D3444`;
  - `Proc_15_45_4D64C0` em `004D345F`;
  - `Proc_15_19_4BA3C0` em `004D348C`.

## Situação das definições

Busca literal e busca por declarações `Public/Private Sub/Function` na listagem:
- `Proc_00487650`: 4 ocorrências, nenhuma declaração nomeada encontrada.
- `Proc_004A1DE0`: 7 ocorrências, nenhuma declaração nomeada encontrada.
- `Proc_004A3EE0`: 1 ocorrência, nenhuma declaração nomeada encontrada.
- `Proc_15_45_4D64C0`: declaração nomeada encontrada.
- `Proc_15_19_4BA3C0`: declaração nomeada encontrada.

A ausência de declaração nesta listagem não prova que o código não exista no executável ou em outro módulo/artefato. Pode haver código externo, rotina omitida, callback ou limitação da extração.

## Consequência para auditoria de persistência

AUD-661 identificou montagem de consulta de ganhadores e texto de atualização cumulativa de `Jogador.Premios`. O executor/controle de retorno pode depender de um ou mais helpers ainda não resolvidos. Portanto:
- não declarar que a atualização sempre executa;
- não presumir transação, commit/rollback ou idempotência;
- não portar o acúmulo para C# ou Python;
- não atribuir semântica aos offsets COM usados em outros pontos do fluxo.

## Próximas verificações estáticas

1. Procurar os helpers em outros artefatos decompilados versionados e inventários do repositório.
2. Cruzar os endereços com VDD e inventário ADO, sem interpretar bytes isolados como contratos.
3. Obter evidência independente do executor (assinatura, IID/typelib ou implementação equivalente).
4. Documentar o fluxo de falha e repetição antes de implementar persistência.

## Segurança

Inspeção somente de texto versionado. Nenhum executável ou componente legado foi carregado; nenhuma conexão a banco, SQL, procedure ou alteração de Registry ocorreu. Nenhum build/teste foi executado nesta auditoria.

## Errata AUD-663 — aliases resolvidos por VA
A classificação anterior de três helpers como sem declaração foi corrigida. Os endereços correspondem a `Proc_5_3_487650` (`basRotinasBingo`), `Proc_13_0_4A1DE0` (`basSORTEIO`) e `Proc_14_2_4A3EE0` (`Rotinas`). `Proc_00487650` não foi identificado como executor SQL; os contratos COM permanecem pendentes. Ver AUD-663.
