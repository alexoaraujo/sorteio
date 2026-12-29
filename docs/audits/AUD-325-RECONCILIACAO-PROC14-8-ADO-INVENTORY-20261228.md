# AUD-325 — Reconciliação de Proc_14_8: UPDATE textual versus string sp_AtuStatusRodada

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Procedimento:** `Rotinas.Proc_14_8_4A9530`.

## 1. Evidência binária primária

- `Command15.put_CommandType`: CALL em `004A96D5`, argumento imediato `1` = `adCmdText`.
- SQL textual `Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?`: VA `0041E91C`, referência em `004A971E`.
- Parâmetros criados no binder `004A9530`:
  - `StatusRodada`: `adTinyInt`, entrada;
  - `Fl_Interrompida`: `adInteger`, entrada;
  - `ID_Rodada`: `adInteger`, entrada.
- A rotina contém os sites `Command.Execute` inventariados em AUD-311.

## 2. String sp_AtuStatusRodada

A string `sp_AtuStatusRodada` está em VA `0041E8F0` e tem uma única referência DWORD no binário examinado: `004AA2F0`. O fluxo segue para `modVBGuard.Proc_16_0_4D89D0` em `004AA313`, consistente com contexto/guarda de erro.

Não há `Command15.put_CommandText` para essa string no procedimento. A string não deve ser catalogada como stored procedure executada por `Proc_14_8`.

## 3. Reconciliação do inventário Python

O inventário anterior em `python_qt/ado_inventory.py` classificava incorretamente:
- nome: `sp_AtuStatusRodada`;
- CommandType: 4 (`adCmdStoredProc`).

Foi corrigido na branch de auditoria para:
- nome/CommandText: `UPDATE Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?`;
- CommandType: 1 (`adCmdText`);
- manter a ordem e os tipos dos três parâmetros confirmados pelo binário.

O teste `python_qt/tests/test_ado_inventory.py` foi ajustado para validar o UPDATE textual e rejeitar `sp_AtuStatusRodada` como chave de comando. Os dois arquivos foram lidos novamente após a gravação.

**Execução de testes:** não realizada nesta etapa; o readback de conteúdo foi confirmado, mas não se afirma que a suíte Python passou.

## 4. Conclusão

A evidência binária sustenta `UPDATE Rodadas ...` como CommandText de `Proc_14_8`, com `adCmdText`. `sp_AtuStatusRodada` é uma string de contexto do tratamento de erro, não o CommandText do binder. A divergência do inventário Python foi corrigida na branch sem alterar `main`.

## 5. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
