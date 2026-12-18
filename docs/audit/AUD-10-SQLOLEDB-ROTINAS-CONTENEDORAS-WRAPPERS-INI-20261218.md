# AUD-10 — SQLOLEDB: ROTINAS CONTENEDORAS DOS WRAPPERS INI

Data: 18/12/2026  
Branch: `decompiler`  
Base técnica: artefato REV32-BQ, run `50333321646`  
DLL: SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
HEAD de referência: `95f3f6fd2b77fd60d5fbb2c25edee089c536cb77`

## 1. Objetivo e método

A etapa REV32-BQ-R5 voltou aos bytes PE da seção `.text` para recuperar o contexto dos dois `CALL rel32` identificados no AUD-09:

- `0x753b6423 -> 0x753b6698`;
- `0x753b64f8 -> 0x753b670a`.

Foi usada desassemblagem x86 do arquivo original, com VMA conforme a tabela de seções PE. A imagem é PE32 x86, `.text` em VA `0x75371000`, tamanho `0x6359A`, arquivo offset `0x2000`. A conversão VA/RVA foi conferida com o cabeçalho da seção. Não houve execução ou carregamento da DLL.

## 2. Primeira rotina contenedora — início em 0x753b636c

O bloco de instruções iniciado em `0x753b636c` contém o call site `0x753b6423`. O início é sustentado pelo padrão de prólogo EH/stack-cookie e pelo fluxo de saída que converge para o retorno em `0x753b63c9`.

### 2.1 Fluxo observado

1. Obtém o objeto interno em `this+4` e incrementa a referência do objeto em `internal+8`.
2. Chama `FUN_753b6685`; essa rotina retorna o bit `0x10` do campo `internal+0x68` quando o estado em `internal+4` é 1.
3. Se o bit consultado está ativo, retorna `0x80040e52`.
4. Se o argumento de saída é nulo, retorna `0x800300fc`.
5. Calcula o tamanho de uma string recebida e aloca um buffer Unicode por uma chamada indireta na interface global `DAT_753e24b8`, slot `+0x0C`.
6. Chama `FUN_753b6698(this, argumento)`, que, conforme AUD-07/AUD-09, importa as propriedades da seção `SQLOLEDB` do arquivo INI.
7. Em caso de sucesso, chama `FUN_753b6657`, atualiza o ponteiro interno em `this+8` e chama a função indireta armazenada em `DAT_753d5510`, passando o ponteiro e o argumento recebido.
8. Em caso de falha, libera a referência e propaga o HRESULT.

### 2.2 Interpretação segura

O caminho combina uma verificação de estado/flag, preparação de buffer Unicode, importação de propriedades INI e atualização de um valor associado ao objeto. A chamada indireta em `DAT_753d5510` não foi resolvida para uma interface/método nomeado; portanto, não atribuímos à rotina um nome público nem a classificamos como método COM específico.

## 3. Segunda rotina contenedora — início em 0x753b646d

O bloco iniciado em `0x753b646d` contém o call site `0x753b64f8`. Seu fluxo termina no retorno `0x753b655b`; o padrão de prólogo EH/stack-cookie indica início de rotina nesse endereço.

### 3.1 Fluxo observado

1. Obtém o objeto interno por `this+4` e incrementa a referência do objeto em `internal+8`.
2. Inicializa o estado de erro e prepara o contexto de alocação.
3. Se o argumento de string é nulo, seleciona o ponteiro armazenado em `this+8`.
4. Chama `FUN_753b670a(this, string)), wrapper que chama `FUN_753b033f` quando o estado interno é 1.
5. `FUN_753b033f` exporta as propriedades para a seção `SQLOLEDB` em arquivo INI, usando arquivo temporário e substituição conforme AUD-07.
6. Após sucesso, se os argumentos de controle correspondentes estão presentes, chama `FUN_753b6657`, atualiza `this+8` e chama a mesma função indireta `DAT_753d5510`.
7. Em falha, libera os recursos e propaga o HRESULT; o caminho sem string de entrada usa o valor previamente armazenado em `this+8`.

### 3.2 Interpretação segura

O segundo bloco é o caminho complementar ao primeiro: encaminha uma string ao wrapper de exportação INI e, sob condições adicionais, atualiza o valor armazenado no objeto. A semântica exata dos parâmetros de controle e do callback indireto continua pendente.

## 4. Relação entre os dois blocos

| Evidência | Bloco 0x753b636c | Bloco 0x753b646d |
|---|---|---|
| Wrapper chamado | `FUN_753b6698` | `FUN_753b670a` |
| Operação do wrapper | Leitura/importação INI | Escrita/exportação INI |
| Estado interno | Consultado via `FUN_753b6685` | Referência mantida; guarda no wrapper |
| Campo `this+8` | Atualizado após sucesso | Usado como fallback e atualizado após sucesso |
| Função indireta comum | `DAT_753d5510` | `DAT_753d5510` |
| Nome público da rotina | Não resolvido | Não resolvido |

Os dois call sites pertencem a blocos executáveis com prólogos e epílogos próprios, não a uma única função de alto nível já nomeada no manifesto de pseudocódigos. Por isso, os endereços de início são registrados como limites estruturais inferidos da desassemblagem, e não como nomes oficiais do Ghidra.

## 5. Referências globais ainda não resolvidas

- `DAT_753e24b8`: objeto/interface usado para alocar buffer por chamada indireta no slot `+0x0C`.
- `DAT_753d5510`: slot de importação de `MSVCRT.wcscpy`. Isso identifica a chamada indireta após a atualização de `this+8` como cópia de string Unicode, não como método COM.
- `DAT_753d5518`: slot de importação de `MSVCRT.wcslen`. Isso identifica o cálculo do comprimento da string nos dois blocos.
- `DAT_753d5430`: slot de importação de `OLEAUT32.dll` pelo ordinal 201, identificado como `SetErrorInfo` nas tabelas de exports consultadas. Nos blocos examinados, o código passa dois argumentos zero (`SetErrorInfo(0, NULL)`), compatível com a limpeza da informação de erro da thread.
- `DAT_753e24b8`: instância de uma implementação interna de `IMalloc`. A vtable em `0x753d87e0` implementa os slots padrão de `IUnknown` e `IMalloc`; o método `QueryInterface` compara explicitamente os IIDs de `IUnknown` e `IMalloc`, incluindo o GUID `00000002-0000-0000-C000-000000000046`. O construtor `FUN_7537eafb` instala essa vtable e inicializa a referência em 1.
- `DAT_753e2494`: ponteiro separado obtido por chamada a `CoGetMalloc(1, &DAT_753e2494)`, isto é, o alocador COM do contexto de memória 1. Não deve ser confundido com a instância de implementação própria em `DAT_753e24b8`.

### 5.1 Evidência estrutural da implementação IMalloc

- `FUN_7537eae7` atribui a `DAT_753e24b8` o objeto criado por `FUN_7537eafb`.
- `FUN_7537eafb` chama `FUN_7537eb19(8)`, instala a vtable `0x753d87e0` e inicializa o contador de referência em `+0x04` com 1.
- O método em `0x753b4dad` é `QueryInterface`: compara o IID recebido com `DAT_753da318` e `DAT_753da398`. Os bytes das constantes são, respectivamente, IID_IUnknown `00000000-0000-0000-C000-000000000046` e IID_IMalloc `00000002-0000-0000-C000-000000000046`.
- O slot `+0x04` aponta para `0x7537f267`, que incrementa o contador em `this+4` por `FUN_753716da` (AddRef).
- O slot `+0x08` aponta para `FUN_75389c63`, que decrementa o contador por `FUN_75371c59` e, ao atingir zero, chama o destrutor pelo slot `+0x24` (Release).
- O slot `+0x0C` aponta para o thunk `0x753714e1`, que chama `FUN_753713bf(DAT_753e2af8, 0, tamanho)` (Alloc).
- O slot `+0x10` aponta para `0x75381260`, thunk para `FUN_75381276`, que usa `HeapReAlloc` no heap associado ao bloco (Realloc).
- O slot `+0x14` aponta para o thunk `0x75371c8f`, que chama `FUN_75371ca1(DAT_753e2af8, ponteiro)` (Free).
- O slot `+0x18` aponta para `0x753b4d8e`, que retorna `0xFFFFFFFF` (GetSize não disponível para os blocos consultados).
- O slot `+0x1C` aponta para `0x753b4d94`, que retorna 0 para ponteiro nulo e `0xFFFFFFFF` para não nulo (DidAlloc, sem classificação positiva individual).
- O slot `+0x20` aponta para `0x753b4d9f`, que encaminha para `FUN_753b4eb5` (HeapMinimize).
- A rotina de inicialização separada chama `CoGetMalloc(1, &DAT_753e2494)`; esse é o alocador COM obtido do sistema, separado da implementação própria `DAT_753e24b8`.

A combinação do IID_IMalloc literal no QueryInterface com os slots padrão e a semântica dos métodos comprova que `DAT_753e24b8` implementa a interface COM `IMalloc`; não é apenas uma vtable parecida.

A identificação dos slots `DAT_753d5510` e `DAT_753d5518` foi cruzada com a tabela de importação PE: ambos pertencem a `MSVCRT.dll`, respectivamente `wcscpy` e `wcslen`. O slot `DAT_753d5430` pertence a `OLEAUT32.dll` e importa ordinal 201, identificado como `SetErrorInfo`. A função é chamada com `(0, NULL)` nos blocos examinados. A vtable de `DAT_753e24b8` e seu QueryInterface confirmam a implementação de `IMalloc`. A implementação `IMalloc` é um objeto COM interno da DLL. Ela é distinta do alocador COM obtido do sistema em `DAT_753e2494`. A presença de outras chamadas por ponteiro impede concluir que o conjunto de chamadas diretas esgota o grafo.

## 6. Consequência para a auditoria

O AUD-09 registrou corretamente os dois endereços de chamada, mas deixou os chamadores sem identificação. Este documento acrescenta os blocos contenedores e seus fluxos, preservando a distinção entre:
- endereços de início inferidos por prólogo/epílogo;
- destinos diretos confirmados por `CALL rel32`;
- funções com pseudocódigo formal no manifesto;
- chamadas indiretas ainda sem resolução.

Não se afirma que os dois blocos sejam métodos públicos de uma interface específica, nem que Sorteio.exe ou Gerencial.exe os invoquem.

## 7. Próximas verificações

1. Mapear a implementação interna `IMalloc` e o heap particionado por TLS, agora documentados no AUD-11.
2. Identificar os métodos adicionais da vtable após o contrato padrão `IMalloc`.
3. Verificar os metadados de recursos e strings que possam ligar os dois blocos a nomes de propriedades, sem inferência por proximidade.
4. Recuperar no Ghidra os limites formais dessas rotinas e comparar com os limites estruturais inferidos pela desassemblagem.
5. Manter separados os estudos da DLL e dos executáveis consumidores até haver evidência de ligação.

## 8. Estado e preservação

| Item | Estado |
|---|---|
| Call site `0x753b6423` | Confirmado; destino `FUN_753b6698` |
| Bloco contenedor em `0x753b636c` | Limite inferido por prólogo/epílogo |
| Call site `0x753b64f8` | Confirmado; destino `FUN_753b670a` |
| Bloco contenedor em `0x753b646d` | Limite inferido por prólogo/epílogo |
| Caminho de importação INI | Confirmado estaticamente |
| Caminho de exportação INI | Confirmado estaticamente |
| Implementação IMalloc em 0x753e24b8 | Confirmada por IID_IMalloc, QueryInterface e slots da vtable |
| Vtable IMalloc em 0x753d87e0 | Slots 0x00–0x20 mapeados; extensões internas a partir de 0x24 |
| DAT_753e2494 | IMalloc do sistema obtido por CoGetMalloc(1) |
| Nome público dos dois blocos | Não resolvido |
| Uso direto por Sorteio/Gerencial | Não demonstrado |

Análise estática apenas. A desassemblagem é derivada dos bytes da DLL; o pseudocódigo Ghidra continua sendo saída reconstruída, não fonte original. Nenhuma DLL foi executada/carregada, nenhum objeto COM foi ativado, e nenhum arquivo, Registro ou banco de dados foi alterado. Binários originais e checkpoints permanecem intocados.
