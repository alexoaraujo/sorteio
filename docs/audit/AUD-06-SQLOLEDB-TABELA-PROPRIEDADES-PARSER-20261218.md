# AUD-06 — SQLOLEDB: TABELA DE PROPRIEDADES E PARSER DA STRING DE CONEXÃO

Data: 18/12/2026  
Branch: `decompiler`  
Base técnica: artefato REV32-BQ, run `50333321646`  
Identidade do alvo: SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## 1. Conclusão estática

A inspeção dos pseudocódigos Ghidra e da região UTF-16 da DLL recuperou uma tabela de 21 nomes de propriedades e o parser associado em `FUN_7537ff6b` (VA `0x7537ff6b`). O parser é chamado durante a preparação de configuração em `FUN_7537fc14` (VA `0x7537fc14`).

A tabela contém 19 identificadores canônicos (0 a 18) e dois aliases adicionais: `Net` aponta para o identificador 7 (`Network`) e `Addr` aponta para o identificador 8 (`Address`). A leitura é estática e específica da DLL versão declarada `07.01.0819`; não implica que todo consumidor OLE DB exponha cada propriedade, nem que o programa Sorteio utilize todas elas.

## 2. Tabela recuperada

Os nomes foram extraídos diretamente da tabela UTF-16, com stride de `0x28` bytes. O WORD final de cada registro fornece o identificador de propriedade.

| Slot da tabela | Nome | ID de propriedade | Relação |
|---:|---|---:|---|
| 0 | `Server` | 0 | Canônico |
| 1 | `UID` | 1 | Canônico |
| 2 | `PWD` | 2 | Canônico |
| 3 | `APP` | 3 | Canônico |
| 4 | `WSID` | 4 | Canônico |
| 5 | `Database` | 5 | Canônico |
| 6 | `Language` | 6 | Canônico |
| 7 | `Network` | 7 | Canônico |
| 8 | `Address` | 8 | Canônico |
| 9 | `Trusted_Connection` | 9 | Canônico |
| 10 | `UseProcForPrepare` | 10 | Canônico |
| 11 | `LCID` | 11 | Canônico |
| 12 | `Prompt` | 12 | Canônico |
| 13 | `PersistSensitive` | 13 | Canônico |
| 14 | `AutoTranslate` | 14 | Canônico |
| 15 | `Timeout` | 15 | Canônico |
| 16 | `PacketSize` | 16 | Canônico |
| 17 | `HWND` | 17 | Canônico |
| 18 | `AttachDBFileName` | 18 | Canônico |
| 19 | `Net` | 7 | Alias de `Network` |
| 20 | `Addr` | 8 | Alias de `Address` |

A tabela estática também confirma os aliases pelo identificador final compartilhado, não apenas por semelhança textual.

## 3. Contrato observado em FUN_7537ff6b

Assinatura reconstruída pelo Ghidra:

`undefined4 __cdecl FUN_7537ff6b(wchar_t *connectionText, int propertyRecords)`

Comportamento observado no pseudocódigo:

1. Recebe texto UTF-16 e percorre pares separados por ponto e vírgula.
2. Procura o separador `=` para separar chave e valor; um segmento sem `=` ou com `;` antes do separador causa retorno zero.
3. Compara a chave sem diferenciar maiúsculas/minúsculas (`_wcsicmp`) com os 21 nomes da tabela.
4. A chave precisa ter menos de `0x13` caracteres para entrar na busca.
5. Para propriedades reconhecidas, usa o ID canônico para selecionar um registro com stride `0x20c` bytes.
6. Se o bit `0x02` do WORD de flags do registro estiver limpo, atualiza flags e copia o valor; se o bit estiver marcado, o bloco de cópia é ignorado.
7. Valores entre chaves (`{...}`) são tratados como um segmento delimitado por `}`; o fechamento e o separador seguinte são validados.
8. O valor copiado é limitado a `0x104` WCHAR (260 unidades UTF-16) e recebe terminador nulo.
9. Retorna 1 ao concluir o percurso; retorna 0 em condições de sintaxe inválida observadas.

Não foi inferida semântica adicional para cada flag de registro. Em particular, a condição do bit `0x02` não deve ser reduzida à regra simplista “primeira ocorrência vence” sem rastrear a origem e o ciclo de vida dos flags.

## 4. Integração no fluxo de configuração

Em `FUN_7537fc14`:

- O bloco de configuração é inicializado com `memset`.
- Diversas chamadas a `FUN_7537fe8b` preenchem registros de propriedades a partir de outra estrutura de entrada.
- Se o campo de presença em `iVar2 + 0x180` estiver ativo, o ponteiro de texto em `iVar2 + 0x188` é entregue a `FUN_7537ff6b`.
- Se o parser retornar zero, o código chama `FUN_753b1d4b(..., 0x9e02, ...)` e retorna `0x80004005` (E_FAIL).

Isso estabelece uma ligação estática entre o parser da string e o caminho de preparação da configuração do provider. Não estabelece que o cliente Sorteio passe por esse ramo em uma execução real.

## 5. Separação entre parser e persistência de propriedades

Também foram observadas funções distintas:

- `FUN_753b01a4`: percorre a tabela de nomes `Server + index * 0x14`, consulta valores via `FUN_753cf661` e trata resultados em registros de propriedade.
- `FUN_753b033f`: percorre registros de propriedade, cria um nome temporário e chama rotinas `FUN_753cf7a7` e `FUN_753cfa1f` para operações sobre valores associados ao provider `SQLOLEDB`.
- `FUN_753b6698` e `FUN_753b670a`: wrappers que chamam, respectivamente, `FUN_753b01a4` e `FUN_753b033f` sob um ramo de estado interno.

O contrato completo das rotinas auxiliares ainda precisa de xrefs e análise de parâmetros. Não classificar essas rotinas como gravação definitiva no Registro ou como arquivo de configuração sem confirmar os destinos das chamadas e os argumentos de baixo nível.

## 6. Evidências e endereços prioritários

| VA | Função | Evidência |
|---|---|---|
| `0x7537ff6b` | Parser da string | Varredura de pares chave/valor, lookup dos 21 nomes e cópia para registros |
| `0x7537fc14` | Preparação da configuração | Chama o parser com `iVar2+0x188`; trata falha `0x9e02` |
| `0x753b01a4` | Leitura/consulta de propriedades | Usa `SQLOLEDB` e nomes da tabela |
| `0x753b033f` | Caminho auxiliar de propriedades | Percorre a tabela, prepara caminho temporário e chama helpers |
| `0x753b6698` | Wrapper | Encaminha para `FUN_753b01a4` |
| `0x753b670a` | Wrapper | Encaminha para `FUN_753b033f` |

Arquivos-fonte do readback no artefato: `decompiled-all/functions/0x7537ff6b.c`, `0x7537fc14.c`, `0x753b01a4.c`, `0x753b033f.c`, `0x753b6698.c` e `0x753b670a.c`; strings UTF-16 em `strings-utf16le-offsets.txt`.

## 7. Próximas verificações técnicas

1. Rastrear todos os chamadores de `FUN_7537fc14` e a origem da estrutura `iVar2), confirmando em quais interfaces o texto de conexão é fornecido.
2. Identificar o produtor e o consumidor dos 19 registros `0x20c), incluindo flags, inicialização e precedência entre propriedades.
3. Correlacionar os IDs 0–18 com os descritores OLE DB/DBPROP_INIT e com os DISPIDs/TypeLib disponíveis, sem presumir que os IDs internos sejam DISPIDs.
4. Resolver as chamadas `FUN_753cf661`, `FUN_753cf7a7`, `FUN_753cfa1f` e `FUN_753b02ca` antes de atribuir semântica de Registro, arquivo ou persistência.
5. Correlacionar as propriedades com os caminhos de conexão observados em Sorteio.exe/Gerencial.exe, distinguindo strings do provider de parâmetros efetivamente enviados pelo aplicativo.

## 8. Estado

| Escopo | Estado |
|---|---|
| Execução REV32-BQ | `SUCCESS` |
| Identidade da DLL contra branch atual | Reconciliada por Git blob SHA |
| Tabela de 21 nomes | Recuperada estaticamente |
| IDs canônicos 0–18 | Recuperados |
| Aliases Net/Addr | Confirmados pelos IDs 7/8 |
| Parser chave/valor | Pseudocódigo e chamada identificados |
| Ciclo de vida/semântica de flags | Parcial |
| Persistência/Registro | Não certificada |
| Runtime/COM/SQL | Não executados |
| Uso efetivo pelo Sorteio | Pendente de correlação |

Este marco amplia a evidência do provider sem modificar a DLL original, sem executar código nativo e sem alterar Registro ou bancos.
