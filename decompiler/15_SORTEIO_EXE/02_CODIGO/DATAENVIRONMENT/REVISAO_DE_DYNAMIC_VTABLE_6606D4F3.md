# Rastreamento do call site 6606D4F3 e receptor dinâmico

Base 69bbb3596d2cb9633e4f41a317ad85f116067fe4; runtime blob 794c35890febf980e4d86402a72bb58d83139110. Desmontagem x86 alinhada.

## Correção da classificação

6606D4F3 NÃO é endereço de vtable nem início de método. É a instrução CALL [EAX+30h] dentro da função 6606D477. A mesma função chama [EAX+34h] em 6606D4D7; ambas recebem o valor 2Dh e um ponteiro local. O endereço solicitado anteriormente identifica um call site para slot +30h.

## Cadeia de chamadores e receptor

- 6606D477: função com RET 0Ch; call sites +34h (6606D4D7) e +30h (6606D4F3).
- 6605AF0C: único chamador direto encontrado de 6606D477. Passa duas vezes o ponteiro guardado em [EBP+8] da rotina 6605AE3D.
- 6605AE3D: EDI recebe [EBP+8]; no caminho de sucesso chama 6606D477 com EDI e [EBP+8], isto é, o mesmo ponteiro resolvido.
- 66064895: único chamador direto encontrado de 6605AE3D, dentro de 6606484B.
- 6606484B: obtém o objeto-base em [ESI+34h]; quando não nulo e o bit [ESI+26h]&2 está limpo, chama 660A5D65 com esse ponteiro. O retorno de 660A5D65 é passado a 6605AE3D como o objeto que depois recebe os calls +34h/+30h.

Assim, o receptor efetivo dos calls em 6606D4D7/6606D4F3 é o ponteiro dinâmico retornado por 660A5D65, não uma vtable estática em 6606D4F3.

## O que permanece aberto

O objeto retornado por 660A5D65 é resolvido a partir de metadados/tabela do objeto-base, mas seu IID/interface exata ainda não foi comprovada. Os offsets +30h/+34h são slots de uma vtable dinâmica. Não atribuir ITypeInfo, IDispatch ou outro IID apenas pela semelhança dos offsets; validar o GUID e o contrato dos métodos. O valor 2Dh é o identificador passado aos dois métodos.

## Próximo passo

Rastrear a origem e o IID do objeto em [ESI+34h], resolver a tabela que 660A5D65 consulta e confrontar os contratos dos slots +30h/+34h com a TypeLib aplicável. O rótulo anterior “vtable 6606D4F3” fica substituído por “call site dinâmico slot +30h”.


## Errata de associação com IStream

O receiver dinâmico retornado por 660A5D65 é o objeto no qual são chamados os slots +34h/+30h; o IStream criado por 66054C60/66053E8B é passado como argumento local [EBP-8], não deve ser confundido com o receiver. Separadamente, MSDERUN.DLL contém o IStream wrapper com vtable compatível em 57212778 e os contratos Load/Init da TypeLib. Isso não altera a conclusão de que 6606D4F3 é CALL [EAX+30h], não endereço de vtable. A ligação entre esse call site e o stream do descriptor 0040D8FC continua por provar.
