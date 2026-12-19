# AUD-44 — SQLOLEDB / REV32-BQ-R37: recenseamento integral das ocorrências literais +0x28

**Data:** 2026-12-19  
**Marco:** REV32-BQ-R37  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Artefato REA:** `rea-sqloledb-rev32-bq.zip`, artifact ID `17243537458`  
**Método:** reextração do artefato, verificação SHA-256 e varredura dos 1.501 pseudocódigos Ghidra 12.2 por referências a `this+0x28`, leituras/escritas de campos +0x28 e operações correlatas. Análise estática; nenhum binário foi executado.

## 1. Integridade e escopo

O artefato foi baixado novamente do workflow e extraído em ambiente temporário. O SHA-256 da DLL extraída coincide com o valor histórico: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. O inventário contém 1.501 pseudocódigos. O ZIP de entrada tem SHA-256 `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`.

A busca literal por `this + 0x28` retorna 21 funções. A revisão individual das ocorrências separa campos de classes diferentes e offsets internos de strings; a coincidência do deslocamento não demonstra identidade de objeto.

## 2. Resultado — leitor final do bitmap não localizado

R37 não encontrou um novo consumidor semântico do bitmap principal. O conjunto de evidências continua:

| Papel | Função | Evidência |
|---|---|---|
| Alocador/preparador | `FUN_7537178d` | Reserva +0x24 e +0x28, com tamanho `widthDwords * groupCount * 4`; constrói cabeçalhos de grupo stride 0x0C e registros stride 0x28. |
| Zerar bitmap | `FUN_75371a97` | Zera o buffer +0x28. |
| Escritor positivo | `FUN_753b6fd9` | Executa OR da máscara `1 << (index & 31)` no endereço calculado a partir de +0x28, largura +0x20 e linha. |
| Preparação/seleção | `FUN_75376bef` | Invoca o escritor para os índices selecionados; detalhes em AUD-41. |
| Cópia/sincronização | `FUN_753a7031` | Copia o buffer +0x28 por `memcpy` e propaga estados em registros stride 0x28; não testa bits do bitmap. |
| Leitor final | — | **Não identificado.** |

A busca literal em todos os 1.501 corpos não é prova de inexistência de leitura indireta: consumidores podem receber o ponteiro por parâmetro, por alias, por subobjeto ou por despacho virtual.

## 3. Reclassificação dos falsos positivos relevantes

### 3.1 FUN_753b0972 e FUN_753b063e — campo de modo/stride, não bitmap

`FUN_753b0972` lê o DWORD em `this+0x28` como seletor booleano de modo. Se zero, busca elemento em um vetor base; se diferente de zero, usa base + stride `this+0x20 * index` + deslocamento `this+0x24`. Não carrega um endereço de bitmap, não aplica máscara de bit e não consulta largura em DWORDs.

`FUN_753b063e` inicializa essa estrutura: grava `param_10` em +0x28 e, para cada elemento, chama `FUN_753b0972` e um método virtual no objeto retornado. Esse par pertence a um vetor/coleção de objetos com acesso indexado e não ao layout do bitmap principal.

### 3.2 FUN_7537c5a2 — cursor de append

Lê e incrementa o ponteiro/cursor armazenado em +0x28 por quatro bytes, compara-o com o limite calculado de +0x24 e +0x20*4, e grava um DWORD no destino. É uma rotina de append em buffer, sem relação demonstrada com o bitmap.

### 3.3 FUN_75377ff3 — cópia profunda de registros

Mantém quantidade em +0x2C e elementos com stride 0x34; os arrays auxiliares e subobjetos não satisfazem o layout do bitmap (width +0x20, grupos stride 0x0C e buffer de bits +0x28). Continua classificada como falso positivo.

### 3.4 Campos +0x28 que são apenas inicializados ou pertencem a outras classes

As funções `FUN_753716f2`, `FUN_7537174d`, `FUN_753b83d4`, `FUN_753b6b09`, `FUN_753b5580`, `FUN_753b5a51`, `FUN_753b18a7`, `FUN_753b1a98`, `FUN_753b1b5f` e `FUN_75388e9d` inicializam, limpam ou armazenam valores em +0x28, mas não apresentam leitura do bitmap principal. Em particular, `FUN_753b5580` zera quatro bytes do campo e `FUN_753b5a51` guarda um parâmetro; não há evidência que os associe à classe de bitmap.

As funções `FUN_7538061e`, `FUN_7538072d`, `FUN_75380761` e `FUN_753adab3` usam offsets como +0x28E/+0x28C, que são campos de texto/strings em outro objeto, não o deslocamento +0x28 do bitmap.

## 4. Confirmação do layout e do limite da evidência

O escritor `FUN_753b6fd9` usa:
```c
word = *(uint *)(*(int *)(this + 0x28)
       + *(int *)(this + 0x20) * row * 4
       + (index >> 5) * 4);
*word |= 1u << (index & 31);
```

O copiador `FUN_753a7031` copia `this+0x28` com comprimento `this+0x20 * this+0x04 * 4`, consistente com o buffer dimensionado pelo número de grupos/linhas e largura em DWORDs. Isso ancora o layout do bitmap, mas não revela como um consumidor interpreta os bits após a cópia.

O leitor `0x75371f2e` continua sendo o leitor de +0x24, conforme AUD-40; não deve ser reaproveitado como evidência para +0x28.

## 5. Matriz R37

| Questão | Resultado |
|---|---|
| DLL/artefato e hash | verificados |
| 1.501 pseudocódigos revarridos | sim |
| Ocorrências literais `this+0x28` | 21 funções |
| Escritor +0x28 | confirmado |
| Copiador +0x28 | confirmado |
| Campo +0x28 de coleção/stride | separado e classificado |
| Cursor de append +0x28 | separado e classificado |
| Leitor final do bitmap +0x28 | **pendente** |
| Consumidor por alias/param/dispatch indireto | **pendente** |

## 6. Próxima passagem obrigatória

1. Construir uma cadeia de alias de dados a partir da alocação em `FUN_7537178d`: todas as atribuições do ponteiro +0x28, cópias para outros offsets, parâmetros e subobjetos.
2. Seguir os três chamadores de `FUN_753a7031` (`FUN_75373db1`, `FUN_753c10ac`, `FUN_753c14f0`) para além da cópia e identificar operações posteriores sobre o objeto destino.
3. Examinar funções que recebem o objeto/subobjeto por parâmetro e acessam o ponteiro em offset não constante; a busca textual literal não cobre aliases.
4. Mapear vtables e métodos virtuais da classe proprietária do bitmap, distinguindo slots da classe dos slots de interfaces auxiliares.
5. Só encerrar quando houver leitura de DWORD do buffer, cálculo de linha/índice e teste de máscara correlacionados ao mesmo objeto/layout.

## 7. Integridade e limitações

A DLL foi analisada sem execução. Nenhum binário, checkpoint, configuração, Registro, componente COM ou banco de dados foi alterado ou ativado. Os pseudocódigos são saída do Ghidra, não código-fonte original. O resultado R37 é uma ampliação da triagem negativa, não o fechamento do leitor.
