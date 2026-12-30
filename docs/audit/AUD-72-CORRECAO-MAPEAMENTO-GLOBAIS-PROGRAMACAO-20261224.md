# AUD-72 — Correção da interpretação dos globais da próxima programação — 2026-12-24

## Motivo
Este relatório corrige a conclusão provisória do AUD-71. A leitura integral da rotina `Proc_15_46_4D6DA0` mostra que a interpretação anterior confundiu duas leituras distintas do campo `ID_Programacao` e do campo `Cd_Rodada`.

## Sequência efetiva da rotina
Em `frmSorteioRandomico.frm`, entre `0x004D6F82` e `0x004D74F3`:

1. O objeto de dados retorna a linha corrente.
2. A rotina lê `ID_Programacao` e usa o valor em `var_44` para atualizar a propriedade do combo (`DispID_002E)); esta primeira leitura não é ainda a atribuição aos globais.
3. Em seguida, lê `Cd_Rodada`; após conversão, grava esse valor em `global_102` (`0x004D72FD`).
4. Depois, lê novamente `ID_Programacao`; após conversão, grava esse valor em `global_96` (`0x004D7482`).
5. A data selecionada é lida separadamente para `global_68`.

O ramo sem linha válida zera `global_102`, `global_96` e `global_68`.

## Mapeamento confirmado
- `global_96` = `ID_Programacao` da próxima programação.
- `global_102` = `Cd_Rodada` da próxima programação.

A rotina de persistência, próxima a `0x004D81F8`, grava:
- `ID_ProxProgramacao` = `global_96`;
- `Cd_RodadaProxProgramacao` = `global_102`.

Portanto, os nomes das chaves persistidas são coerentes com a leitura efetiva. A suposta inversão apontada no AUD-71 não se confirma.

## Estado do AUD-71
O AUD-71 deve ser lido como registro de uma hipótese de divergência posteriormente refutada pela inspeção completa do fluxo. Sua conclusão de divergência fica superada por este relatório. Não alterar retroativamente o histórico de auditoria.

## Limites remanescentes
- Os DISPIDs/VCalls usados para obter a linha, acessar o campo e obter a data ainda não foram mapeados com nomes COM confiáveis.
- A rotina de seleção demonstra os valores que alimentam os globais, mas o ciclo completo de restauração/recarga da forma ainda requer rastreamento.
- A semântica de códigos em `DescSituacaoProgramacao` continua sem dados de domínio reais.
- O contrato funcional ainda precisa de testes diferenciais em ambiente legado controlado e testes de regressão na reconstrução.

## Integridade
Análise estática de fontes recuperadas. Nenhum banco original, executável, Registro ou componente COM foi modificado.
