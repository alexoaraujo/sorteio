# AUD-28 — SQLOLEDB: REV32-BQ-R24, contrato de FUN_75387424 e filtros GUID

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R24  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Artefato:** `rea-sqloledb-rev32-bq-50333321646-1`, artifact ID `17243537458`  
**Método:** leitura direta dos pseudocódigos `FUN_75387424`, `FUN_75376ae9`, continuação `FUN_7539caf9`, `FUN_7537f92e`, `FUN_75371ab0` e funções de bitmap.  
**Escopo:** engenharia reversa e auditoria estática de software legado; nenhum binário executado, nenhuma ativação COM, alteração do Registro ou conexão a banco.

## 1. Contrato concreto de FUN_75387424

Assinatura decompilada:

```c
uint __thiscall FUN_75387424(
    void *this,
    undefined4 param_1,
    int param_2,
    int param_3,
    byte param_4
)
```

O parâmetro `param_1` não participa da lógica de decisão observada. O resultado depende de `param_2`, `param_3`, `param_4` e de dois estados externos.

### 1.1 Caminho sem o bit 0x20

Quando `(param_4 & 0x20) == 0`, a função só retorna zero se todas as condições forem verdadeiras:

- `param_2 == 0`;
- `param_3 == 6`;
- o WORD em `*(int *)(*(int *)(this+0x0c)+8) + 0x250` é zero.

Se qualquer condição falhar, retorna `0x80004005` (E_FAIL).

No chamador `FUN_75376ae9`, `param_2` é passado como zero, `param_3` recebe o índice extraído do descritor (`descriptor >> 20`) e `param_4` recebe `descriptor & 0x30`. Assim, para as chamadas observadas com opção `0x10), a validação é restrita ao índice de registro 6 e ao WORD fixo em base+0x250.

### 1.2 Caminho com o bit 0x20

Quando `(param_4 & 0x20) != 0`, o retorno é:

- zero se o byte localizado por `*(byte *)(*(int *)(*(int *)(this+0x2c)+0x108)+0xb4)+0x12dc` for pelo menos 7;
- `0x80004005` se esse byte for menor que 7.

A forma de acesso é uma cadeia de ponteiros; o pseudocódigo não permite nomear semanticamente os objetos intermediários. A condição numérica é, contudo, explícita.

### 1.3 Consequência para o campo baixo do descritor

O campo baixo não deve ser descrito como um conjunto uniforme de bits independentes. O subcampo `descriptor & 0x30` é passado como opção de validação:
- `0x10`: cai no caminho sem bit 0x20;
- `0x20`: cai no caminho de limiar global;
- `0x30`: também cai no caminho de limiar global, pois contém o bit 0x20.

A interpretação funcional de `0x10` e `0x20` está agora sustentada. Os demais bits baixos continuam governando os ramos de `FUN_75376ae9`, sem nomes semânticos definitivos.

## 2. Grafo de chamadas e continuação

A rotina principal `FUN_75376ae9` chama `FUN_75387424` em dois ramos de registro:

1. quando o DWORD inicial do registro é 1, o WORD em `record+0x20` é -1 e o bit `0x02` do descritor está ativo;
2. no outro tipo de registro, quando `record+0x20 == -1` e o bit `0x08` está ativo.

No segundo ramo, falha negativa aciona a continuação `FUN_7539caf9`, que prossegue a iteração e pode marcar flags/estado do registro. O primeiro ramo marca os bits de resultado e atualiza os contadores do grupo.

Os quatro contadores por grupo estão em `this + group*0x0c + 0x38`, `+0x3a`, `+0x3c` e `+0x3e`. A rotina zera os quatro antes de processar cada grupo e incrementa cada um em ramos distintos. Não se atribuem nomes de domínio a esses contadores.

## 3. DAT_753d8408: ampliação do grafo de uso do GUID

Além da comparação de 16 bytes feita por `FUN_75371ab0`, a função `FUN_7537f92e` compara GUIDs de elementos de uma lista de propriedades com:
- `DAT_753d8408`;
- `DAT_753d7ff8`;
- `DAT_753d8028`;
- e, em outro ramo, `DAT_753d8428`.

Quando o GUID de uma entrada é igual a `DAT_753d8408`, o caminho de filtragem:
- percorre a lista de propriedades dessa entrada;
- grava estado 6 no campo +8 de cada registro com stride `0x34`;
- em outro ramo, percorre propriedades com stride 0x34 e aplica tratamento especial a IDs como `0x09` e `0xa0`.

Isso vincula `DAT_753d8408` a um caminho de tratamento de listas de propriedades, não apenas à tabela de tokens `DAT_753d7660`. Ainda não revela o nome textual do GUID nem o nome do property set. A associação permanece por identidade de bytes/endereço.

## 4. Limites da resolução dos 12 tokens

A busca integral no conjunto de 1.501 pseudocódigos não forneceu uma tabela textual de nomes para os tokens:
`0x75cd, 0x75cf, 0x75d1, 0x75d2, 0x7617, 0x75d4, 0x75d5, 0x75dc, 0x75d9, 0x75dd, 0x75db, 0x75d3`.

Os tokens permanecem DWORDs da tabela `DAT_753d7660`. A função `FUN_75371ab0` usa o DWORD 0 (ID/chave) para limpar bits no bitmap passado, e o DWORD 1 permanece o token associado. Não há base suficiente para associá-los a nomes de constantes OLE DB ou nomes de propriedades específicos.

O uso do GUID em `FUN_7537f92e` permite restringir a investigação aos metadados de listas de propriedades que passam por esse caminho. A próxima etapa é correlacionar a construção dos registros de stride 0x34, seus IDs e os tokens, sem assumir equivalência entre ID e token.

## 5. Revisão da matriz dos bitmaps

A análise direta das rotinas confirma:

| Operação | +0x24 | +0x28 |
|---|---|---|
| Alocação | `FUN_7537178d` | `FUN_7537178d` |
| Inicialização/zeragem | caminho de inicialização parcial conhecido; ainda falta fechar todos os bytes | `FUN_75371a97` zera o bloco calculado |
| Escrita individual | `FUN_753cbde5` limpa um bit | `FUN_753b6fd9` liga um bit |
| Chamada de escrita | `FUN_753cbdbf` chama o limpador | `FUN_75376bef` chama o ligador |
| Cópia | caminho de cópia em inicialização do objeto | `FUN_753a7031` copia o bloco inteiro |
| Consulta | `FUN_75371f2e` (identificação anterior) | consumidor final ainda não isolado |

A cópia de `FUN_753a7031` tem tamanho `this+0x20 * this+0x04 * 4` e depois sincroniza estados não nulos dos registros, percorrendo grupos/linhas e registros com stride `0x28`. Portanto, a função é um sincronizador de máscara e estados, não um leitor final que interprete os bits.

A rotina `FUN_753cbde5` calcula o endereço em `this+0x24 + width_dwords*row*4 + (index>>5)*4` e limpa o bit. `FUN_753b6fd9` faz a operação OR equivalente no bloco `+0x28`. Essa simetria fecha a forma aritmética dos escritores individuais dos dois blocos.

## 6. Estado e próximos passos

| Frente | Estado após R24 |
|---|---|
| Partição dos campos dos descritores | confirmada estruturalmente |
| Significado funcional das opções 0x10/0x20 | confirmado |
| Semântica dos 12 bits intermediários | pendente |
| GUID DAT_753d8408 | caminho de uso em listas de propriedades confirmado; nome pendente |
| 12 tokens | IDs/tokens numéricos confirmados; nomes pendentes |
| Escritores individuais dos dois bitmaps | forma aritmética e funções identificadas |
| Leitor final de +0x28 após sincronização | pendente |
| Inicialização integral de +0x24 | pendente |
| Callbacks e wrappers | pendentes de correlação nominal |

**Próxima etapa REV32-BQ-R25:** seguir os produtores dos registros de stride `0x34` processados por `FUN_7537f92e`, correlacionar seus IDs com os 12 tokens, e rastrear os consumidores do ponteiro +0x28 a partir dos objetos destino alimentados por `FUN_753a7031`. Em paralelo, fechar o caminho de inicialização de +0x24, incluindo a extensão exata da região inicializada.

## 7. Integridade

SHA-256 confirmado do arquivo `SQLOLEDB.DLL` extraído do artefato: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. Análise exclusivamente estática. Pseudocódigo Ghidra 12.2 não é fonte original. Binário e checkpoints permanecem intocados.
