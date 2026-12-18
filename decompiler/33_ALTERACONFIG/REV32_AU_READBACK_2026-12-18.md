# REV32-AU — contratos do registro TLS e wrappers de arquivo

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `decompiler/utilitários/MSVBVM60.DLL`  
SHA-256 da DLL: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`  
ImageBase: `0x66000000`

## 1. Proveniência e reprodução

O workflow anterior de análise integral REA/Ghidra foi encerrado antes de gerar dossiers. Para evitar repetir a autoanálise de 4.793 funções, a execução atual restaurou o projeto Ghidra histórico pinado e verificou independentemente o ZIP, o manifesto interno, o SHA-256 do projeto e as duas cópias preservadas da DLL. A análise foi feita numa cópia gravável do projeto; o projeto arquivado e os binários originais permaneceram intocados.

- Run: [#50224579208](https://github.com/alexoaraujo/sorteio/actions/runs/50224579208)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17195310657`
- SHA-256 do ZIP: `d42145b376dad8055416790f77a4bfe53f6e13ecbcad832b4d68c650da636c31`
- REA: 7.1.0 havia sido validado no preflight anterior; a análise dirigida reutilizou o projeto Ghidra 12.2 existente, sem repetir `rea analyze` integral.
- Endereços-alvo: 15/15 pseudocódigos exportados; nenhum alvo falhou na descompilação.

## 2. Achado central — não é um contrato EVENT_SINK

A análise dos corpos e referências cruzadas demonstra que os três wrappers finais de REV32-AT pertencem ao subsistema de I/O de arquivos do runtime VB6:

| VA | Wrapper | Callee efetivo | Evidência semântica |
|---|---|---|---|
| `0x660ECB25` | chamada protegida por lock | `0x660ECB97` | `WriteFile`; tradução LF → CRLF em modo texto |
| `0x660ECDA0` | chamada protegida por lock | `0x660ECE12` | `SetFilePointer`; limpa flag 0x02 no sucesso |
| `0x660ECE92` | chamada protegida por lock | `0x660ECEFA` | `CloseHandle`; limpa/libera a entrada |
| `0x660ECF8A` | operação de lock/unlock | `LockFile` / `UnlockFile` | bloqueio de região do arquivo |

O wrapper comum verifica o índice contra `DAT_6610C300`, consulta um bit ativo no registro de stride `0x24`, adquire a seção crítica associada ao slot, executa a operação e libera a seção crítica. As referências cruzadas confirmam as cadeias `0x660D6227 → 0x660ECB25`, `0x660D623E → 0x660ECDA0` e `0x660D6268 → 0x660ECE92`.

**Conclusão:** estes endereços não são `FindConnectionPoint`, `Advise`, cookies COM nem callbacks EVENT_SINK. São wrappers sincronizados de operações de arquivo Win32. A coincidência de offsets ou a presença de TLS não deve ser usada para unir as duas famílias.

## 3. Produtor TLS — `0x660D3F63`

O único callsite direto identificado continua sendo `0x660D3B7C`, dentro de `__vbaFileOpen` (`0x660D388A`). O listing do callsite mostra:

```asm
660D3B75  push esi
660D3B76  push dword ptr [EBP+0x10]
660D3B79  push dword ptr [EBP-0x8]
660D3B7C  call 0x660D3F63
```

O callee usa três argumentos e retorna com limpeza de 12 bytes (`RET 0x0C`). O disassembly em `0x660D3F63` confirma as origens:

| Argumento | Origem no caller | Destino no slot de stride 0x0C |
|---|---|---|
| 1 | `uStack_c` | `entry+0x04` (DWORD) |
| 2 | `param_3` | `entry+0x00` (WORD) |
| 3 | `ESI = puVar5` | `entry+0x08` (DWORD ponteiro) |

A rotina obtém o contexto por `TlsGetValue(DAT_6610EE7C)`, lê `context+0x18`, usa `context+0x08` como ponteiro do array e `context+0x0C` como contagem WORD. Percorre slots com stride `0x0C`, procura um campo WORD inicial igual a zero e, quando cheio, amplia a capacidade em oito entradas. A rotina de crescimento é `0x660D13E9`. Depois inicializa o slot com os três argumentos.

A rotina chamadora `__vbaFileOpen` valida `param_3` no intervalo 1..0x200, chama `FUN_6600B240(uStack_c,param_3,0)` antes da abertura e só depois registra o ponteiro `puVar5`. O registro variável apontado por `puVar5` contém o modo em `+0x00`, o índice retornado pelo subsistema de arquivo em `+0x04`, estado/posição em campos posteriores e o caminho iniciado em `+0x38`.

A hipótese de que `param_3` seja o número de arquivo VB é consistente com a validação 1..512 e com o uso de `__vbaFileOpen`, mas a confirmação final da semântica de `uStack_c` e da relação com `FUN_6600B240` fica para o próximo lote de produtores/consumidores.

## 4. Consumidor/cleanup — `0x660D4B5C`

O corpo de `0x660D4B5C` usa:

- `record+0x04`: índice usado pelos wrappers de arquivo;
- `record+0x0C`: posição/contador atualizado pelo retorno da operação;
- `record+0x1C`: flag de associação/cleanup pendente.

Se a flag `+0x1C` está ativa, chama `0x660D623E(index, record+0x0C, 0)` para reposicionar/limpar estado. Em seguida chama `0x660D6227(index, buffer, length)`, soma a quantidade efetivamente processada em `record+0x0C`, e limpa ou mantém a flag `+0x1C` conforme o resultado.

Os callsites encontrados para `0x660D4B5C` incluem:
- `0x66020259` e `0x660207B8`: caminhos de manutenção/teardown;
- `0x660D4A50` e `0x660D4A6C`: parser/atualizador interno do registro;
- `0x660E4A05`: procedimento identificado como `__vbaFileSeek`;
- `0x660E4B3A`: procedimento identificado como `rtcFileLength`;
- `0x660C91E9`: consumidor adicional ainda sem nome semântico.

A evidência direta de `WriteFile`, `SetFilePointer`, `CloseHandle`, `LockFile` e `UnlockFile` confirma que esta família é gerenciamento de arquivo. Não é um destrutor COM genérico.

## 5. Tabela global de handles e sincronização

A família de wrappers usa uma tabela global distinta do array TLS:

- Base de ponteiros de blocos: `DAT_6610C200`.
- Limite de índices: `DAT_6610C300`.
- 32 slots por bloco (`index >> 5`, `index & 0x1F`).
- Stride do slot: `0x24`.
- Flag de estado: byte em `slot+0x04`; bit 0 indica entrada ativa.
- Estado de inicialização da seção crítica: DWORD em `slot+0x08`.
- `CRITICAL_SECTION`: começa em `slot+0x0C`.

`0x660F1C2C` inicializa a seção crítica sob o lock global identificado pelo literal `0x11`, se ainda não inicializada, e executa `EnterCriticalSection`. `0x660F1C91` executa `LeaveCriticalSection`. Os wrappers chamam esses helpers antes e depois da operação de arquivo.

O array TLS de stride `0x0C` e a tabela global de handles de stride `0x24` são estruturas diferentes, com produtores e ciclos de vida distintos.

## 6. Evidências exportadas

O artefato contém:
- `summary.tsv`: 15/15 endereços e status de descompilação;
- `references.tsv`: 74 referências cruzadas observadas nos 15 alvos;
- `function-*.c`: 15 pseudocódigos;
- `window-*.asm`: janelas de disassembly;
- `callsite-*.asm`: janelas dos callsites diretos;
- `memory-map.txt`: image base e intervalos das seções;
- `source-sha256.txt`: identidade da DLL analisada.

## 7. Testes, limites e conclusão

**PASS**
- restauração e verificação do projeto Ghidra histórico;
- identidade SHA-256 da DLL preservada;
- image base `0x66000000` e mapeamento das seções confirmados;
- 15/15 alvos descompilados;
- referências diretas confirmam os três wrappers e os seus callsites;
- pseudocódigo e disassembly confirmam chamadas Win32 de arquivo.

**PENDENTE**
- semântica exata de `uStack_c` e do lookup `FUN_6600B240`;
- produtores/consumidores do índice global de handle;
- ciclo de vida completo do registro variável `puVar5`;
- ligação de cada caminho de cleanup ao encerramento da thread;
- comparação final com o caminho EVENT_SINK em nível de objeto, sem assumir relação.

**NÃO EXECUTADO**
- runtime DLL original;
- ativação COM;
- abertura real de arquivos ou manipulação do sistema de arquivos;
- conexão SQL Server;
- compilação ou execução do executável Sorteio.

**Estado REV32-AU: PARCIAL COM CONTRATO DOS TRÊS WRAPPERS RESOLVIDO.** A evidência elimina a hipótese de que os três wrappers sejam APIs de connection point/Advise. O componente MSVBVM60.DLL permanece em recuperação global; os 15/15 são somente a cobertura do conjunto dirigido deste marco, não percentual de recuperação integral da DLL.

## 8. Próximo marco

Prosseguir para REV32-AV com análise dirigida de:
1. `0x660DD2EB` — produtor de `uStack_c`;
2. `0x6600B240` — lookup/validação da chave e do número de arquivo;
3. `0x660D61F5` — abertura e alocação do índice de handle;
4. `0x660F1BE3` e `0x660F1B50` — resolução e liberação do slot global;
5. `0x660D13E9` — crescimento do array TLS;
6. `0x660D400B` e `0x6600A0F3` — contratos de erro e validação.

Manter o projeto Ghidra histórico como base imutável e executar a próxima análise somente numa nova cópia.
