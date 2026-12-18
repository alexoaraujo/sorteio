# AUD-11 — SQLOLEDB: IMPLEMENTAÇÃO IMALLOC E HEAP PARTICIONADO POR TLS

Data: 18/12/2026  
Branch: `decompiler`  
Base: artefato REV32-BQ, run `50333321646`  
DLL: SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
HEAD de partida: `d8d0b1887f1bb0fb6fb8d1f33e8a07e9a345fccb`

## 1. Objetivo

Documentar a implementação de alocação de memória observada em `SQLOLEDB.DLL`, esclarecer a identidade COM de `DAT_753e24b8`, mapear a vtable e reconstruir o heap interno usado pelos métodos `Alloc`, `Realloc` e `Free`.

A análise foi feita estaticamente sobre os bytes PE e pseudocódigos REA/Ghidra. Nenhuma DLL foi executada ou carregada.

## 2. Conclusão principal — DAT_753e24b8 implementa IMalloc

A estrutura apontada por `DAT_753e24b8` é uma implementação COM interna de `IMalloc`, e não apenas um objeto com slots semelhantes.

Evidências independentes:

1. A vtable instalada em `FUN_7537eafb` é `0x753d87e0`.
2. O método no slot zero, `0x753b4dad`, implementa `QueryInterface`.
3. `QueryInterface` compara o IID recebido com duas constantes de 16 bytes:
   - `DAT_753da318`: `00000000-0000-0000-C000-000000000046` (IID_IUnknown).
   - `DAT_753da398`: `00000002-0000-0000-C000-000000000046` (IID_IMalloc).
4. Em caso de correspondência, devolve o próprio objeto e chama o método no slot `+0x04` para incrementar a referência.
5. A sequência de slots seguintes corresponde à interface padrão `IMalloc`: AddRef, Release, Alloc, Realloc, Free, GetSize, DidAlloc e HeapMinimize.

Portanto, a classificação de `DAT_753e24b8` como implementação COM de `IMalloc` está confirmada pela constante IID_IMalloc literal e pelo comportamento de QueryInterface.

## 3. Vtable recuperada em 0x753d87e0

| Offset | Destino | Contrato IMalloc | Evidência |
|---:|---|---|---|
| `+0x00` | `0x753b4dad` | QueryInterface | Compara IID_IUnknown e IID_IMalloc |
| `+0x04` | `0x7537f267` | AddRef | Incrementa `this+4` via `FUN_753716da` |
| `+0x08` | `0x75389c63` | Release | Decrementa via `FUN_75371c59`; destrói no zero |
| `+0x0C` | `0x753714e1` | Alloc | Encaminha para `FUN_753713bf` |
| `+0x10` | `0x75381260` | Realloc | Encaminha para `FUN_75381276`, que usa `HeapReAlloc` |
| `+0x14` | `0x75371c8f` | Free | Encaminha para `FUN_75371ca1` |
| `+0x18` | `0x753b4d8e` | GetSize | Retorna `0xFFFFFFFF` |
| `+0x1C` | `0x753b4d94` | DidAlloc | Retorna 0 para nulo e `0xFFFFFFFF` para não nulo |
| `+0x20` | `0x753b4d9f` | HeapMinimize | Encaminha para `FUN_753b4eb5` |

A tabela continua depois do contrato padrão:

| Offset | Destino | Observação |
|---:|---|---|
| `+0x24` | `0x75389c89` | Destrutor/rotina de finalização chamada no caminho de Release |
| `+0x28` | `0x753b4383` | Wrapper de destruição com liberação opcional |
| `+0x2C` | `0x7537178d` | Rotina adicional de objeto |
| `+0x30` | `0x75371ef2` | Busca de GUID em coleção |
| `+0x34` | `0x75371f2e` | Método adicional; corpo não recuperado |
| `+0x38` | `0x753ccb36` | Predicado de estado |
| `+0x3C` | `0x753b43aa` | Método adicional; corpo não recuperado |
| `+0x40` | `0x753b4407` | Conversão/consulta de atributo |
| `+0x44` | `0x753b445e` | Método adicional; corpo não recuperado |
| `+0x48` | `0x753b43cd` | Método adicional; corpo não recuperado |

Os métodos após `+0x20` são extensões internas da mesma tabela. Não pertencem ao contrato público padrão de `IMalloc`; seus nomes semânticos devem permanecer descritivos até análise adicional.

## 4. Construção e ciclo de vida do objeto

### 4.1 Construção

- `FUN_7537eae7` atribui a `DAT_753e24b8` o resultado de `FUN_7537eafb`.
- `FUN_7537eafb` solicita 8 bytes por `FUN_7537eb19(8)`.
- `FUN_7537eb19` encaminha a alocação para `FUN_753713bf(DAT_753e2af8, 0, 8)`.
- Após alocação bem-sucedida, o construtor instala a vtable `0x753d87e0` e inicializa o contador de referências em `+0x04` com 1.
- `FUN_75389c63` implementa o decremento de referência; quando chega a zero, chama o método de finalização pelo slot `+0x24`.

### 4.2 Separação entre os dois alocadores

| Símbolo | Origem | Papel |
|---|---|---|
| `DAT_753e24b8` | Construído internamente por `FUN_7537eafb` | Implementação própria de `IMalloc`, apoiada pelo heap interno |
| `DAT_753e2494` | Resultado de `CoGetMalloc(1, &DAT_753e2494)` | Interface `IMalloc` obtida do COM/OLE para o contexto de memória 1 |
| `DAT_753e2af8` | Resultado de `FUN_7537e9b0(2,0,0)` | Gerenciador de heap particionado utilizado pela implementação própria |

Não confundir a implementação interna `DAT_753e24b8` com a interface de alocação COM obtida via `CoGetMalloc` em `DAT_753e2494`.

## 5. Heap particionado e seleção por TLS

### 5.1 Inicialização

`FUN_7537138a` trata os estados de inicialização/encerramento:

- No caminho de inicialização (`param_2 == 1`), chama `TlsAlloc` e guarda o índice em `DAT_753e2b00`.
- Em seguida cria o gerenciador por `FUN_7537e9b0(2, 0, 0)` e armazena o ponteiro em `DAT_753e2af8`.
- No caminho de encerramento (`param_2 == 0` e `param_3 == 0`), chama `FUN_753b4e45` para destruir os heaps e depois `TlsFree`.

### 5.2 Criação de heaps

`FUN_7537e9b0`:

1. Resolve `TryEnterCriticalSection` por `GetProcAddress`; se não estiver disponível, usa um fallback interno.
2. Quando o terceiro argumento é zero, obtém o número de processadores por `GetSystemInfo` e define a quantidade de heaps como `dwNumberOfProcessors + 3`.
3. Cria o heap principal por `HeapCreate`.
4. Aloca a estrutura de controle do gerenciador e inicializa uma seção crítica.
5. Cria heaps adicionais, cada um com sua própria seção crítica.
6. Mantém contadores e estruturas por heap em registros com stride `0x234`.

Na chamada observada `FUN_7537e9b0(2,0,0)`, a quantidade de heaps decorre do número de processadores informado pelo sistema mais três. A análise não executou essa chamada; é uma leitura dos argumentos e dos ramos do código.

### 5.3 Alloc

O thunk em `0x753714e1` encaminha para `FUN_753713bf(DAT_753e2af8, 0, tamanho)`.

A rotina:

- calcula tamanho arredondado para alinhamento de 8 bytes, acrescido de cabeçalho de 8 bytes;
- usa o índice TLS para escolher/percorrer os heaps particionados;
- para classes pequenas (tamanho ajustado abaixo de `0x3F9`), consulta listas livres por classe;
- tenta obter um bloco livre com operação atômica;
- quando não encontra bloco reutilizável, entra na seção crítica e usa `HeapAlloc`;
- grava no cabeçalho do bloco o contexto do heap e o índice de classe;
- atualiza TLS e zera o conteúdo somente quando a flag correspondente está ativa.

### 5.4 Realloc

O thunk em `0x75381260` encaminha para `FUN_75381276`.

A rotina recupera o heap a partir do cabeçalho imediatamente anterior ao ponteiro do usuário, calcula o novo tamanho alinhado, entra na seção crítica correspondente e chama `HeapReAlloc`. Atualiza o metadado de classe do bloco e retorna o novo endereço, ou zero em falha.

### 5.5 Free

O thunk em `0x75371c8f` encaminha para `FUN_75371ca1`.

A rotina:

- recupera o cabeçalho em `ponteiro-8`;
- recupera o heap/registro de origem e o índice da classe;
- atualiza o índice TLS para o heap de origem;
- tenta devolver blocos pequenos a uma lista livre por classe usando operação atômica;
- quando o bloco não pertence a uma classe reutilizável ou a inserção não ocorre, usa `HeapFree` sob a seção crítica do heap;
- atualiza contadores internos.

### 5.6 HeapMinimize

O slot `+0x20` encaminha para `FUN_753b4eb5`, que percorre os heaps registrados e consulta/atualiza medidas internas antes de chamar rotinas de heap. A operação é compatível com o papel de minimização de `IMalloc`; os efeitos exatos de cada chamada Win32 devem ser mantidos no nível de implementação até a revisão integral do corpo.

## 6. Modelo de arquitetura recuperado

```text
DAT_753e24b8
  └── objeto COM interno (IMalloc)
      ├── vtable 0x753d87e0
      │   ├── QueryInterface / AddRef / Release
      │   ├── Alloc  ──> FUN_753713bf
      │   ├── Realloc ─> FUN_75381276
      │   ├── Free ────> FUN_75371ca1
      │   └── GetSize / DidAlloc / HeapMinimize
      └── DAT_753e2af8
          └── gerenciador de múltiplos heaps
              ├── heap 0 + seção crítica
              ├── heap 1 + seção crítica
              ├── ...
              ├── heap N + seção crítica
              └── listas livres por classe e índice TLS

DAT_753e2494
  └── IMalloc independente obtido por CoGetMalloc(1)
```

## 7. Limites e ressalvas

- A identidade `IMalloc` de `DAT_753e24b8` está confirmada pelo IID literal e pelo QueryInterface, não inferida apenas pela forma da vtable.
- O número efetivo de heaps depende do valor retornado por `GetSystemInfo` no ambiente de execução; não foi medido.
- A implementação tem extensões privadas após os slots padrão de `IMalloc`; não atribuir nomes públicos a elas sem mais evidência.
- O significado detalhado de `GetSize`/ `DidAlloc` é limitado pelos retornos constantes observados.
- O pseudocódigo REA/Ghidra é reconstruído e não corresponde a fonte original.
- Não foi testada a compatibilidade em runtime nem a concorrência do gerenciador.

## 8. Estado e preservação

| Item | Estado |
|---|---|
| IID_IUnknown | Confirmado por bytes GUID |
| IID_IMalloc | Confirmado por bytes GUID |
| QueryInterface | Confirmado |
| Slots padrão IMalloc | Mapeados de `+0x00` a `+0x20` |
| Implementação interna `DAT_753e24b8` | Confirmada como IMalloc |
| Alocador COM do sistema `DAT_753e2494` | Origem `CoGetMalloc(1)` documentada |
| Heap particionado `DAT_753e2af8` | Criação, TLS, Alloc, Realloc e Free documentados |
| Número de heaps em runtime | Não medido |
| Extensões privadas após `+0x20` | Parcialmente mapeadas |

Análise estática apenas. Nenhuma DLL foi executada/carregada, nenhum objeto COM foi ativado, e nenhum arquivo, Registro ou banco de dados foi alterado. Os binários originais e checkpoints permanecem intocados.
