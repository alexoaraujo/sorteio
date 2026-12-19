# AUD-45 — SQLOLEDB / REV32-BQ-R38: ciclo de vida e sincronização do bitmap +0x28

**Data:** 2026-12-19  
**Alvo:** SQLOLEDB.DLL  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Base:** artefato REA `17243537458`, 1.501 pseudocódigos Ghidra 12.2.  
**Natureza:** análise estática; pseudocódigo não é fonte original.

## 1. Novo achado: inicialização de instância e clonagem não copiam o mesmo buffer

A leitura integral de `FUN_7537178d`, `FUN_75371a97` e `FUN_7537346a` mostra uma distinção relevante entre os buffers +0x24 e +0x28:

- `FUN_7537178d(this, NULL)` consulta dimensões, aloca dois buffers de mesmo tamanho (`groupCount * widthDwords * 4`) em +0x24 e +0x28 e chama `FUN_75371a97`, que zera especificamente o buffer +0x28.
- No caminho de clonagem `FUN_7537178d(this, source)`, copia dimensões e aloca ambos os buffers; chama também `FUN_75371a97` para zerar +0x28; em seguida executa `memcpy` somente para +0x24, usando o buffer +0x24 da origem. Não há cópia de +0x28 nesse ramo.
- `FUN_7537346a` é um wrapper de construção: grava parâmetros/campos, chama `FUN_7537178d` e, em caso de sucesso com fonte, copia ainda +0x34..+0x87 e os campos +0x88/+0x8C. Não copia +0x28 por conta própria.

Portanto, o caminho de clonagem observado deixa o bitmap +0x28 do novo objeto zerado, enquanto replica o buffer +0x24 e outros metadados. Isso é evidência de que os dois buffers têm papéis distintos, não prova do leitor final de +0x28.

## 2. Cópia posterior condicionada ao resultado de operação

Os chamadores `FUN_753c10ac` e `FUN_753c14f0` criam objeto temporário por `FUN_7537346a(..., owner, owner+0x43, 2)`. Depois executam operações de seleção/avaliação em funções auxiliares. Se o resultado é `-0x7ffbf1df` ou `0x40eda`, chamam `FUN_753a7031(temp, owner+0x43)`.

`FUN_753a7031` copia então o buffer +0x28 do temporário para +0x28 do subobjeto destino, comprimento `widthDwords * groupCount * 4`, e sincroniza campos de estado dos registros stride 0x28. A cópia é, assim, pós-operação e condicionada a dois códigos de resultado. A função copiadora não interpreta os bits.

Em `FUN_75373db1`, o objeto proprietário usa `param_1+0x43) como subobjeto e chama `FUN_75371a97` no início do fluxo, zerando seu +0x28 antes de processar. Há outros caminhos de estado/seleção nessa rotina; não se conclui que todos os caminhos terminem na mesma cópia.

## 3. Modelo de ciclo de vida confirmado até aqui

1. Construção: +0x24 e +0x28 alocados com dimensões comuns.
2. Inicialização: +0x28 zerado.
3. Clonagem: +0x24 replicado; +0x28 permanece zerado.
4. Processamento: `FUN_75376bef` pode gravar bits no +0x28 temporário via `FUN_753b6fd9`.
5. Publicação/sincronização: em resultados específicos, `FUN_753a7031` copia +0x28 e estados dos registros ao subobjeto proprietário.
6. Consumo posterior: **não localizado nesta rodada**.

## 4. O que isso muda na busca do leitor

A busca não deve se limitar a localizar um consumidor em toda instância. O bitmap +0x28 pode ser transitório: produzido no objeto temporário, zerado em clones e publicado no subobjeto apenas após códigos de resultado específicos. A próxima busca deve seguir o objeto destino `owner+0x43` após a sincronização, além de rastrear operações auxiliares chamadas depois do retorno de `FUN_753c10ac`/`FUN_753c14f0`.

## 5. Estado

| Questão | Resultado |
|---|---|
| Alocação +0x28 | confirmada |
| Zeração +0x28 | confirmada |
| Escrita de bits | confirmada |
| Clonagem de +0x28 | não ocorre no caminho examinado; novo buffer é zerado |
| Cópia pós-operação | confirmada em dois chamadores |
| Condições de publicação | códigos `-0x7ffbf1df` e `0x40eda` |
| Leitor final/teste de máscara após publicação | pendente |

## 6. Próximos passos R39

- Rastrear todos os usos de `owner+0x43` depois de `FUN_753a7031`.
- Identificar se métodos virtuais do subobjeto percorrem +0x28 por alias.
- Examinar auxiliares que recebem `temp` ou `owner+0x43` sem referenciar offset literal.
- Correlacionar qualquer teste de máscara com o buffer alocado em `FUN_7537178d`.
- Não confundir o leitor +0x24 `0x75371f2e` com o bitmap +0x28.

Nenhum binário foi executado ou modificado. Nenhum banco, Registro ou componente COM foi ativado.
