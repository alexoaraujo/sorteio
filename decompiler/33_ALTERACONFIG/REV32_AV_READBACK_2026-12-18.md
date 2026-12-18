# REV32-AV — identidade do contexto, números de arquivo e ciclo de vida do handle

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL` — SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50224840335](https://github.com/alexoaraujo/sorteio/actions/runs/50224840335)
- Conclusão do job: `success`
- Artefato: ID `17195052097`
- SHA-256 do ZIP: `40a922995bb3da2cae56c9b85d4a805b1d5c0a3d03406f92819d1e0057f41c9f`
- Projeto-base: projeto Ghidra histórico restaurado e verificado; cópia de trabalho isolada.
- Cobertura dirigida: **23/23 endereços com pseudocódigo**; 152 referências cruzadas.

## 2. `uStack_c` — identidade do contexto TLS

`0x660DD2EB` lê o valor TLS em `DAT_6610EE7C`, chama `0x6600A11F` para obter o contexto atual e grava o identificador em `uStack_c`:

- sem contexto: `uStack_c = 0`;
- com contexto e `DAT_6610EE80 == 0`: usa o DWORD em `context+0x14`;
- caso contrário: chama `0x660D6433` e usa o DWORD em `returned_context+0x0C`.

Assim, o primeiro campo do registro TLS de stride `0x0C` não é um cookie COM: é uma chave de contexto usada na procura do registro de arquivo.

## 3. `0x6600B240` — lookup e remoção da associação

A função percorre o array TLS já identificado em REV32-AU. Para cada entrada não vazia, compara:
- `entry+0x04` com a chave de contexto;
- `entry+0x00` com o número de arquivo.

Quando o terceiro argumento é zero, retorna o ponteiro armazenado em `entry+0x08` sem remover a entrada. Quando é diferente de zero, zera o WORD em `entry+0x00` e retorna o mesmo ponteiro, liberando o slot para reutilização.

A comparação da chave de contexto é condicional: para números de arquivo acima de `0xFF`, o código usa a via de numeração estendida e consulta `0x6600A0F3`; se a capability consultada não permite o caso, dispara o erro 5. O caminho estendido não deve ser confundido com um identificador COM.

## 4. Ciclo de vida da tabela global de handles

| Rotina | Contrato recuperado |
|---|---|
| `0x660F1BE3` | valida índice/bit ativo e retorna o HANDLE Win32 guardado no slot global; erro 9 para slot inválido |
| `0x660F1B50` | invalida/libera slot, grava `INVALID_HANDLE_VALUE`; trata índices 0, 1 e 2 com `SetStdHandle` quando o modo global de stdio está ativo |
| `0x660D61F5` | wrapper fino para `0x660EC4D8`, caminho de abertura/registro do handle |
| `0x660D13E9` | chama método indireto no objeto allocator `DAT_6610E688`, slot de vtable `+0x10`, passando ponteiro antigo e tamanho novo; usado no crescimento do array TLS |
| `0x660D400B` | converte o estado de erro corrente em código de erro do runtime; os códigos 0x1C, 0x18 e 0x16 têm mapeamentos especiais |

A tabela global de handles continua com blocos de 32 entradas, stride `0x24`, limite `DAT_6610C300`, flag ativa em `slot+0x04`, HANDLE em `slot+0x00` e seção crítica em `slot+0x0C`. Isso é independente do array TLS de stride `0x0C`.

## 5. Modelo reconstruído

O caminho confirmado agora é:

1. `__vbaFileOpen` obtém a chave de contexto TLS em `0x660DD2EB`.
2. Valida/consulta a associação `(context_key, file_number)` em `0x6600B240`.
3. Abre o arquivo através do caminho `0x660D61F5 → 0x660EC4D8`.
4. Aloca um registro variável que contém o índice do handle global, estado/posição e caminho.
5. Registra no array TLS a tupla `(file_number, context_key, record_pointer)` por `0x660D3F63`.
6. As operações de escrita, seek, lock e close resolvem o índice global para HANDLE Win32 e são serializadas pela seção crítica por slot.
7. O caminho de remoção marca o slot TLS como livre e o caminho de close invalida o HANDLE global.

A etapa 3 e o helper de contexto `0x660D6433` ainda precisam de readback específico para fechar todos os ramos e flags, mas o vínculo entre chave TLS, número de arquivo e ponteiro do registro está demonstrado por produtor e consumidor.

## 6. Evidências, limites e testes

**PASS**
- 23/23 alvos decompilados no projeto Ghidra restaurado;
- 152 referências cruzadas exportadas;
- lookup e remoção da associação TLS confirmados no corpo de `0x6600B240`;
- chave de contexto confirmada em `0x660DD2EB`;
- resolução e liberação do HANDLE global confirmadas por `0x660F1BE3` e `0x660F1B50`;
- caminho de arquivo Win32 permanece distinto dos contratos EVENT_SINK.

**PENDENTE**
- corpos completos de `0x660EC4D8`, `0x660D6433` e `0x6600A11F`;
- ciclo de vida de todas as flags do slot global;
- análise de todas as saídas excepcionais e cleanup de thread;
- runtime e equivalência com o VB6 original não executados.

**NÃO EXECUTADO:** binário original, APIs Win32 em execução, COM, SQL Server ou compilação VB6.

**Estado REV32-AV: PARCIAL; chave TLS e lookup/remoção de número de arquivo recuperados.** Os 23/23 medem apenas o conjunto dirigido deste marco, não recuperação integral de MSVBVM60.DLL.

## 7. Próximo marco — REV32-AW

1. `0x660EC4D8`: implementação de abertura e publicação de handle;
2. `0x660D6433`: seleção do contexto alternativo;
3. `0x6600A11F`: criação/obtenção do contexto TLS;
4. `0x6600BF70`, `0x6600BF3B`, `0x6600BF04`: getters/setters do estado de erro e sua propagação;
5. callers de close e cleanup para verificar se todo slot global e TLS é liberado exatamente uma vez.
