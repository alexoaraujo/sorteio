# AUD-19 — SQLOLEDB: CONSULTAS DE BITMAP, ESTADOS DE REGISTROS E CALLBACKS

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base verificado: `23921c0e9db52614906144da6599d0c49b2f1e97`  
Artefato: workflow `50333321646`, artifact `17243537458`  
DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## 1. Escopo e integridade

R15 aprofunda as entradas virtuais pendentes, a consulta dos bitmaps e os consumidores do campo `record+0x0c`.

O ZIP foi reextraído em diretório temporário e os hashes foram conferidos:
- ZIP: 2.853.953 bytes; SHA-256 `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`.
- DLL: 545.040 bytes; SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.

O índice decompilado contém 1.815 entradas: 1.501 pseudocódigos gravados e 314 entradas externas/sem corpo decompilável. A distinção é importante: o número 1.815 representa o índice total, não a quantidade de arquivos .c disponíveis. Foram usados pseudocódigo e desassemblagem estática; nenhuma rotina foi executada.

## 2. Slot +0x0c de PTR_FUN_753d6160 — consulta do bitmap

O endereço `0x75371f2e` é alvo do slot `+0x0c` de `PTR_FUN_753d6160`. O endereço não aparece como função independente no índice de pseudocódigo, portanto a implementação foi analisada por desassemblagem.

Fluxo observado:
1. recebe o índice do grupo e um identificador de descritor;
2. calcula o grupo em `this+0x08 + group*0x10`;
3. percorre descritores com stride `0x10`, comparando o DWORD inicial de cada descritor com o identificador recebido;
4. grava o índice encontrado no parâmetro de saída;
5. calcula o DWORD do bitmap em `this+0x24 + width*row*4 + (index>>5)*4`;
6. testa `1 << (index & 0x1f)`;
7. retorna `1` se o bit está ligado e `0` se está desligado; se o descritor não for encontrado, segue o caminho de falha comum do método.

Isso confirma que a entrada é uma consulta de associação/estado do identificador no bitmap +0x24, combinando busca no vetor de descritores e teste do bit.

### 2.1 Distinção de FUN_75371ef2

`FUN_75371ef2`, slot `+0x08` da mesma vtable, percorre o vetor de GUIDs em `this+0x08`, comparando 16 bytes e devolvendo o índice por parâmetro de saída. Não consulta bitmap.

Portanto:
- slot `+0x08`: busca GUID de 16 bytes;
- slot `+0x0c`: busca identificador DWORD no grupo e testa o bit correspondente em +0x24.

São contratos diferentes, embora usem o mesmo objeto-base.

## 3. Escritas e limites dos bitmaps

### 3.1 +0x24

Evidências convergentes:
- `FUN_7537178d` aloca +0x24 e copia a região no caminho de cópia.
- `0x75371f2e` testa bits de +0x24.
- `FUN_753cbde5` limpa um bit de +0x24 por linha/índice.
- `FUN_753cbdbf` chama `FUN_753cbde5(this,0,0)` quando solicitado o reset.

Assim, leitura e limpeza de bits em +0x24 estão confirmadas. Ainda não foi localizada uma escrita positiva de bit para esta família de objeto.

### 3.2 +0x28

Evidências:
- `FUN_7537178d` aloca +0x28.
- `FUN_75371a97` zera integralmente +0x28 com tamanho `width * group_count * 4`.
- `FUN_753a7031` copia +0x28 entre objetos e também propaga campos `record+0x0c` não nulos.

Não foi identificada uma leitura individual de bit em +0x28 equivalente à consulta de +0x24 feita por `0x75371f2e`.

### 3.3 FUN_75371ab0 — rotina de limpeza com ponteiro externo

`FUN_75371ab0` recebe um GUID e um ponteiro de bitmap, compara o GUID com `DAT_753d8408` e percorre uma tabela estática em `DAT_753d7660..DAT_753d7720`. Para entradas cujo byte de flags `+0x0d` contém `0x04`, aplica filtros sobre o identificador e limpa o bit correspondente no ponteiro recebido.

Limite: não foi encontrado chamador direto dessa rotina no pseudocódigo disponível nem referência de ponteiro para seu endereço nas áreas examinadas. Não há prova suficiente de que o ponteiro recebido seja especificamente +0x24 ou +0x28 do objeto descrito neste relatório. Ela é registrada como rotina auxiliar de limpeza de bitmap com vínculo pendente, não como prova de escritor da família.

## 4. Estado em record+0x0c

`FUN_75371f92` grava o campo `record+0x0c` (índice 3 do registro stride `0x28`):
- no caminho escalar, grava zero em sucesso e sete em falha;
- no caminho de lista composta, grava sete durante a preparação e zero quando a inserção/cópia termina com sucesso;
- em falha de alocação/inserção, preserva ou grava estado não zero conforme o caminho.

`FUN_753a7031` copia o campo para o registro correspondente no destino somente quando o valor de origem é diferente de zero.

### 4.1 Predicados consumidores

`FUN_753767fa(this,group,index)` retorna verdadeiro quando:
- `record+0x0c == 0`;
- o tipo VARIANT em `record+0x18` é `0x0b`;
- o valor em `record+0x20` é `-1`.

`FUN_753a8a21(this,group,index)` retorna verdadeiro quando:
- DWORD inicial do registro é zero;
- `record+0x0c == 0`;
- o valor em `record+0x20` é `-1`.

Esses predicados são usados em fluxos de preparação/configuração, inclusive por `FUN_75377c2e`, `FUN_75377874`, `FUN_75373db1` e outros consumidores. Eles demonstram que o estado +0x0c participa de decisões de aceitação/estado do registro. Não demonstram, isoladamente, o significado público dos valores numéricos.

### 4.2 Escrita de valores padrão

`FUN_75377f82` zera o DWORD inicial do registro, finaliza o VARIANT em `record+0x18`, define o tipo para `0x0b` e grava um valor de 16 bits em `record+0x20`. Não grava explicitamente `record+0x0c`.

`FUN_75377c2e` usa essa rotina para inicializar diversos IDs de descritor e combina isso com os predicados de `FUN_753767fa`. O valor `-1` aparece como sentinela de propriedades padrão/ausentes nesses caminhos, mas não deve ser confundido com um estado HRESULT.

## 5. Callbacks de propriedade e descritor

### 5.1 PTR_FUN_753d6160 — slot +0x18: FUN_7537351c

`FUN_7537351c` é uma rotina de classificação por identificador de propriedade. Ela recebe um modo e um ID, consulta conjuntos de IDs e preenche parâmetros de saída com indicadores e metadados de tipo. Entre os casos explícitos há saídas com tipo `0x0b), tipo `3` e códigos auxiliares distintos. Para modo diferente de zero e não igual a um, retorna `0x80004005`.

A tabela estática referenciada por `0x753d90e8` é usada por `FUN_753734e2` para inicializar entradas auxiliares de 8 bytes. `FUN_753734c4` retorna valores fixos `2`, ponteiro `0x753d90e8` e `2`, evidenciando um descritor de metadados associado ao callback.

A rotina classifica IDs e tipos; os nomes de propriedade não foram inferidos apenas a partir dos números.

### 5.2 PTR_FUN_753d9e88 — slots +0x14/+0x18/+0x1c

- `0x753cbe0e` (slot +0x14): a desassemblagem mostra saída com valor `1`, ponteiro `0x753d9e50` e valor `2`, seguida de retorno zero.
- `FUN_753cbe6b` (slot +0x18): no modo zero e para ID `0x8c`, define indicador verdadeiro, tipo `0x0b) e valor auxiliar zero; para outros IDs, limpa o campo de tipo.
- `0x753cbea8` (slot +0x1c): retorna verdadeiro somente quando modo é zero, o DWORD inicial do descritor é `0x8c`, o WORD em `+0x24` é `0x0b) e o WORD em `+0x2c` é `0xffff` ou zero.

A conjunção entre `FUN_753cbe6b` e `0x753cbea8` confirma um tratamento especial de descritor ID `0x8c`, com tipo VARIANT `0x0b` e valor sentinela. Isso é um contrato interno observado; não atribuir nome público sem mapeamento adicional.

### 5.3 Entradas ainda incompletas

- `0x753cbe31` (slot +0x20 da vtable 9e88): sem pseudocódigo completo nesta extração.
- `0x753873a8` (slot +0x1c da vtable 6160): desassemblagem inicial mostra dispatch por IDs e validações do descritor, mas o fluxo se ramifica para handlers em outra região. Sem reconstrução integral, sua semântica permanece pendente.
- `0x75371f2e), `0x753cbea8), `0x753734c4) e `0x753cbe0e) não aparecem como entradas autônomas no índice de 1.815 funções; foram analisadas por seus endereços de tabela e desassemblagem.

## 6. Matriz de conclusões

| Conclusão | Confiança | Evidência |
|---|---|---|
| Slot +0x0c da vtable 6160 busca ID e testa bitmap +0x24 | Alta | Desassemblagem integral de 0x75371f2e |
| Slot +0x08 busca GUID sem consultar bitmap | Alta | FUN_75371ef2 |
| +0x24 é consultado e tem bits limpos | Alta | 0x75371f2e, FUN_753cbde5 e FUN_753cbdbf |
| +0x28 é zerado e copiado | Alta | FUN_75371a97, FUN_7537178d e FUN_753a7031 |
| +0x0c do registro é estado de reconciliação usado por consumidores | Alta | FUN_75371f92, FUN_753a7031, FUN_753767fa e FUN_753a8a21 |
| Valor público dos estados +0x0c | Pendente | Não há enumeração/símbolo público provado |
| FUN_75371ab0 opera especificamente em +0x24/+0x28 | Não demonstrado | Parâmetro é ponteiro externo; chamador não localizado |
| ID 0x8c tem tratamento especial tipo 0x0b | Alta | FUN_753cbe6b e desassemblagem de 0x753cbea8 |
| Significado de negócio dos bits | Pendente | Falta localizar a escrita positiva e o fluxo de consumo final |

## 7. Próximo marco — REV32-BQ-R16

1. Resolver a origem e os chamadores de `FUN_75371ab0` e identificar o objeto/bitmap passado.
2. Localizar a operação que liga bits de +0x24 e confirmar se existe escritor direto de +0x28.
3. Reconstruir por completo `0x753873a8` e `0x753cbe31`.
4. Mapear a tabela `DAT_753d7660` e a tabela de metadados `0x753d90e8` com seus IDs, flags e referências.
5. Fechar o contrato dos valores de `record+0x0c` com todos os produtores e consumidores.
6. Correlacionar os IDs com propriedades documentadas somente quando houver chave identificadora direta.

## 8. Preservação

- ZIP e DLL originais permaneceram inalterados.
- Nenhuma execução de código, ativação COM, alteração de Registro ou conexão SQL.
- A análise é estática e voltada à engenharia reversa, auditoria técnica e reconstrução de software legado.
- Não há alteração dos binários nem dos checkpoints originais.
