# AUD-329 — Campos de data +0x44 e +0x4C em Programacao.Situacao

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`.

## 1. Wrapper de destino

`Rotinas.Proc_14_1_4A3230` recebe:
- argumento 1 como `Data`, parâmetro ADO `adDate`;
- argumento 2 como `Situacao`, parâmetro ADO `adTinyInt`.

## 2. Campo +0x44

Os seguintes chamadores passam o endereço `[objeto]+0x44` como argumento `Data`:
- `tmrHora_Timer`: CALLs `004B85DE` (status 2) e `004B894E` (status 5);
- `Proc_15_19_4BA3C0`: CALL `004BC36C` (status 1);
- `Proc_15_45_4D64C0`: CALL `004D6B09` (status 5).

Portanto, o membro `+0x44` é usado como valor de data da programação em atualizações de `Programacao.Situacao`.

## 3. Campo +0x4C

`tmrIniSorteio_Timer` passa `[objeto]+0x4C` como argumento `Data` no CALL `004B9771` (status 3).

Assim, `+0x4C` também é um campo usado como data em `Programacao.Situacao`, distinto do campo `+0x44`.

## 4. Conclusão e limites

Os usos por referência e o tipo ADO `adDate` sustentam os papéis de data dos dois membros:
- `+0x44`: data usada pelos fluxos de timer, início/reinício e verificação de horário;
- `+0x4C`: data usada pelo fluxo de `tmrIniSorteio_Timer`.

Os nomes simbólicos originais dos membros e a distinção de negócio entre as duas datas ainda não foram recuperados. Não se assume que sejam a mesma data nem que representem necessariamente `Dt_Programacao` e `Dt_Sorteio`.

## 5. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma atualização foi executada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
