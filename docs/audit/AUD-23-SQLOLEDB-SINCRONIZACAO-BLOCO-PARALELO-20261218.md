# AUD-23 — SQLOLEDB: sincronização do bloco paralelo +0x28 e limites de inicialização do bitmap +0x24

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R19  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256 do binário:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Método:** análise estática do pseudocódigo Ghidra 12.2 exportado pelo REA e conferência de desmontagem x86.  
**Escopo:** engenharia reversa e auditoria de software legado. Não houve execução do binário, ativação COM, alteração do Registro ou conexão a banco.

## 1. Identificação da rotina de sincronização

A função `FUN_753a7031(this, destination)` executa duas operações principais:

1. Copia integralmente o bloco apontado por `this+0x28` para `destination+0x28`, usando o tamanho calculado por `this+0x20 * this+0x04 * 4`.
2. Percorre as linhas e os registros associados. Para cada registro, copia o DWORD em `record+0x0c` para o registro correspondente no destino somente quando o valor da origem é diferente de zero.

A cópia do bloco paralelo é incondicional para o tamanho calculado; a cópia dos campos `record+0x0c` é condicional ao valor não nulo na origem.

## 2. Chamadores diretos encontrados

A busca no conjunto exportado identificou três chamadores de `FUN_753a7031`:

- `FUN_75373db1`
- `FUN_753c10ac`
- `FUN_753c14f0`

Nos três fluxos, a rotina é usada em caminhos específicos de reconciliação/resultado de operações, para transferir o estado do objeto temporário para outro objeto. Em `FUN_753c10ac` e `FUN_753c14f0`, por exemplo, aparece após resultados `0x40eda` ou `0x80040e21` em subfluxos de processamento; não se deve generalizar essa condição para todos os chamadores.

Isso comprova que `+0x28` participa de sincronização/cópia entre instâncias da estrutura. Não identifica, por si só, a semântica de domínio do bloco.

## 3. Ciclo de vida observado de +0x28

Em `FUN_7537178d`:

- aloca `+0x24` e `+0x28` com o mesmo tamanho: `rows * width_dwords * 4`;
- no caminho de inicialização sem origem, chama `FUN_75371a97`;
- `FUN_75371a97` executa `memset(this+0x28, 0, rows * width_dwords * 4)`;
- no caminho com origem, o bloco de destino `+0x28` também é zerado por `FUN_75371a97`; em seguida, a rotina de sincronização/cópia `FUN_753a7031` é um caminho separado usado pelos chamadores identificados.

A evidência atual permite descrever `+0x28` como bloco paralelo, zerado na inicialização e copiado integralmente em sincronizações específicas. Não permite chamá-lo definitivamente de cache, estado derivado, máscara de dirty bits ou segunda bitmap funcional.

## 4. Limite de inicialização de +0x24

No caminho sem origem de `FUN_7537178d`:

- `+0x24` e `+0x28` são alocados com `rows * width_dwords * 4` bytes;
- `FUN_75371a97` zera apenas `+0x28`;
- o despacho virtual no slot `+0x20` de `PTR_FUN_753d6160` chega a `0x753734e2`;
- `0x753734e2` preenche explicitamente 16 bytes do ponteiro recebido com `0xff` e percorre duas entradas de GUID, avançando o destino em 8 bytes por entrada;
- as duas entradas não correspondem ao GUID exigido pelo filtro de limpeza de `FUN_75371ab0`, conforme AUD-22.

Portanto, está demonstrado que os primeiros 16 bytes de `+0x24` recebem `0xff` nesse caminho. **Não está demonstrado que o restante da alocação seja inicializado por esse método.** Não se deve extrapolar o padrão dos primeiros 16 bytes para todo o buffer.

## 5. Matriz de evidência

| Operação | Campo | Evidência | Conclusão permitida |
|---|---|---|---|
| Alocação | `+0x24` | `FUN_7537178d` | tamanho rows × width × 4 |
| Alocação | `+0x28` | `FUN_7537178d` | mesmo tamanho |
| Zeragem | `+0x28` | `FUN_75371a97` | zeragem integral do tamanho calculado |
| Inicialização em massa | primeiros 16 bytes de `+0x24` | `0x753734e2` | preenchimento com `0xff` |
| Limpeza individual | `+0x24` | `FUN_753cbde5` | desliga bit indexado por linha/índice |
| Consulta | `+0x24` | `0x75371f2e` | testa bit indexado |
| Sincronização | `+0x28` | `FUN_753a7031` | cópia integral entre objetos |
| Sincronização | `record+0x0c` | `FUN_753a7031` | copia somente valores não nulos |

## 6. Pendências mantidas

1. Localizar todos os consumidores que leem ou alteram `+0x28` fora da rotina de cópia.
2. Identificar se há inicialização adicional para a região de `+0x24` além dos primeiros 16 bytes.
3. Localizar setters positivos individuais do bitmap principal, se existentes.
4. Resolver os tokens `0x75cd..0x7617` e o significado do terceiro DWORD dos descritores em `DAT_753d7660`.
5. Completar a matriz de wrappers/GUIDs de `FUN_75371ab0`.

## 7. Integridade e limites

O binário analisado tem SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. O pseudocódigo é saída do Ghidra 12.2, não o código-fonte original. A análise foi estática; binários, checkpoints e configurações originais permaneceram intocados.
