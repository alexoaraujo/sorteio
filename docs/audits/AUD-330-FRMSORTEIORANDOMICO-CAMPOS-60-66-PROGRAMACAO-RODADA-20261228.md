# AUD-330 — Campos +0x60 e +0x66 como Id_Programacao e Cd_Rodada

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`.

## 1. Wrapper ADO

`Rotinas.Proc_14_3_4A4860` configura `sp_AtuInfoRodada_Config` como `adCmdStoredProc` e cria três parâmetros `adParamInputOutput`:
- `Data`: `adDate`;
- `Id_Programacao`: `adInteger`;
- `Cd_Rodada`: `adInteger`.

O wrapper lê os valores de saída dos três parâmetros após a execução.

## 2. Argumentos passados pelos chamadores

Dois chamadores diretos passam quatro argumentos ao wrapper:

- `Proc_15_44_4D5EC0`, CALL `004D5F47`;
- `Proc_15_46_4D6DA0`, CALL `004D6E29`.

Nos dois CALLs, o terceiro e o quarto argumentos são os endereços:
- `[objeto]+0x60`;
- `[objeto]+0x66`.

No wrapper, esses argumentos são consumidos como:
- `[EBP+0x10]` → valor de `Id_Programacao`;
- `[EBP+0x14]` → valor de `Cd_Rodada`.

## 3. Mapeamento sustentado

A correlação dos argumentos com os nomes ADO permite mapear:
- membro do objeto `+0x60` → `Id_Programacao`;
- membro do objeto `+0x66` → `Cd_Rodada`.

Ambos são passados por referência para parâmetros `adParamInputOutput`, portanto o wrapper também recupera os valores atualizados após a execução. O campo `+0x66` é acessado pelo chamador como valor de 16 bits, embora o parâmetro ADO seja criado como `adInteger`.

## 4. Limites

- Os nomes simbólicos originais dos membros do objeto não foram recuperados do descriptor.
- A stored procedure pode alterar os valores InputOutput; sem o corpo SQL, não se determina quando ou por que isso ocorre.
- O primeiro argumento do wrapper permanece sem semântica confirmada; o segundo é a variável local usada como `Data`.

## 5. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
