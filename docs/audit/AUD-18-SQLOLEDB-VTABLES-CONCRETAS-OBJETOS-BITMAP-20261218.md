# AUD-18 — SQLOLEDB: VTABLES CONCRETAS, OBJETOS-BASE E CICLO DOS BITMAPS

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base verificado: `c5e784ac31076adf9eb5c96259d55da54e92bb82`  
Artefato: workflow `50333321646`, artifact `17243537458`  
DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
Corpus: 1.815 funções Ghidra 12.2

## 1. Escopo e método

Esta etapa resolve parte das vtables usadas pelo reconciliador, distingue objetos com layout semelhante e refina o ciclo das regiões `+0x24` e `+0x28`.

Foram combinados pseudocódigo Ghidra 12.2, referências cruzadas no corpus, leitura dos DWORDs das tabelas em `.rdata` e desassemblagem pontual de entradas sem pseudocódigo individual. O pseudocódigo é saída reconstruída, não fonte original. Nenhuma execução da DLL, ativação COM, alteração do Registro ou conexão SQL foi realizada.

## 2. Vtable do objeto principal — PTR_FUN_753d6090

O construtor `FUN_7537312e` instala `PTR_FUN_753d6090` no início do objeto. O destrutor `FUN_7537d68f` restaura a mesma tabela durante a finalização.

Leitura de `.rdata` em `0x753d6090`:

| Slot | Alvo | Evidência/uso |
|---|---|---|
| `+0x00` | `0x753738ea` | Entrada de destruição/controle. |
| `+0x04` | `0x75371c48` | Encaminha operação ao auxiliar localizado em `this+0x28`, por `FUN_753716da`. |
| `+0x08` | `FUN_75371d61` | Consulta `FUN_75371c59(this+0x28)`; em condição específica encaminha chamada ao slot `+0x0c`. |
| `+0x0c` | `FUN_7537d673` | Finalização por `FUN_7537d68f`, com liberação condicional. |
| `+0x10` | `FUN_7538720c` | Encaminha a `FUN_75374dd1` com GUID `DAT_753da078` e dados internos. |
| `+0x14` | nulo | Sem alvo nesta posição. |
| `+0x18` | `FUN_75371d34` | Wrapper que encaminha os argumentos à interface em `*(this+4)+0x24`, usando o slot zero da vtable interna. |
| `+0x1c` | `FUN_75371c35` | Wrapper que encaminha chamada ao slot `+0x04` da interface interna. |
| `+0x20` | `FUN_75371d4e` | Wrapper que encaminha chamada ao slot `+0x08` da mesma interface. |

`FUN_75371dbf` usa os slots `+0x08`, `+0x0c`, `+0x10` e `+0x1c`; `FUN_75371f92` usa `+0x18`. Para instâncias construídas por `FUN_7537312e`, os cinco alvos estão resolvidos. Parte do contrato é delegada a uma interface aninhada em `*(this+4)+0x24`, não diretamente à classe externa.

## 3. Subobjeto em +0x10c — PTR_FUN_753d6160

`FUN_7537312e` constrói um subobjeto em `this+0x10c` por meio de `FUN_7537331d`. Essa função chama `FUN_7537174d`, inicializador comum do layout, zera o bloco em `+0x34) com tamanho `0x54) e instala `PTR_FUN_753d6160`.

Entradas relevantes da tabela:

| Slot | Alvo |
|---|---|
| `+0x04` | `FUN_7537178d` |
| `+0x08` | `FUN_75371ef2` |
| `+0x0c` | `0x75371f2e` |
| `+0x10` | `FUN_753ccb36` |
| `+0x14` | `0x753734c4` |
| `+0x18` | `0x7537351c` |
| `+0x1c` | `0x753873a8` |
| `+0x20` | `0x753734e2` |

`FUN_75371ef2` compara GUIDs de 16 bytes no vetor apontado por `this+0x08`, usando a quantidade em `this+0x04), e retorna o índice encontrado por parâmetro de saída. `FUN_753ccb36` retorna verdadeiro quando o descritor em `param+0x0c) corresponde ao sentinela `DAT_753d8770) ou quando `param+0x1c == 2).

`FUN_7537dbcf` chama diretamente `FUN_75371dbf` sobre `param_1+0x10c`. Isso confirma que o subobjeto implementa o contrato de reconciliação com uma vtable própria, diferente da vtable externa `PTR_FUN_753d6090`.

## 4. Variantes auxiliares — PTR_FUN_753d9e60 e PTR_FUN_753d9e88

As rotinas `FUN_753cb184` e `FUN_753cacd7` alocam objetos de `0x2c) bytes, inicializam o layout com `FUN_7537174d` e instalam `PTR_FUN_753d9e60`. Outro caminho instala `PTR_FUN_753d9e88`.

Ambas compartilham:
- `+0x04`: `FUN_7537178d`;
- `+0x08`: `FUN_75371ef2`;
- `+0x0c`: `0x75371f2e`;
- `+0x10`: `FUN_753ccb36`.

Diferem nas operações específicas:
- `PTR_FUN_753d9e60): `+0x14` = `FUN_753a76f8`, `+0x18` = `FUN_753a7755`, `+0x1c` = `FUN_753a77a0`, `+0x20` = `FUN_753a771b`.
- `PTR_FUN_753d9e88): `+0x14` = `0x753cbe0e`, `+0x18` = `FUN_753cbe6b`, `+0x1c` = `0x753cbea8`, `+0x20` = `0x753cbe31`.

`FUN_753cbdbf` é chamado sobre a instância com vtable `PTR_FUN_753d9e88`, após `FUN_7537174d). Executa a inicialização do layout e, quando solicitado, limpa o bit zero da primeira linha por `FUN_753cbde5`.

A desassemblagem de `0x753cbe0e` mostra escrita de valores de saída `1`, ponteiro `0x753d9e50) e `2`, seguida de retorno zero. A entrada `0x753cbe31` foi localizada e parcialmente desassemblada, mas sua semântica integral não foi nomeada nesta etapa.

As tabelas 9e60 e 9e88 são variantes concretas do layout inicializado por `FUN_7537174d), não a vtable externa do objeto principal. A igualdade dos primeiros slots não autoriza fundir as classes nem presumir equivalência dos callbacks.

## 5. Layout compartilhado do objeto de bitmap

`FUN_7537174d(this,param)` inicializa em zero os campos `+0x04`, `+0x08`, `+0x0c`, `+0x10`, `+0x14`, `+0x18`, `+0x20`, `+0x24) e `+0x28); `+0x1c) recebe o argumento. A vtable inicial é `PTR_FUN_753d9f10`, substituída pelo construtor derivado.

`FUN_7537178d` materializa:
- `+0x04): quantidade de grupos;
- `+0x08): metadados de grupo;
- `+0x0c): vetor de grupos;
- `+0x20): largura/quantidade usada no cálculo das linhas;
- `+0x24): primeira região alocada;
- `+0x28): segunda região alocada.

As duas regiões recebem o mesmo tamanho: `width * group_count * 4` bytes. O objeto é um contêiner com layout compartilhado entre diferentes implementações virtuais; não foi identificado um nome de negócio para essa classe.

## 6. Ciclo confirmado das regiões +0x24 e +0x28

### 6.1 Região +0x24

- `FUN_7537178d` aloca a região.
- No caminho de cópia, copia `source+0x24` para `this+0x24`.
- `FUN_753cbde5` calcula o DWORD por linha e posição e limpa o bit correspondente.
- `FUN_753cbdbf` chama `FUN_753cbde5(this,0,0)` quando o argumento de reset é diferente de zero.

A única chamada direta localizada para `FUN_753cbde5` continua sendo a de `FUN_753cbdbf`.

### 6.2 Região +0x28

- `FUN_7537178d` aloca a região.
- `FUN_75371a97` zera integralmente `this+0x28), com tamanho `width * group_count * 4`.
- `FUN_7537178d` chama `FUN_75371a97` nos caminhos de inicialização e cópia.
- `FUN_753a7031` copia `source+0x28` para `destination+0x28), com o mesmo tamanho calculado. Também percorre os grupos e copia `record+0x0c) quando o valor de origem não é zero.

`FUN_753a7031` é chamada em caminhos condicionados a resultados especiais, incluindo `FUN_75373db1`, `FUN_753c10ac` e `FUN_753c14f0`.

### 6.3 Subobjeto +0x10c e fluxo de consulta

O subobjeto em `param_1+0x10c) é inicializado por `FUN_7537331d`. `FUN_75373db1` chama `FUN_75371a97(param_1+0x10c)` no início do fluxo e, em caminhos de resultado especial, chama `FUN_753a7031` para copiar a região `+0x28) e os estados dos registros.

`FUN_7537dbcf` usa o mesmo subobjeto como receptor de `FUN_75371dbf`. Isso conecta a estrutura de grupos/registros ao fluxo de preparação de consulta, mas não atribui significado de domínio aos bits.

### 6.4 Limite da busca por acessos

Foram confirmados os acessos da família de objeto pelas funções identificadas acima. A busca textual por expressões como `this+0x24` ou `this+0x28` também retorna dezenas de funções que usam offsets iguais em objetos sem relação demonstrada. Esses resultados foram excluídos da correlação por não haver prova de identidade do objeto-base.

Não está provado que todos os consumidores inline possíveis tenham sido encontrados. A conclusão limita-se às referências diretas, pseudocódigos e caminhos de objeto identificados.

## 7. Matriz consolidada de objetos e vtables

| Objeto/contexto | Construtor/instalador | Vtable | Papel observado |
|---|---|---|---|
| Objeto principal | `FUN_7537312e` | `PTR_FUN_753d6090` | Objeto externo do reconciliador; delega métodos à interface interna. |
| Subobjeto em `this+0x10c` | `FUN_7537331d` | `PTR_FUN_753d6160` | Grupos, descritores e regiões bitmap; receptor de reconciliação em `FUN_7537dbcf`. |
| Auxiliar variante A | `FUN_7537174d` + instalação em `FUN_753cb184`/`FUN_753cacd7` | `PTR_FUN_753d9e60` | Objeto temporário com callbacks específicos. |
| Auxiliar variante B | `FUN_7537174d` + instalação no caminho de `FUN_753cb184` | `PTR_FUN_753d9e88` | Objeto temporário que recebe inicialização/reset de bitmap e reconciliação. |

## 8. Matriz de confiança

| Conclusão | Confiança | Evidência |
|---|---|---|
| Vtable 753d6090 pertence ao objeto construído por FUN_7537312e | Alta | Escrita de vptr no construtor e dump de .rdata |
| Slots 08/0c/10/18/1c dessa tabela estão resolvidos | Alta | DWORDs de .rdata, pseudocódigo e desassemblagem dos wrappers |
| Subobjeto +0x10c usa vtable 753d6160 | Alta | Construtor FUN_7537331d e referências em FUN_7537dbcf/FUN_75373db1 |
| Vtables 9e60 e 9e88 são variantes do layout inicializado por FUN_7537174d | Alta | Inicialização comum e instalações explícitas de vptr |
| +0x24 é copiado e tem bit limpo pontualmente | Alta | FUN_7537178d e FUN_753cbde5 |
| +0x28 é zerado e também copiado | Alta | FUN_75371a97, FUN_7537178d e FUN_753a7031 |
| Semântica de negócio dos bits | Pendente | Consumidores semânticos conclusivos ainda não localizados |
| Identidade pública das classes/contratos | Pendente | Símbolos e documentação de domínio ausentes |

## 9. Pendências para REV32-BQ-R15

1. Resolver entradas ainda sem pseudocódigo individual (`0x75371f2e`, `0x753cbea8`, `0x753734c4`, `0x7537351c`, `0x753873a8)) por desassemblagem e análise de chamadas.
2. Determinar os contratos completos da interface interna em `*(this+4)+0x24`.
3. Examinar os leitores dos estados `record+0x0c) e as condições de cópia de `FUN_753a7031`.
4. Identificar produtores/consumidores de cada bit das duas regiões sem inferir semântica apenas pela posição.
5. Correlacionar GUIDs e IDs de grupo com os descritores estáticos, mantendo AUD-08 como hipótese não provada até evidência direta.

## 10. Preservação e integridade

- ZIP: 2.853.953 bytes; SHA-256 `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`.
- DLL: 545.040 bytes; SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.
- Nenhum binário ou checkpoint foi alterado.
- Nenhuma rotina foi executada; análise exclusivamente estática.
- Documento limitado à engenharia reversa, auditoria técnica e análise de software legado.
