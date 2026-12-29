# AUD-381 — Proveniência do argumento enviado ao slot COM +0x7B4

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Fonte:** `original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`  
**Frame:** `Proc_15_38_4D0750`, VA `0x004D0750`  
**Método:** leitura estática do fonte desassemblado e correlação com o contrato ADO já recuperado em AUD-365/AUD-366.

## 1. Sequência observada

No callsite:

- `0x004D13C8–0x004D13CE`: prepara e empilha o endereço de `arg_8 + 0x70`, usado como endereço de entrada `@Id_Rodada` no binder `0x0049EF10`.
- `0x004D13CF`: chama o binder ADO `0x0049EF10`.
- `0x004D13D4`: atualiza o marcador local de tratamento de erro.
- `0x004D13DB–0x004D13DE`: executa `LEA EAX,[EBP-0x24]` e empilha o endereço da variável local `var_24`.
- `0x004D13DF–0x004D13E8`: carrega o ponteiro de interface do objeto `arg_8`, empilha `arg_8` como `this` e chama o slot de vtable em `[EDX+0x7B4]`.
- `0x004D13EE`: segue para o próximo marcador local.
- `0x004D13F5`: chama `rtcDoEvents`.

O binder anterior recebe quatro parâmetros de saída. Pelo contrato ADO recuperado em AUD-365, o terceiro output é `Cartela` (ADO `adVarChar`, tamanho 255), e AUD-366 documenta seu copyback VB6 por `__vbaStrVarMove` / `__vbaStrMove`. A variável local `var_24` é o destino correspondente a esse output no frame.

## 2. O que está comprovado

1. O slot é chamado no próprio objeto de formulário recebido em `arg_8`.
2. O callsite passa exatamente um endereço de variável local, `&var_24`, além do ponteiro `this`.
3. `var_24` é o local associado ao output `Cartela` recuperado pelo binder ADO imediatamente anterior.
4. A chamada acontece antes de `rtcDoEvents`.
5. O callsite está no frame `0x004D0750`, em `0x004D13E8`.

## 3. O que permanece desconhecido

- IID/interface COM associada ao slot.
- Nome/ordinal simbólico do membro.
- Tipo formal do argumento (por exemplo, ByRef String, Variant ou outra representação compatível).
- Implementação chamada e efeito concreto na interface visual.
- Se o método executa desenho, atualização de controle, armazenamento ou encaminhamento adicional.

A forma do callsite, isoladamente, não autoriza nomear o membro como método de atualização da cartela nem afirmar que a chamada atualiza o controle `Bilhete`. A existência do controle `Cartela15.ctrlCartela15 Bilhete` no designer do formulário é evidência contextual, não prova de que o slot +0x7B4 o invoca.

## 4. Próximas verificações seguras

1. Localizar a typelib/interface binária correspondente ao objeto de formulário e mapear o índice de vtable 0x7B4 (offset em bytes) a um membro declarado.
2. Correlacionar o IID com a classe coclass e o typelib original, sem registrar nem carregar OCX/ActiveX.
3. Só então tipar o argumento e implementar a operação equivalente em C# e Python.
4. Enquanto isso, manter a fronteira como adaptador não resolvido; não simular o método COM desconhecido.

## 5. Segurança e limites

A análise foi estática, usando o fonte desassemblado recuperado. Não executou `Sorteio.exe`, não carregou ou registrou OCX/ActiveX, não acessou banco e não executou SQL/DML. Nenhuma alteração foi feita em `main`.
