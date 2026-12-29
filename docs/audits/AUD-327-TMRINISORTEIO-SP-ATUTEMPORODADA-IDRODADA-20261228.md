# AUD-327 — tmrIniSorteio_Timer → sp_AtuTempoRodada: origem de ID_Rodada

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`.

## 1. Wrapper ADO

`Rotinas.Proc_14_11_4AB930` configura:
- `CommandType=adCmdStoredProc` (4);
- `CommandText=sp_AtuTempoRodada`;
- parâmetro `ID_Rodada`, `adInteger`, `adParamInput`, size 4.

## 2. Chamada pelo timer

- Chamador: `frmSorteioRandomico.tmrIniSorteio_Timer`;
- CALL rel32: `004B9AE4` → `Rotinas.Proc_14_11_4AB930`;
- antes do CALL, o código calcula `[EBP+8] + 0x70` e passa esse endereço ao wrapper.

Assim, o valor enviado como `ID_Rodada` vem do campo do objeto da tela no offset `+0x70`. O tipo ADO é inteiro de entrada.

## 3. Correlação com o estado da tela

No mesmo timer, outras operações usam campos de objeto `+0x44` e `+0x4C` como datas para `Programacao.Situacao` (AUD-326). O campo `+0x70` é a origem do identificador de rodada para a atualização de tempo.

A associação nominal do campo `+0x70` ainda depende de um descriptor/metadata que nomeie esse membro; o tipo e o uso como argumento `ID_Rodada` estão demonstrados pelo wrapper e pelo CALL.

## 4. Limites

- A chamada estática não demonstra execução em runtime.
- O corpo SQL de `sp_AtuTempoRodada` não está no executável.
- Não se infere qual coluna de tempo é alterada nem o efeito no banco sem a definição SQL.

## 5. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
