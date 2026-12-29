# AUD-405 — Reconciliação do ramo Else de IniciaRodada: campos ADO, estado e continuação

Data: 2026-12-29  
Branch de auditoria: `docs/aud-242-form-descriptor-20261228`  
Fonte primária: `sorteio/frmSorteioRandomico.frm`, branch `decompiler`, blob `262ced4c82741f9dc902bb685f07bda71fb17119`. Trecho lido: linhas 2460–2610. Trata-se do pseudo-fonte recuperado/decompilado versionado no repositório; não equivale a validação dinâmica.

## 1. Resultado principal: ramo verdadeiro do predicado

A condição em `004BAE13` é:
```vb
If CBool(Not (arg_C) And (global_112 = var_68)) Then
```

Quando verdadeira, o bloco:
- desabilita `tmrSorteio` em `004BAE5E`;
- define `global_58 = &HFFFFFF` (`004BAEB2`);
- zera `Fl_RodadaEmAndamento` (`004BAEC2`), `Fl_SorteioEmAndamento` (`004BAED2`) e `global_108` (`004BAEE2`);
- desabilita `cmdCancelar` e `cmdVerVenda` (`004BAF52`, `004BAFCB`);
- habilita `cmdPlay` e desabilita `cmdPause` (`004BB044`, `004BB0BD`);
- define `lblAviso.Caption = "Falha na inicialização."` (`004BB107`);
- chama `Beep` (`004BB158`) e mostra `MsgBox("Falha na inicialização da rodada.", 48, "Sorteio Randômico", ...)` (`004BB1E8`).

Isso confirma o texto explícito de falha para esse ramo específico. Não prova falha global da operação em todo contexto, nem permite renomear os campos globais sem outra evidência.

## 2. Ramo Else: extração de campos de rsInfoRodadaAtual

Quando a condição é falsa, o fluxo entra em `004BB214` e executa leituras de campos do Recordset. Os nomes de campo são strings explícitas no pseudo-fonte:

| Endereço da leitura | Campo solicitado | Destino observado |
|---|---|---|
| `004BB278` | `ID_Rodada` | `global_112 = CLng(var_68)` em `004BB379` |
| `004BB3FC` | `Dt_IniRodada` | `global_60 = var_68` em `004BB4FD` |
| `004BB580` | `Cd_Rodada` | `global_116 = CInt(var_68)` em `004BB681` |
| `004BB705` | `TipoRodada` | valor permanece em `var_68` após leitura `004BB7BD` |
| `004BB889` | `Vl_Linha` | leitura em `004BB8E4`; uso posterior não atribuído neste trecho |
| `004BB9B9` | `Vl_Bingo` | leitura em `004BBA14`; uso posterior não atribuído neste trecho |

A consulta `rsInfoRodadaAtual` já estava identificada como `SELECT TOP 1 ... ORDER BY ID_Rodada DESC`. O trecho mostra as leituras por `Caption`, chamada indireta `UnkVCall_00000028h`, `SaveProp` e conversões. Não atribuir contrato de IID ou semântica aos slots COM com base apenas no pseudo-fonte.

## 3. Atualização da interface e chamadas subsequentes

Após as leituras:
- `004BBB07` chama `Proc_11_17_4ADD10(var_60, global_116)`; o retorno é associado a `var_44` em `004BBA76`.
- `004BBB3C` define `lblRodada.Caption = "Rodada Nº " & var_60`.
- `004BBC7D` chama `Proc_5_2_4872C0(CLng(var_68), 3, var_D4)`; o resultado é usado como texto de `lblTipoRodada`.
- Se `Len(var_48) > 20` (`004BBCF4`), ajusta altura do label; caso contrário ajusta `Top` e `Height` (`004BBE47`, `004BBECC`).
- Em `004BBF2B`, se `arg_C` for verdadeiro, chama `Proc_11_13_4AAF50(global_112, ...)` em `004BBF3B`. O binder já foi identificado em AUD-387/388 como `sp_RestartaVendaRodada`. Não inferir semântica além da guarda e da chamada comprovadas.
- Chama `Proc_15_46_4D6DA0` em `004BBF50`; corresponde à rotina `ProximaProgramacao` pelo MethodLink AUD-394.
- Habilita `cboProgramacao` em `004BBFC0`; prepara `lblProxSorteio` e texto formatado com `global_68`.
- Habilita `cmdDt` em `004BC21B`.
- Chama `Proc_15_20_4BC830(1)` em `004BC23A`, a rotina de inicialização/embaralhamento já analisada em AUD-370.
- Zera `global_156` em `004BC24A`.
- Se `arg_C = 0`, executa chamada indireta `var_218.DispID_0458` em `004BC2AA`; o contrato COM ainda não está identificado.
- Define `lblAviso.Caption = "Venda de Bilhetes Iniciada !!!"` em `004BC2EE`; chama `DoEvents` em `004BC33F`.
- Chama `Proc_11_4_4A3230(global_68)` em `004BC36C`, habilita `cmdVerVenda` em `004BC3DB), chama `Proc_15_23_4BF5E0(1)` em `004BC3FA`.
- Define `lblRodada.Caption = "Rodada " & CStr(global_116) & " - Aguardando p/início do sorteio"` em `004BC47E`.
- Habilita `tmrIniSorteio` em `004BC517`.

O fluxo que alcança `004BC517` é, portanto, um caminho concreto de configuração da rodada e ativação do timer de início. Isso descreve o que o pseudo-fonte mostra, sem garantir sucesso de operações externas ou persistência SQL.

## 4. Relação com os campos do modelo de estado

A correspondência documentada em AUD-404 pode agora ser refinada:
- `global_112` recebe `ID_Rodada` convertido para Long;
- `global_60` recebe `Dt_IniRodada`;
- `global_116` recebe `Cd_Rodada` convertido para Integer;
- `var_68` recebe sequencialmente os valores lidos; no campo `TipoRodada`, é usado como argumento de conversão para `Proc_5_2_4872C0`.

Não mapear automaticamente `global_112` a `Me.ID_Rodada` apenas porque o predicado compara esse global com `var_68`: o pseudo-fonte mostra leituras e atribuições, mas a identidade do operando `Me.ID_Rodada` deve permanecer amarrada à evidência específica de `004BAC42..004BAC4E` e seu accessor. Também não colapsar `global_60` e `D3C/D44/D4C` sem confirmação direta de identidade dos símbolos/endereços.

## 5. Caminho alternativo e saída antecipada

Antes do predicado, quando `arg_C = 0`, a rotina chama o slot `+7C0` (MethodLink `ProxSorteio`) em `004BABC7`. Se `var_12C = 0`, salta diretamente para a saída `004BC561` em `004BABD8`; caso contrário chama `Proc_11_1_4A11E0(global_100)` em `004BABF2` e prossegue ao predicado. O significado funcional do resultado do slot permanece limitado ao controle de fluxo observado; não o renomear como autorização ou confirmação.

## 6. Tratamento de erro

O trecho posterior começa em `004BC566`, registra `var_4C = "IniciaRodada"` e consulta `Proc_16_0_4D89D0("frmSorteioRandomico")`. Há ramos para `var_228 = 4` e `5`, seguidos por leitura de `Err`. O tratamento completo ainda precisa ser reconciliado antes de modelar exceções, Resume ou valores finais do output ByRef. Esta auditoria não modifica o contrato de saída existente.

## 7. Consequências para reconstrução C#/Python

Nenhuma mudança de código nesta etapa. A evidência recém-consolidada permite planejar um adaptador de leitura do snapshot da rodada e uma projeção de estado da interface, mas não autoriza:
- implementar chamadas COM ainda sem contrato;
- inventar operações SQL adicionais;
- substituir a procedure `sp_RestartaVendaRodada` por DML;
- tratar o caminho de saída antecipada como falha;
- afirmar que `tmrIniSorteio` executou ou que o sorteio começou.

## 8. Segurança e limites

Análise feita sobre pseudo-fonte recuperado e versionado. Não houve execução do `Sorteio.exe`, MSVBVM60, OCX/ActiveX, nem SQL; não houve conexão ao banco ou alteração de dados. `main` não foi modificada; sem merge ou promoção.
