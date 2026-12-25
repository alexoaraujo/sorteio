# AUD-71 — Divergência de mapeamento dos identificadores de programação — 2026-12-24

## Objetivo
Auditar a associação entre os campos `ID_Programacao` / `Cd_Rodada`, os globais de estado e as chaves persistidas por `frmSorteioRandomico`. A análise é estática e restrita ao workspace recuperado.

## Evidência A — leitura da linha selecionada
Em `frmSorteioRandomico.frm`, rotina `Proc_15_46_4D6DA0`:
- Em `0x004D707F`, o nome de campo atribuído ao descritor é `ID_Programacao`.
- Em `0x004D72FD`, o valor convertido é gravado em `global_102`.
- Em `0x004D71FC`, o nome de campo atribuído ao descritor é `Cd_Rodada`.
- Em `0x004D7482`, o valor convertido é gravado em `global_96`.

O ramo sem seleção zera ambos (`global_102 = 0` e `global_96 = 0`).

A leitura recuperada indica, portanto, o mapeamento direto:
- `global_102` recebe `ID_Programacao`;
- `global_96` recebe `Cd_Rodada`.

## Evidência B — persistência do estado
Na rotina de persistência da mesma forma, próximo a `0x004D81F8`:
- chave `ID_ProgramacaoAtual` recebe `global_92`;
- chave `ID_ProxProgramacao` recebe `global_96`;
- chave `Cd_RodadaProgramacao` recebe `global_100`;
- chave `Cd_RodadaProxProgramacao` recebe `global_102`.

Essa associação persistida aponta o sentido inverso para os dois globais da próxima programação:
- `global_96` é salvo sob `ID_ProxProgramacao`;
- `global_102` é salvo sob `Cd_RodadaProxProgramacao`.

## Conclusão
Há uma divergência interna observável entre a rotina que extrai os campos do objeto de dados e a rotina que persiste os globais. A divergência não deve ser corrigida por suposição: pode refletir erro do decompiler, ordem/semântica incorreta dos acessores COM ou defeito real do legado.

Até resolver:
1. Não fixar definitivamente o mapeamento dos globais por seus nomes ou chaves de persistência isoladamente.
2. A reconstrução deve usar nomes tipados explícitos (`selectedProgramacaoId`, `selectedRoundCode`) e manter a trilha de proveniência até a chamada de campo.
3. Não copiar a associação contraditória para o sistema novo sem teste diferencial com executável/ambiente legado ou metadados COM confiáveis.
4. Validar com dois registros onde `ID_Programacao` e `Cd_Rodada` tenham valores deliberadamente distintos; confirmar o valor efetivamente usado no início da rodada e o valor reaberto após persistência.

## Próximas verificações
- Resolver os DISPIDs/VCalls do `SSOleDBCombo` e do objeto de dados que implementa `Proc_11_8_4A7190`.
- Examinar o caminho que lê `ID_ProxProgramacao` e `Cd_RodadaProxProgramacao` na inicialização/reabertura.
- Seguir os usos de `global_96` e `global_102` até o comando que inicia/associa a rodada.
- Procurar uma imagem de memória/execução autorizada ou símbolos/TypeLib correspondentes para eliminar a ambiguidade.

## Integridade
Nenhum banco original foi consultado ou alterado nesta etapa. Nenhuma alteração foi feita em `Sorteio.exe`, Registro, COM ou instaladores.
