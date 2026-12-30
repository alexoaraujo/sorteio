# AUD-652 — Correlação de Proc_004AA570 com o binder ADO sp_InterrompeRodada (2026-12-30)

## Objetivo

Resolver a lacuna registrada em AUD-646 sobre a chamada `Proc_004AA570` no fluxo de cancelamento/interrupção, correlacionando o endereço com o inventário ADO e com as auditorias históricas de ciclo de vida. A correlação é estática e não executa a procedure.

## Evidências independentes convergentes

1. Na listagem decompilada `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, linha 16876, o fluxo contém:
   - `loc_004B0D9A: Proc_004AA570(Me, Me, eax)`
   - Esse call site está dentro do corpo de `Proc_15_18_4B0730`, analisado em AUD-646.
2. O inventário versionado `python_qt/ado_inventory.py` declara:
   - `ADOCommandSpec("sp_InterrompeRodada", 4, "0x004AA570", ...)`
   - único parâmetro: `ID_Rodada`, `adInteger`, direção `INPUT`, tamanho 4.
   - evidência declarada no próprio inventário: `PARAMETROS_ADO.csv`, AUD-387 e call site VB6 0x004B0D93 em AUD-388.
3. AUD-388 documenta o call site `0x004B0D93` para binder `0x004AA570` e descreve a origem do argumento como membro de ID da rodada no offset `+0x70`. O decompilado mostra a chamada no rótulo próximo `004B0D9A`; a diferença de VA reflete a instrução/intervalo de chamada documentado em AUD-388.
4. AUD-387 identifica a procedure `dbo.sp_InterrompeRodada` no export estático `original/SQL/schema/schema_Procedures_dbBingo.sql`, com assinatura `@ID_Rodada int`, e documenta seu corpo SQL.
5. AUD-388 registra que os binders de lifecycle usam um parâmetro ADO `ID_Rodada`, tipo `adInteger`, direção Input, tamanho 4.

## Conclusão corrigida

A chamada decompilada `Proc_004AA570` está correlacionada com alta confiança ao binder ADO de `sp_InterrompeRodada`, pelo endereço exato `0x004AA570` compartilhado entre o inventário ADO e AUD-388. O parâmetro é `ID_Rodada` (Int32/adInteger, Input, 4 bytes), com origem documentada no membro `+0x70` do objeto de rodada.

A formulação anterior “definição não encontrada” deve ser entendida estritamente como: não foi localizada uma declaração VB6 nomeada `Public/Private Sub Proc_004AA570` na listagem principal. Isso não significa ausência de contrato do binder; a correlação externa já existe no inventário ADO e nas auditorias AUD-387/AUD-388.

## Limites que permanecem

- Não atribuir semântica aos demais slots COM do fluxo de cancelamento.
- Não concluir que a procedure é chamada em todos os ramos de `Proc_15_18_4B0730`; a chamada está presente no caminho observado, e a decisão de negócio completa exige mapear os ramos e guardas.
- Não inferir que a procedure seja equivalente a desligar timer, cancelar uma venda ou atualizar um status isoladamente.
- Não reimplementar a procedure SQL com base apenas no nome. A semântica documentada em AUD-387 vem de um export estático de SQL; não houve execução nem validação em banco.
- Não confundir a chamada ao binder com a chamada COM anterior no slot `+0x7C`, cujo contrato continua sem resolução.

## Consequência para os projetos

O contrato de comando já documentado em `python_qt/ado_inventory.py` deve ser preservado: `sp_InterrompeRodada`, `ID_Rodada: adInteger/Input/4`. Não criar outro comando nem renomear os adapters C#/Python. Esta auditoria não autoriza executar a procedure, conectar a banco, ou ligar o shell VB6 ao ciclo de vida.

## Segurança

- Somente leitura de arquivos versionados e correlação de evidências.
- Nenhum SQL executado; nenhuma conexão de banco aberta.
- Nenhum executável/DLL/OCX/ActiveX/typelib carregado.
- Nenhuma chave Registry alterada.
- Nenhum build/teste dinâmico alegado.
