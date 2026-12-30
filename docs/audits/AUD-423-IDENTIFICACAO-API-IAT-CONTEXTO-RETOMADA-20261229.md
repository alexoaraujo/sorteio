# AUD-423 — Identificação da API indireta no callback de retomada do MSVBVM60

Data: 2026-12-29  
Escopo: análise estática da cópia empacotada de `MSVBVM60.DLL` (versão candidata 6.00.9782).  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Resultado confirmado

A referência de importação em VA `0x66001148` resolve para:

- DLL: `KERNEL32.dll`
- Símbolo: `VirtualProtect`
- IAT VA: `0x66001148`

A tabela de imports da PE também identifica os slots adjacentes: `0x66001144 = VirtualAlloc` e `0x6600114C = FlushInstructionCache`. A identificação decorre dos nomes de importação, não da execução da DLL.

## Limite da conclusão

A identificação da API não basta para concluir que o callback `0x660E3FD3` altera proteção de uma região específica, nem para nomear essa região como pilha, código de retomada ou tabela de destinos. A tentativa de obter uma janela de instruções contextual por desassemblagem estática não produziu saída utilizável nesta execução; portanto, não se atribuem argumentos, tamanho, flags ou resultado à chamada.

A relação entre essa referência de IAT e o callback permanece a ser confirmada por decodificação das instruções e validação dos limites da seção PE. A presença do import na tabela não prova, isoladamente, que esse callback o invoque.

## Próximos passos

1. Confirmar a instrução CALL/JMP que referencia a IAT `0x66001148` e seu limite de função.
2. Reconstruir os argumentos de `VirtualProtect` nos registradores/stack imediatamente antes da chamada.
3. Identificar os endereços de retorno e os escritores/leitores de `TLS_context+0x44`.
4. Manter separada essa trilha de proteção de memória da tabela de destinos de `__vbaResume(-1/-2)` até prova de identidade estrutural.

## Segurança e integridade

Análise somente de metadados PE/imports. Nenhum EXE, DLL ou OCX legado foi executado ou carregado. Nenhum banco foi acessado, nenhuma procedure/SQL foi executada, nenhum DML foi realizado. Nenhuma alteração em `main`, merge ou promoção de branch.
