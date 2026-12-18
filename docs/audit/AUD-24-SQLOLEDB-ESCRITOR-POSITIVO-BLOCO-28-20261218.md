# AUD-24 — SQLOLEDB: escritor positivo do bloco paralelo +0x28 e máscara derivada de descritores

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R20  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Método:** análise estática do pseudocódigo Ghidra 12.2 e inspeção dos dados PE em `.rdata`.  
**Escopo:** engenharia reversa/auditoria de software legado. Nenhuma execução, ativação COM, alteração do Registro ou conexão a banco.

## 1. Achado principal

Foi identificado um escritor positivo para o bloco apontado por `this+0x28`:

```c
void __thiscall FUN_753b6fd9(void *this, int row, uint index)
{
    uint *word = (uint *)(
        *(int *)((int)this + 0x28)
        + *(int *)((int)this + 0x20) * row * 4
        + (index >> 5) * 4
    );
    *word |= 1 << (index & 0x1f);
}
```

A rotina liga o bit indicado por `index` na linha `row`. Seu chamador direto identificado no conjunto exportado é `FUN_75376bef`.

## 2. Critério que seleciona os bits

`FUN_75376bef`:

1. obtém o ponteiro para os registros pela cadeia `this+0x0c`, depois campo `+0x08`;
2. percorre 36 entradas de descritores, com stride `0x28`;
3. usa a lista de 36 índices em `DAT_753d9108`;
4. testa o bit `0x04` no byte de flags de cada registro, no deslocamento `record+0x04`;
5. quando o bit está presente, chama `FUN_753b6fd9(this, 0, index)`, ligando o índice na linha zero de `+0x28`;
6. verifica o DWORD em `record+0x0c`: espera o valor `7`; se divergente, registra erro de reconciliação.

A escrita é, portanto, condicional ao flag `0x04` do registro e sempre usa linha zero nesse caminho específico. Não é uma cópia cega nem um preenchimento global.

## 3. Índices percorridos

A tabela de 36 DWORDs em `DAT_753d9108` contém os seguintes índices decimais:

`2, 3, 5, 7, 8, 10, 11, 12, 13, 14, 16, 17, 20, 23, 24, 25, 26, 27, 28, 29, 30, 32, 33, 35, 38, 52, 53, 54, 55, 56, 58, 63, 64, 65, 67, 68`.

Esses números são índices de bit usados pelo algoritmo. Não são os tokens `0x75cd..0x7617` da tabela `DAT_753d7660`; as duas tabelas devem permanecer distintas.

## 4. Relação estrutural com o objeto do bitmap

`FUN_7537178d` aloca no mesmo objeto os campos `+0x24` e `+0x28`, calcula ambos com `rows * width_dwords * 4`, e cria a tabela auxiliar em `this+0x0c` com entradas de stride `0x0c`. `FUN_75376bef` acessa essa tabela pela mesma cadeia de ponteiros e usa os campos `+0x20` e `+0x28` para ligar os bits.

A coincidência dos campos, da cadeia `+0x0c` e do cálculo de endereço sustenta que o caminho é parte da mesma família de objeto do bitmap principal, não o objeto auxiliar de `FUN_753b6c96`. O papel exato de cada registro e o significado externo do flag ainda dependem do mapeamento dos consumidores.

## 5. Semântica que a evidência permite

Combinando os resultados de AUD-23 e este marco:

- `+0x28` é alocado com o tamanho `rows * width_dwords * 4`;
- `FUN_75371a97` zera integralmente esse bloco;
- `FUN_753b6fd9` liga bits individualmente;
- `FUN_75376bef` seleciona índices a partir dos 36 descritores e do flag `record+0x04 & 0x04`;
- `FUN_753a7031` copia o bloco inteiro entre objetos em sincronizações específicas.

A descrição técnica mais precisa neste estágio é: **máscara paralela de índices selecionados por flags dos registros e sincronizada entre instâncias**. Ainda não se atribui um nome funcional de domínio (cache, dirty mask, validade ou outra semântica) sem a análise dos leitores e dos demais escritores.

## 6. Distinção do bitmap +0x24

O bitmap `+0x24` mantém ciclo distinto:
- inicialização em massa de 16 bytes com `0xff` por `0x753734e2`;
- limpeza individual por `FUN_753cbde5`;
- consulta por `0x75371f2e`.

Não há evidência neste marco de que `FUN_753b6fd9` escreva em `+0x24`; a rotina usa explicitamente o ponteiro em `+0x28`.

## 7. Pendências

1. Localizar leitores e outros escritores de `+0x28`, especialmente fora de `FUN_75376bef`.
2. Resolver o significado dos 36 índices perante os consumidores.
3. Resolver os tokens `0x75cd..0x7617` da tabela `DAT_753d7660` e o terceiro DWORD dos descritores.
4. Confirmar a inicialização da região de `+0x24` além dos primeiros 16 bytes.
5. Completar a matriz de GUIDs e wrappers de `FUN_75371ab0`.

## 8. Integridade

O binário analisado tem SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. O pseudocódigo é saída do Ghidra 12.2, não fonte original. Análise estática somente; binário, checkpoints e configurações originais permanecem intocados.
