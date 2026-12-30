# AUD-422 — Validação do contexto Resume, callback TLS e limites de pilha

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Runtime:** MSVBVM60.DLL 6.00.9782

## 1. Objetivo

Consolidar o que a desmontagem permite afirmar sobre o caminho de fallback de `__vbaResume`, o callback `0x660E3FD3) e a tabela de destinos. A análise usa as instruções observadas em 0x660E3FD3–0x660E4119 e não executa a DLL.

## 2. Callback 0x660E3FD3: manutenção de limite de pilha via TLS

O callback:
1. obtém o valor associado ao TLS index `0x6610EE7C) via `TlsGetValue`;
2. lê o DWORD em `[TLS_context+0x44]`;
3. calcula um limite alinhado a página a partir desse valor;
4. compara o endereço de pilha local com a margem constante `0x600);
5. se a condição de margem exigir ajuste, chama a API indireta em IAT `0x66001148), passando flags e endereço local;
6. se a chamada retorna sucesso, volta a obter o contexto TLS e zera `[TLS_context+0x44]).

O contrato da API em `0x66001148) ainda não foi identificado; não atribuir nome ou comportamento específico. A rotina demonstra manutenção de um limite/estado de pilha associado ao TLS, mas não identifica a natureza do mecanismo de baixo nível além dos argumentos e efeitos observados.

## 3. Caminho de fallback em 0x660E40F6

A sequência:
- chama `0x660D8F25) e recebe o DWORD de ErrorInfo;
- grava esse DWORD em `[resume_context+0x10]);
- carrega o ponteiro aninhado `[resume_context+0x0C]);
- prepara o callback `0x660E3FD3);
- passa o DWORD em `[nested+0x04]) ao dispatcher `0x66103DAC).

Isso é distinto dos helpers:
- `0x660E4038): seleciona `[table + index*4 + 4]);
- `0x660E4063): seleciona `[table + index*4]).

O fallback usa o DWORD de ErrorInfo como valor de contexto/argumento e usa separadamente `[nested+0x04]) como destino fornecido ao dispatcher. A distinção de operandos é explícita; o DWORD TLS não é usado diretamente como endereço de destino nesse callsite.

## 4. Tabela de pares em 0x660E408D

O dispatcher alternativo:
- obtém `nested = [context+0x0C]);
- obtém a tabela em `[nested+0x10]);
- lê a contagem no primeiro DWORD;
- percorre registros de 8 bytes iniciando em `table+4);
- compara a chave do registro com `[context+0x14]);
- em caso de correspondência, seleciona o segundo DWORD do registro como destino;
- se não encontra, mantém destino zero e ativa o bit 1 de `[context+0x10]);
- chama `0x66103DAC) com destino, endereço de retomada calculado e callback `0x660E3FD3).

Este é um caminho de busca por chave em tabela de pares (chave, destino). Não se atribuem nomes de negócio à chave, à tabela ou ao destino.

## 5. Correção de interpretação do caminho TLS

O mesmo índice TLS `0x6610EE7C) dá acesso a um contexto que contém, entre outros, o subbloco ErrorInfo em `+0x78) e o campo usado pelo callback de pilha em `+0x44). Isso não significa que esses campos pertençam ao mesmo subobjeto: são offsets distintos do contexto TLS principal.

A evidência permite distinguir:
- `TLS_context+0x78): subbloco de ErrorInfo, com callback em `+0x18) e código em `+0x1C);
- `TLS_context+0x44): estado consultado pelo callback de manutenção de pilha;
- `resume_context+0x0C): ponteiro aninhado usado para buscar índices e tabelas de destino.

## 6. Próxima prioridade

Identificar a API importada em `0x66001148) e rastrear quem inicializa/escreve `TLS_context+0x44). Depois, reconstruir a origem do ponteiro `resume_context+0x0C) e os escritores das tabelas `nested+0x10) e `nested+0x14), preservando a distinção entre a tabela de pares do dispatcher alternativo e os arrays usados pelos helpers -1/-2.

## 7. Limites e segurança

- Desmontagem estática da DLL 6.00.9782.
- Nenhuma execução/carregamento de Sorteio.exe, MSVBVM60.DLL ou OCX/ActiveX.
- Nenhum acesso ao banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
