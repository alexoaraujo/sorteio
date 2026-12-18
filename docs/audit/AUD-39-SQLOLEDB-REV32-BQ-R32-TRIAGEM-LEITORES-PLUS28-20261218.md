# AUD-39 — SQLOLEDB / REV32-BQ-R32: triagem de referências diretas a this+0x28

**Data:** 2026-12-18  
**Escopo:** busca negativa e classificação das referências diretas a `this+0x28` na decompilação estática de SQLOLEDB.DLL, para evitar falsos leitores do bitmap principal.  
**Artefato:** SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.  
**Método:** varredura dos 1.501 pseudocódigos Ghidra 12.2 exportados no artefato REA `rea-sqloledb-rev32-bq-50333321646-1`; revisão manual dos corpos com referência literal a `this+0x28`. Nenhuma execução do binário.

## 1. Resultado da varredura

Foram encontrados 21 corpos com referência literal a `this+0x28`. A simples ocorrência do offset não caracteriza acesso ao bitmap. A classificação dos candidatos mais relevantes é:

| Função | Uso observado de +0x28 | Classificação |
|---|---|---|
| `FUN_7537178d` | aloca o buffer +0x28 do objeto bitmap e prepara os dois buffers | inicializador/alocador confirmado |
| `FUN_753a7031` | copia o bloco +0x28 origem→destino | sincronizador/copiador, não leitor semântico |
| `FUN_753b6fd9` | aplica OR de um bit no buffer +0x28 | escritor positivo confirmado |
| `FUN_753b0972` | seleciona elemento em vetor por base +0x00, stride +0x20 e cursor +0x28 | acessor de vetor, layout distinto |
| `FUN_7537c5a2` | avança ponteiro/cursor em +4 e grava DWORD no limite do vetor | append de vetor, layout distinto |
| `FUN_753716f2`, `FUN_7537174d`, `FUN_753b5580`, `FUN_753b5a51`, `FUN_753b6b09`, `FUN_753b83d4` | inicializam ou zeram campo +0x28 de outras classes | construtores/estado, sem relação demonstrada com bitmap |
| `FUN_753b18a7`, `FUN_753b1a98`, `FUN_753b1b5f`, `FUN_75388e9d` | zeram +0x28 em objetos de operação/request | estado de objeto COM, não bitmap |
| `FUN_753b063e` | atribui argumento ao campo +0x28 | armazenamento de estado, não leitor |
| `FUN_7537f2ef`, `FUN_7538061e`, `FUN_7538072d`, `FUN_75380761`, `FUN_753adab3` | usam offset +0x28E/+0x28C para strings | falso positivo por proximidade numérica |

A lista completa da varredura inclui também `FUN_753b1a98`, `FUN_753b1b5f`, `FUN_75388e9d` e outros inicializadores; o critério foi o corpo e o layout, não somente o nome da função.

## 2. Falso positivo mais importante: FUN_753b0972

O corpo é:

```c
if (*(int *)((int)this + 0x28) == 0) {
    value = *(undefined4 *)(*(int *)this + index * 4);
} else {
    value = *(undefined4 *)(*(int *)this
          + *(int *)((int)this + 0x24)
          + *(int *)((int)this + 0x20) * index);
}
```

O offset +0x28 funciona como seletor/estado de indexação de vetor. A base do vetor é `*(int*)this`; o stride está em +0x20 e o deslocamento adicional em +0x24. Não há leitura de palavras do bitmap nem cálculo `index>>5` / `index&31`. Portanto, não é leitor do bitmap principal.

## 3. Falso positivo: FUN_7537c5a2

A rotina incrementa o DWORD em `this+0x28` por quatro bytes, usa o valor como ponteiro de escrita e compara o cursor com `this+0x24 + this+0x20*4`. Em caso de capacidade insuficiente, restaura o cursor em quatro bytes. É um append de DWORD em buffer linear; não testa bits nem percorre o bitmap +0x28 do objeto principal.

## 4. Evidência positiva que permanece válida

O conjunto confirmado para o objeto principal continua:
- `FUN_7537178d`: aloca buffers +0x24 e +0x28, com dimensões derivadas de `rows * width_dwords * 4`;
- `FUN_75371a97`: zera integralmente +0x28;
- `FUN_753b6fd9`: define bits em +0x28;
- `FUN_753a7031`: copia +0x28 e sincroniza estados dos registros.

Os escritores e sincronizadores não equivalem a um leitor semântico final.

## 5. Conclusão negativa desta rodada

**Nenhum dos 21 corpos com referência literal a `this+0x28` constitui um leitor final comprovado do bitmap principal.** Os únicos acessos confirmados ao buffer do bitmap no conjunto analisado continuam sendo alocação/inicialização, escrita de bit e cópia.

A conclusão é limitada às referências diretas identificadas e aos aliases revistos. Um leitor que receba o ponteiro por parâmetro, vtable ou estrutura intermediária pode não conter a expressão literal `this+0x28`; a busca indireta permanece necessária.

## 6. Próxima busca

1. Seguir os ponteiros derivados do buffer +0x28 através dos parâmetros de chamadas virtuais e estruturas intermediárias.
2. Identificar todos os leitores de buffers passados por `FUN_753a7031` e verificar se o objeto-base preserva a identidade do bitmap principal.
3. Investigar os métodos virtuais de slots usados na construção dos registros auxiliares stride 0x28.
4. Preservar a separação do bitmap alternativo `this+0x18`, que tem layout e leitor próprios.

A análise é estática; binário original e checkpoints permaneceram intocados.
