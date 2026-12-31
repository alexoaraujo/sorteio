# AUD-809 — Reavaliação dos callsites VarAnd, VarCmpEq e R8Var — 2026-12-31

## Escopo e proveniência

Reexaminar as discrepâncias de AUD-808 com desmontagem estática. Fonte: decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt na branch audit/dbbingo-origem-2004-20261215, blob SHA-1 9ba3bf684baa6ad6703d36af49556887785a3179. Runtime: artefatos estáticos recovery-MSVBVM60-DLL-disassembly.zip, capstone.asm e objdump.asm. Nenhum binário foi executado ou carregado.

## 1. VarAnd em 00495115 — contagem resolvida

O callsite contém:

    00495107 call dword ptr [004012F0] ; chamada anterior associada a VarCmpEq
    0049510D push eax                  ; resultado anterior, terceiro argumento de VarAnd
    0049510E lea eax, [ebp-0x98]
    00495114 push eax                  ; segundo argumento
    00495115 call dword ptr [00401204] ; VarAnd

O wrapper runtime em 661095C9 executa três pushes de argumentos e termina com ret 0x0C. A leitura anterior de AUD-808 — apenas dois DWORDs novos — estava incompleta: push eax em 0049510D também é argumento da chamada VarAnd. Há três DWORDs preparados, compatíveis com o wrapper e sua limpeza de 12 bytes. A divergência de contagem está resolvida. Isso não atribui nomes semânticos definitivos às posições nem prova o significado lógico dos VARIANTs.

## 2. 660D9962 — não é wrapper independente demonstrado

A desmontagem mostra instruções em 660D9962 dentro de um fluxo maior iniciado antes desse endereço; ali ocorre uma chamada indireta de vtable (call [ecx+8]). Portanto, não é correto descrever 660D9962 isoladamente como wrapper autônomo. O mapeamento do slot IAT 004012F0 para o símbolo registrado continua sendo evidência de nome do import, mas a interpretação do ABI deve considerar o ponto de entrada e o fluxo completo. Não se acrescenta conclusão sobre coerções ou semântica de comparação.

## 3. R8Var em 0049632B — segundo DWORD ainda sem explicação

Callsite:

    00496320 lea edx, [ebp-0xCC]
    00496326 push edx
    00496327 lea eax, [ebp-0x58]
    0049632A push eax
    0049632B call dword ptr [004012D4]
    00496331 sub esp, 8
    00496334 fstp qword ptr [esp]

Entrada runtime: 660E431E configura a tabela e salta para 660E42C7. O dispatcher cria frame, lê [ebp+8], obtém o VARTYPE e seleciona o handler. Os handlers normais convergem em 660E46A0, com leave; ret 4. Assim, o dispatcher consome um ponteiro e retorna o resultado em ST0.

No callsite, o último ponteiro empilhado (endereço local [ebp-0x58]) ocupa [ebp+8] na entrada. O ponteiro anterior ([ebp-0xCC]) fica na posição seguinte da pilha. ret 4 limpa apenas o argumento mais próximo do retorno; o DWORD anterior permanece depois do retorno. O chamador então reserva oito bytes e grava ST0 com fstp qword ptr [esp].

Conclusão limitada: o ponteiro consumido pelo dispatcher está identificado; o segundo DWORD não é lido pelo dispatcher examinado. Ainda não foi provado se ele é mantido para consumidor posterior, se integra a contrato externo de pilha ou se a associação do slot IAT precisa de correção. Não classificá-lo como argumento semântico de R8Var.

## 4. Estado de resolução

| Item | Resultado | Estado |
|---|---|---|
| VarAnd 00495115 | Resultado em EAX mais dois endereços locais: três argumentos | Contagem confirmada |
| Wrapper VarAnd 661095C9 | Três argumentos e ret 0x0C | Compatível |
| 660D9962 | Dentro de fluxo maior; wrapper autônomo não demonstrado | Descrição corrigida |
| R8Var dispatcher 660E431E | Lê [ebp+8] e despacha pelo VARTYPE | Confirmado |
| Segundo DWORD do callsite R8Var | Não consumido pelo dispatcher examinado | Pendente |
| Semântica dos VARIANTs | Não inferida | Pendente |

## 5. Impacto nos projetos C# e Python

Nenhuma alteração semântica foi aplicada ao parser, ao projeto C# ou ao projeto Python. A contagem de argumentos VarAnd orienta a próxima modelagem de ABI, mas não basta para definir o comportamento lógico sem fechar a proveniência e os tipos dos operandos. Para R8Var, não criar contrato de dois argumentos. Preservar a evidência do segundo DWORD e reconstruir o ESP até o consumidor posterior.

## 6. Próximas verificações

1. Resolver o fluxo de pilha entre 0049632B e os consumidores seguintes, identificando quando o DWORD remanescente é removido ou reutilizado.
2. Conferir o slot IAT 004012D4 contra o inventário PE original e o endereço de entrada real do runtime.
3. Revisar o prólogo e todos os caminhos que chegam a 00495107 para atribuir tipos e posições aos operandos, sem inferir semântica pelo nome.
4. Só depois criar testes de ABI/fixtures e considerar alterações C#/Python.

## Salvaguardas

Análise exclusivamente estática. Nenhum EXE/DLL/OCX/TypeLib executado ou carregado; nenhuma ativação COM; nenhum acesso/escrita em banco; nenhuma reconstrução de algoritmo de credenciais. Originais preservados. Nenhum merge realizado.

## Conclusão

AUD-809 resolve a aparente falta do terceiro argumento em VarAnd: ele é o valor retornado pela chamada anterior e empilhado em 0049510D. Também corrige a descrição de 660D9962, que não deve ser tratado como wrapper autônomo. Em R8Var, o dispatcher consome o ponteiro mais próximo do retorno e limpa quatro bytes; o segundo DWORD permanece sem consumidor comprovado. A implementação semântica C#/Python continua bloqueada até essa proveniência ser fechada.
