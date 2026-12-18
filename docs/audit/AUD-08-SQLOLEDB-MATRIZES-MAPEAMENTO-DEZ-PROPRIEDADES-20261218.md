# AUD-08 — SQLOLEDB: MATRIZES DE MAPEAMENTO E DEZ PROPRIEDADES OLE DB

Data: 18/12/2026  
Branch: `decompiler`  
Base técnica: artefato REV32-BQ, run `50333321646`  
DLL: SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
Base Git anterior: `9bfd628c6eaa1ffe10dee4f084b32e971a2ae6e8`

## 1. Escopo e método

Esta etapa aprofundou a leitura estática de `FUN_753b0106`, `FUN_753b04d7`, `FUN_753b01a4`, `FUN_753b033f`, `FUN_7537fe8b` e dos dados constantes em `DAT_753d7c04`, `DAT_753d7c78` e `DAT_753d7c7c`.

Além do pseudocódigo Ghidra, foram conferidos os bytes da imagem PE original, convertendo VA/RVA para offset bruto com base nas seções do próprio PE. A DLL não foi executada nem carregada.

## 2. Resultado: matriz de dez posições de FUN_753b0106

A função percorre dez registros de stride `0x20C`. Se o byte de flags no offset `+0x1C` contém o bit `0x10`, usa duas coordenadas constantes para localizar o destino:

- grupo: `(&DAT_753d7c78)[i * 2]`;
- posição no grupo: `(&DAT_753d7c7c)[i * 2]`;
- estrutura do grupo: base em `this+0x0C`, stride `0x0C`;
- estrutura de propriedade: deslocamento `+0x18`, stride `0x28`.

Os dez pares efetivamente recuperados dos bytes são:

| Índice do registro | Grupo | Posição no grupo |
|---:|---:|---:|
| 0 | 0 | 5 |
| 1 | 0 | 3 |
| 2 | 0 | 1 |
| 3 | 1 | 6 |
| 4 | 1 | 7 |
| 5 | 0 | 4 |
| 6 | 1 | 0 |
| 7 | 1 | 2 |
| 8 | 1 | 1 |
| 9 | 0 | 0 |

**Interpretação limitada:** os valores são coordenadas de grupo/posição usadas para endereçar uma estrutura de propriedades OLE DB. Ainda não há evidência suficiente para associar cada coordenada a um nome amigável ou a um dos 19 nomes do parser de connection string. Não converter esses índices em `Server`, `Database`, `UID` etc. por semelhança ou ordem.

### 2.1 Comportamento por posição

- Para índices 0 a 8, a função só aplica a string quando ela não está vazia e o bit `0x20` do registro está limpo.
- Para índice 9, há um caso especial: se o bit `0x20` está limpo, fornece a string literal `SSPI`.
- Antes de gravar, chama `Ordinal_9`; a seguir usa `Ordinal_2` para obter o valor textual e grava tipo `8` na estrutura.
- Se `Ordinal_9` falha, a função retorna o HRESULT negativo recebido. Se `Ordinal_2` retorna zero, retorna `0x8007000E` (representado pelo pseudocódigo como `-0x7ff8fff2`).

O caso especial `SSPI` é evidência de tratamento de autenticação integrada no décimo registro, mas não identifica por si só o nome público da propriedade nem o nome COM do método.

## 3. Resultado: tabela de 19 descritores usada na persistência INI

A tabela em `DAT_753d7c04` é percorrida por `FUN_753b033f` com incremento de três elementos de 16 bits, isto é, stride de 6 bytes. O intervalo observado é `0x753d7c04` até antes de `0x753d7c76`, totalizando 19 descritores.

O primeiro WORD de cada descritor é usado como ID da chave: o código calcula `L"Server" + id * 0x14`, selecionando uma das strings da tabela de nomes de connection string. Os dois WORDs seguintes são preservados abaixo como campos auxiliares ainda sem semântica comprovada.

| Ordem | ID da chave | Nome resolvido | Campo auxiliar A | Campo auxiliar B |
|---:|---:|---|---:|---:|
| 0 | 9 | Trusted_Connection | 0 | 1 |
| 1 | 2 | PWD | 0 | 2 |
| 2 | 13 | PersistSensitive | 0 | 3 |
| 3 | 1 | UID | 0 | 5 |
| 4 | 0 | Server | 0 | 6 |
| 5 | 17 | HWND | 0 | 7 |
| 6 | 11 | LCID | 0 | 4 |
| 7 | 5 | Database | 0 | 8 |
| 8 | 12 | Prompt | 0 | 10 |
| 9 | 15 | Timeout | 1 | 0 |
| 10 | 6 | Language | 1 | 1 |
| 11 | 8 | Address | 1 | 2 |
| 12 | 7 | Network | 1 | 3 |
| 13 | 10 | UseProcForPrepare | 1 | 4 |
| 14 | 14 | AutoTranslate | 1 | 5 |
| 15 | 16 | PacketSize | 1 | 6 |
| 16 | 3 | APP | 1 | 7 |
| 17 | 4 | WSID | 1 | 8 |
| 18 | 18 | AttachDBFileName | 0 | 0 |

A associação do nome está fundamentada no ID efetivamente usado pelo cálculo de endereço da string. Os campos auxiliares A/B não são nomeados como grupo e propriedade: embora os valores pareçam coordenadas compactas, a função de escrita analisada usa diretamente o primeiro WORD para selecionar a chave e não consome os outros dois nesse ponto.

A tabela demonstra uma ordem de serialização própria, diferente da ordem numérica dos IDs. Não demonstra, isoladamente, a ordem de precedência dos valores em runtime.

## 4. Relação com a leitura INI e a conversão dos valores

### 4.1 Leitura

`FUN_753b01a4` percorre a mesma família de nomes, obtendo cada chave da seção literal `SQLOLEDB` por meio de `FUN_753cf661`. Quando o valor difere do marcador `##SpecialDefault##`, aplica-o ao registro interno.

Para propriedades cujo tipo é `0x0B`, o código faz comparação textual com a constante booleana e grava o valor booleano tipado diretamente. Para as demais, chama `FUN_753b04d7`.

### 4.2 Conversão e registro

`FUN_753b04d7` localiza o destino usando dois índices (grupo e posição), limpa/atualiza o valor anterior por `Ordinal_9`, aloca/converte a string por `Ordinal_2` e, quando a string não está vazia e o tipo anterior difere de 8, chama `Ordinal_12`. A rotina então define o tipo textual 8 ou retorna o HRESULT de falha.

`FUN_7537fe8b` confirma que os descritores de tipo controlam a representação textual: tipos 2 e 3 são convertidos para decimal; tipo 8 é copiado como string; tipo `0x0B` vira uma das duas strings booleanas constantes. Os bits `0x01`, `0x02` e `0x20` são alterados no registro, mas seu contrato global ainda não está resolvido.

## 5. Limites de identificação

- Os dez pares de `FUN_753b0106` estão recuperados com exatidão, mas os nomes públicos correspondentes ainda não foram demonstrados.
- Os 19 IDs de chave INI foram associados aos nomes pelo cálculo de endereço usado no código.
- Os campos auxiliares dos 19 descritores não receberam semântica presumida.
- `Ordinal_2`, `Ordinal_9` e `Ordinal_12` continuam sem identificação conclusiva. Não há base nesta etapa para atribuir-lhes nomes de métodos COM.
- Não foi recuperada a vtable/interface pública dos wrappers `FUN_753b6698` e `FUN_753b670a`.
- Não foi demonstrado que Sorteio.exe ou Gerencial.exe invoquem esse caminho.

## 6. Próxima investigação

1. Localizar os produtores das estruturas apontadas por `this+0x0C` e `this+0x08`, especialmente os dados de grupo e os descritores de stride `0x10` e `0x28`.
2. Obter xrefs de leitura e escrita para as tabelas de constantes, identificando a origem dos grupos e dos nomes de propriedade.
3. Examinar as vtables e os objetos que contêm os wrappers 6698/670A; só então tentar nomear os contratos COM.
4. Resolver os ordinais por contexto de chamada e layout de interfaces, sem inferir nomes por número.
5. Cruzar o formato INI com os arquivos de configuração do Sorteio/Gerencial apenas quando houver evidência de caminho/chamador comum.

## 7. Estado atualizado

| Item | Estado |
|---|---|
| Tabela de dez pares de destino | Recuperada dos bytes PE |
| Mecanismo de endereçamento grupo/posição | Confirmado estaticamente |
| Caso especial `SSPI` no índice 9 | Confirmado |
| Tabela de 19 descritores INI | Recuperada; stride 6 bytes |
| IDs das 19 chaves e nomes | Associados por cálculo de endereço |
| Campos auxiliares A/B | Valores recuperados; sem semântica atribuída |
| Conversão por `FUN_753b04d7` | Confirmada parcialmente |
| Ordinais COM 2/9/12 | Não resolvidos |
| Nome das dez propriedades OLE DB | Pendente |
| Interface COM pública dos wrappers | Pendente |
| Uso por Sorteio/Gerencial | Pendente |
| Runtime, COM, Registro e SQL | Não executados |

Análise estática somente. Os binários originais e checkpoints permanecem intocados. Nenhuma DLL foi carregada, nenhum objeto COM foi ativado e nenhum Registro ou banco de dados foi alterado.
