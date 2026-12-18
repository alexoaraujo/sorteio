# AUD-40 — SQLOLEDB / REV32-BQ-R33: contrato virtual e leitor final do bitmap +0x24

**Data:** 2026-12-18  
**Escopo:** reconstrução do contrato da classe de bitmap a partir de sua vtable e desassemblagem do método de leitura.  
**Artefato:** SQLOLEDB.DLL, SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.  
**Método:** pseudocódigo Ghidra 12.2, bytes PE e desassemblagem x86; nenhum código executado.

## 1. Vtable confirmada

O construtor `FUN_7537174d` instala `PTR_FUN_753d9f10`. A tabela está em `0x753D9F10` e seus slots iniciais são:

| Offset | Destino | Contrato observado |
|---:|---|---|
| +0x00 | `FUN_753cc990` | destruição/liberação da instância |
| +0x04 | `FUN_7537178d` | alocação e inicialização dos buffers |
| +0x08 | `FUN_75371ef2` | busca de GUID nos grupos; retorna índice do grupo |
| +0x0C | `0x75371f2e` | busca de propriedade no grupo e teste do bit em +0x24 |
| +0x10 | `FUN_753ccb36` | predicado de metadados/estado, não leitor de bitmap |
| +0x14..+0x24 | `FUN_753d2c63` | stub compartilhado |
| +0x28 | `FUN_753cd38f` | destruição de subobjeto/base auxiliar |

A entrada +0x0C não aparece como pseudocódigo individual no índice Ghidra exportado, mas existe como ponteiro válido na vtable e seu corpo foi recuperado diretamente por desassemblagem.

## 2. Método de busca de GUID — FUN_75371ef2

O método recebe um GUID e um ponteiro de saída:
- lê a contagem em `this+0x04`;
- percorre a lista em `this+0x08`;
- compara 16 bytes por entrada, stride `0x10`;
- se encontrar, grava o índice do grupo e retorna 0;
- se não encontrar, retorna 1.

Isso fornece o índice de grupo usado pela rotina de teste do bit.

## 3. Corpo recuperado de 0x75371f2e

**Bytes:** intervalo `0x75371F2E..0x75371F8F`, 98 bytes.  
**SHA-256 do trecho:** `0ae3e34fb3dfa223ca6e51a0036ba2fb0025667cffe5d4aefceba71e04080deb`.

A desassemblagem estabelece os seguintes parâmetros e passos:
1. `param_1`: índice do grupo/linha;
2. `param_2`: ID da propriedade a localizar;
3. `param_3`: ponteiro de saída para o índice do bit;
4. seleciona o cabeçalho do grupo em `*(this+0x08) + param_1*0x10`;
5. lê count em `group+0x04` e array em `group+0x08`;
6. percorre as entradas de propriedade em stride `0x10`, comparando o DWORD inicial com `param_2`;
7. grava o índice encontrado em `*param_3`;
8. calcula `wordIndex = param_1 * *(this+0x20) + (propertyIndex >> 5)`;
9. lê a palavra em `this+0x24 + wordIndex*4`;
10. testa `1 << (propertyIndex & 0x1F)`.

O retorno é 0 quando a propriedade existe e seu bit está ligado; retorna 1 quando a propriedade não existe no grupo ou quando o bit está desligado. O caminho de ausência converge para o epílogo compartilhado em `0x753A2AE4`, que define EAX=1.

Pseudocódigo reconstruído a partir da instrução, não exportado como fonte original:

```c
int __thiscall TestPropertyBit(this, groupIndex, propertyId, outBitIndex) {
    group = groups + groupIndex * 0x10;
    count = group->count;
    entries = group->entries;
    for (i = 0; i < count; i++) {
        if (entries[i].propertyId == propertyId) {
            *outBitIndex = i;
            word = bitmap24[groupIndex * widthDwords + (i >> 5)];
            return (word & (1u << (i & 31))) ? 0 : 1;
        }
    }
    return 1;
}
```

## 4. Matriz de acesso atualizada

| Buffer | Inicialização | Escritores | Leitor final comprovado |
|---|---|---|---|
| `this+0x24` | `FUN_753b6c7d`; também zeragem/configuração por `FUN_753b6baa` | `FUN_753b6c96` (OR); `FUN_753cbde5` (AND NOT) | **`0x75371f2e` confirmado** |
| `this+0x28` | `FUN_75371a97` | `FUN_753b6fd9` (OR) | **não localizado** |

`FUN_753a7031` continua sendo copiador/sincronizador de +0x28, não leitor semântico. A rotina recém-confirmada consulta +0x24; não deve ser promovida como leitor de +0x28.

## 5. Consequências

- A antiga referência a `FUN_75371f2e` deixa de ser apenas candidata: seu slot de vtable e seu corpo em bytes estão confirmados.
- A função implementa consulta por GUID/grupo, depois ID de propriedade, depois bit.
- O retorno 0/1 é um status de presença/seleção, não um HRESULT COM convencional; preservar a convenção local.
- O leitor de +0x24 não fecha o bitmap +0x28. O leitor de +0x28 permanece uma pendência real.

## 6. Próximas etapas

1. Rastrear os chamadores do slot +0x0C e identificar os GUIDs e IDs concretos fornecidos.
2. Seguir o método virtual de slot +0x10 (`FUN_753ccb36`) para entender o predicado auxiliar.
3. Continuar a busca de leitores indiretos de +0x28 por ponteiros passados em parâmetros e vtables.
4. Correlacionar os bits de +0x24 com as rotinas de inicialização e limpeza já documentadas.

Binário original e checkpoints permaneceram intocados; análise exclusivamente estática.
