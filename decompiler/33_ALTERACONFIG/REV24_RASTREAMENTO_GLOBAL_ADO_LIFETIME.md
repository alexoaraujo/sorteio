# REV24 — rastreamento do global ADO e ciclo de vida

Data: 2026-12-17  
Branch: `decompiler`  
Escopo: PE original `Sorteio.exe`, mapas A/B, `qryBINGO.bas`, TypeLib ADO 2.5.  
Método: análise estática; nenhum executável ou objeto COM iniciado.

## 1. Conclusões

1. `0x004DC0A8` é um global que recebe a instância criada pelo helper `__vbaNew2`.
2. A criação é lazy: cada bloco testa o global contra zero e só chama o helper se ainda estiver nulo.
3. O descritor passado é sempre `0x00419654`; o CLSID referenciado em `0x00419644` é ADO `Connection`.
4. O campo `+8` do descritor aponta para IID `_Connection` (`00000550-0000-0010-8000-00AA006D2EA4`), não para `Connection15`.
5. O Main usa slots comuns às interfaces `_Connection` e `Connection15` até `State`. O IID `Connection15` em `0x00418F44` está correlacionado aos checks/calls, mas não é o IID do campo +8 do descritor.
6. A varredura dos mapas estáticos mostra muitas rotinas consumidoras do mesmo global; não há evidência de instâncias independentes criadas para cada operação.
7. O cleanup explícito do global não foi localizado. Isso não prova ausência de liberação pelo runtime VB6 no encerramento do processo.

## 2. Estrutura de inicialização lazy

Padrão do Main, VA `0x004ACCAB`:

```asm
004ACCAB  cmp  [004DC0A8], 0
004ACCB2  jnz  004ACCD0
004ACCB4  push 004DC0A8
004ACCB9  push 00419654
004ACCBE  call [0040129C]   ; __vbaNew2
004ACCC4  mov  [local], 004DC0A8
004ACCCE  jmp  ...
004ACCD0  mov  [local], 004DC0A8
```

A forma do bloco é consistente: testa o ponteiro global; quando nulo, solicita criação pelo helper e entrega o endereço do global como destino; em ambos os ramos, copia o endereço global para variável local.

## 3. Cobertura dos mapas PE

Foram examinados `PE_MAP_A_1..A_4` e `PE_MAP_B_1..B_6`.

- 60 guardas de criação condicional aparecem nos mapas A/B analisados.
- Cada bloco é representado pelo conjunto de quatro instruções: CMP do global, PUSH do destino, MOV local após criação, MOV local no ramo de reutilização.
- Os mapas contêm 240 linhas correspondentes a esses quatro elementos por bloco.
- Os sites estão distribuídos por múltiplos módulos/procedimentos, não apenas pelo Main.
- `PE_MAP_B_6` não acrescentou referências ao global.

No export `qryBINGO.bas`:
- 17 procedimentos contêm referências a `0x004DC0A8`;
- 120 linhas de instrução mencionam esse global;
- há cópias para variáveis locais de tamanhos diferentes, conforme o frame de cada procedimento.

Os 60 sites são contagem do corpus PE_MAP A/B, enquanto os 17 procedimentos e 120 linhas são contagem do export `qryBINGO.bas`; não somar esses números como se fossem a mesma população.

## 4. IID real no descritor

Bytes do descritor em `0x00419654`:

| Offset | Valor | Interpretação |
|---|---:|---|
| +0x00 | `00000000` | campo ainda não classificado |
| +0x04 | `00419644` | ponteiro para CLSID |
| +0x08 | `00418EB4` | ponteiro para IID `_Connection` |
| +0x0C | `00418E94` | ponteiro para metadados ainda não classificados |
| +0x10 em diante | bytes ASCII/UTF-16 e outros campos | semântica integral pendente |

GUIDs validados:
- CLSID em `0x00419644`: `00000514-0000-0010-8000-00AA006D2EA4` — coclasse ADO `Connection`.
- IID em `0x00418EB4`: `00000550-0000-0010-8000-00AA006D2EA4` — interface `_Connection`.
- IID em `0x00418F44`: `00000515-0000-0010-8000-00AA006D2EA4` — interface `Connection15`.

A TypeLib ADO 2.5 mostra que `_Connection` e `Connection15` compartilham o prefixo da vtable até os membros usados pelo Main. Os offsets observados:
- `+0x24`: put `ConnectionString`;
- `+0x50`: `Open`;
- `+0x84`: put `Provider`;
- `+0x88`: get `State`.

A interface `_Connection` ainda expõe `Cancel` no slot `+0x90`; esse slot não foi observado no fluxo Main estudado.

## 5. Cópias locais e liberação

O export de código mostra atribuições do global para variáveis locais e chamadas de helpers de gerenciamento de objetos VB6, incluindo `__vbaObjSetAddref`, `__vbaFreeObj` e `__vbaFreeObjList`. Exemplo no procedimento `Proc_11_0_49EF10`:
- cria ou reutiliza `0x004DC0A8`;
- copia a referência para variável local;
- ao sair de escopos, libera variáveis temporárias com `__vbaFreeObj` / `__vbaFreeObjList`.

Esses frees locais não demonstram liberação do global. A busca nas linhas dos mapas A/B não encontrou uma sequência explícita que passe o endereço `0x004DC0A8` a um helper de free nem um store explícito de zero no global. A criação helper recebe o endereço do global como out/destination; a implementação de ownership do helper e o cleanup de módulo/processo ainda precisam ser analisados.

## 6. Limite importante sobre __vbaNew2

O relatório anterior `REVISAO_DE_NEW2_FACTORY.md` descreve um ObjectInfo diferente:
- descriptor `0x0040EDDC`;
- global `0x004DC064`;
- metadados de classe VB6 e caminhos de fábrica específicos.

Esses resultados não podem ser transferidos automaticamente para o descritor `0x00419654` e global `0x004DC0A8`. A exportação `__vbaNew2` é a mesma (IAT `0x0040129C`, ordinal 340 do runtime em VA `0x660D9CAF`), mas o layout e a semântica de cada descriptor precisam ser validados separadamente.

## 7. Estado

| Questão | Estado |
|---|---|
| Global destino da criação | Confirmado: `0x004DC0A8` |
| Padrão de criação lazy | Confirmado |
| Reutilização por múltiplos procedimentos | Confirmada |
| Quantidade de guardas nos mapas A/B analisados | 60 |
| CLSID da coclasse | Confirmado |
| IID apontado em descriptor +8 | Confirmado: `_Connection` |
| IID Connection15 nos metadados de chamadas | Confirmado, distinto do IID +8 |
| Semântica de +0 e +0x0C e campos seguintes | Pendente |
| Ownership interno de `__vbaNew2` para este descriptor | Pendente |
| Release/cleanup do global no encerramento | Pendente |
| Relação com `conBingo` do DataEnvironment | Não demonstrada |
| Conexão SQL efetiva | Não testada |

## 8. Próximas ações P0

1. Reconstruir o layout do descriptor `0x00419654` por comparação com descriptors COM equivalentes do próprio PE, sem importar o layout de `0x0040EDDC`.
2. Disassemblar o caminho de `__vbaNew2` no runtime `VB6 runtime`, seguindo a exportação ordinal 340 e a estrutura específica recebida.
3. Identificar as rotinas de encerramento de módulo/projeto e procurar cleanup dos globals COM.
4. Separar o Release de variáveis locais do Release da referência global.
5. Rastrear o caminho de `conBingo` do DataEnvironment e verificar se existe qualquer atribuição ou QI que prove compartilhamento de instância.

## 9. Segurança e limites

Nenhum executável foi executado; nenhum objeto COM foi ativado; nenhuma conexão SQL foi tentada; nenhum registro do Windows foi alterado. Nenhuma credencial foi exibida ou extraída.
