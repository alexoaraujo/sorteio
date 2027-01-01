# AUD-646 — Decomposição estática do fluxo de cancelamento Proc_15_18_4B0730
Data: 2026-12-30

## Identidade
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes da escrita: `040214bb3c77409c3d9ddddd149fbca37ac96e28`
Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`.

## Entradas e chamadores observados
- Cabeçalho: `Public Sub Proc_15_18_4B0730`, no bloco `Object: frmSorteioRandomico`.
- `cmdCancelar_UnknownEvent_9` (VA `004B0420`) chama a rotina com argumento adicional `1`.
- `Form_Unload(Cancel As Integer)` (VA `004B6F90`) chama a rotina com argumento adicional `11` no ramo observado.
- A rotina testa `IsMissing(arg_C)` e a presença/valor de argumento Variant; o decompilador não expõe uma assinatura VB6 completa e confiável. Não declarar parâmetros formais adicionais no shell apenas por esses rótulos.

## Sequência estática observável
1. O código prepara o argumento opcional e consulta o valor Variant associado à confirmação.
2. Quando a confirmação é necessária, prepara título `Sorteio Randômico`, texto `Confirma Interrupção da rodada ?` e chama `MsgBox` (VA `004B086C`, flags/argumentos decompilados).
3. Um ramo de cancelamento segue para `loc_004B102C`; não se deve tratar todos os chamadores como confirmação interativa, pois há caminho com argumento explícito.
4. No ramo de interrupção, desativa `tmrSorteio.Enabled` em `004B08E6`.
5. Prepara a mensagem com `Rodada Nº`, `- Interrompida !!!` e `A Pré-Venda foi desabilidata.`.
6. Faz chamadas COM indiretas nos offsets `+0x54`, `+0x6C`, `+0x8C`, `+0x7C` e `+0x1C8` sobre objetos que o decompilador representa como `Me`/`SSCommand`.
7. Calcula valor temporal com helpers Variant/Date e chama `Proc_15_46_4D6DA0` (VA `004D6DA0`) e `Proc_004AA570`.
8. Executa chamadas `AutoSize` em objetos de formulário/controle.
9. O caminho de erro/preenchimento registra o nome `CancelarRodada` e `frmSorteioRandomico` por meio de `Proc_004D89D0`, e contém chamadas indiretas adicionais nos offsets `+0x1C` e `+0x44`.

## Evidência negativa importante
- Neste corpo não aparece chamada explícita com nome de procedure SQL, nem referência textual direta a `sp_InterrompeRodada`.
- Isso não prova que não haja persistência: chamadas COM indiretas e rotinas auxiliares podem encapsular efeitos que não estão resolvidos neste corpo.
- Não atribuir a nenhum slot COM o significado de desabilitar pré-venda, finalizar venda, atualizar status ou gravar estado sem IID/typelib e rastreamento do alvo.

## Relação com o shell VB6
O shell não deve implementar `CancelarRodada` como rotina funcional ainda. Uma implementação segura exigiria resolver os objetos associados aos offsets COM, determinar qual ramo confirma/cancela e rastrear `Proc_15_46_4D6DA0` e `Proc_004AA570`, incluindo os efeitos em estado e eventuais chamadas ADO. Por ora, registrar o fluxo e manter os timers inativos.

## Próximos alvos de análise
1. Decompor `Proc_15_46_4D6DA0` e `Proc_004AA570`.
2. Resolver os slots `+0x54`, `+0x6C`, `+0x8C`, `+0x7C`, `+0x1C8`, `+0x1C` e `+0x44` por descriptor/typelib e xrefs.
3. Comparar a chamada a partir de `Form_Unload` com a chamada a partir de `cmdCancelar` para estabelecer as diferenças dos argumentos adicionais.
4. Verificar se os efeitos de estado chegam aos adapters de lifecycle já reconstruídos; não inferir que a rotina chama as três procedures de lifecycle.

## Segurança
Leitura estática do pseudocódigo. Nenhum executável legado foi iniciado, nenhuma DLL/OCX/ActiveX carregada, nenhum Registry alterado, nenhuma conexão SQL aberta e nenhuma procedure executada.

## Aditivo de correlação — AUD-652

A chamada `Proc_004AA570` identificada neste fluxo está correlacionada ao binder ADO `sp_InterrompeRodada` pelo endereço `0x004AA570`, conforme `python_qt/ado_inventory.py` e AUD-387/AUD-388. O contrato documentado é um único parâmetro `ID_Rodada`, `adInteger`, Input, tamanho 4; AUD-388 rastreia sua origem no membro `+0x70` do objeto de rodada. A ausência observada anteriormente era apenas de uma declaração VB6 nomeada na listagem, não de evidência do binder. Ver AUD-652 para a correlação e seus limites. Nenhuma procedure foi executada.


### Revalida??o direta do binder sp_InterrompeRodada (AUD-918)

AUD-918 reproduz a correla??o diretamente no checkout atual: `Proc_15_18_4B0730` soma `0x70` ao receiver e passa `Me+0x70` ao alvo `004AA570` em `004B0D93`-`004B0D9A`. O alvo ? `qryBINGO.Proc_11_12_4AA570`, com `CommandText="sp_InterrompeRodada"` e um par?metro `ID_Rodada` (`adInteger`, Input, size 4, `VT_I4`). A rotina usa caches globais `[004DC138+0x6C]` (Command) e `[004DC0A8]` (Connection). AUD-918 tamb?m registra que `tmrSorteio` ? desativado em `004B08E6` via `VB6._Timer.put_Enabled`. Ver AUD-918 para os callsites e limites; o T-SQL n?o foi recuperado nem executado.


### Revalida??o do slot ProximaProgramacao (AUD-918)

O slot `+0x7C8` usado em `004B0D86` ? mapeado por AUD-726 para `004D6DA0` (`Proc_15_46_4D6DA0`, alias candidato `ProximaProgramacao`). AUD-906 documenta as atualiza??es de `cboProgramacao` e `lblProxSorteio` realizadas pelo alvo. A chamada ocorre antes do binder `sp_InterrompeRodada` em `004B0D9A`; o helper `004A3230` em `004B0D68` permanece sem nome/contrato confirmado.


### Programacao status update before interruption (AUD-919)

The call at `004B0D68` is the SQL-text binder `004A3230`: `UPDATE Programacao SET Situacao = ? WHERE Data = ?`. `CancelarRodada` passes `Situacao=6` and a Date selected from form fields, then calls `ProximaProgramacao` via slot `+0x7C8`, then `sp_InterrompeRodada` with `Me+0x70`. The status enum meaning remains unknown. See AUD-919.
