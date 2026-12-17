# Ponto de continuidade — Sorteio / AlteraConfig
Data: 2026-12-17
Branch de trabalho: `decompiler`
Branch de referência do pacote publicado: `main`

## Sincronização de referências

- `main`: `6d71e2628338a35b9429853f365157162c76d6c9` (publicação inicial do pacote `Sorteio/`).
- `decompiler`: sincronizada por commits atômicos; este documento é adicionado após a atualização de `ANALISE_FORENSE.md`.
- `Sorteio/Sorteio.exe` em `main`: 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- `decompiler/sorteio_original/Sorteio.exe`: mesmo blob Git. O PE é o mesmo artefato, não uma nova versão.
- `Sorteio/decompile/Sorteio.bas`: blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, 24.574 linhas, cabeçalho VB Decompiler 8.3.538. Segunda listagem descompilada; não é fonte VB6 original.
- `Sorteio/decompile/Sorteio.txt`: blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`, inventário de objetos/rotinas.
- `Sorteio/ctrlPainel.txt`: blob `7a83ccce81a73e6901e48a7b883d39309d19c095`, inventário de interface do OCX.

## Conclusões técnicas sincronizadas

1. **Conexão compartilhada por Registro:** AlteraConfig grava e Sorteio lê `User`, `Password`, `Nm_Server`, `Nm_Database`, `StrConexao` na seção `Conexao`. O consumidor identificado no Sorteio é `basRotinasBingo.Proc_5_0_485DD0`, rotulado `IniVarConexao`.
2. **Namespace condicional:** revisão 11 identifica `rtcImmediateIf` ordinal 681 escolhendo `LOTO`/`LOTOMANIA` no AlteraConfig. No Sorteio, o global `0x004DC0C4` recebe `LOTO` quando está vazio. A seleção é comum/condicional; não prova o valor do Registro em uma execução concreta nem todos os caminhos de inicialização.
3. **META.INI:** o literal `META.INI` também é AppName de chamadas VB6 ao Registro para chaves como `Cliente`. Isso não prova abertura de arquivo físico `meta.ini` pelo AlteraConfig. O arquivo físico versionado deve ser tratado separadamente; não reproduzir credenciais neste documento.
4. **ADO:** revisão 11 mapeia ConnectionString +24, Open +50 com argumentos BSTR vazios e Options=-1, State +88 e teste de estado. Isso não comprova conexão SQL ao vivo, execução SQL ou escrita no banco.
5. **CRIPTO:** AlteraConfig e Sorteio têm rotinas/call-sites próprios. Equivalência byte a byte, code page ANSI e caracteres acima de 0x7F ainda precisam de teste controlado sem credenciais reais.
6. **Mapa global `0x0040E038`:** produtor confirmado; consumidor externo ainda não confirmado. A integração de conexão não depende desse mapa, pois o Registro está observado em ambos os executáveis.
7. **VBGuard:** `+0x30C → TxtCondErro`, `+0x314 → TxtErro`; literal `0x004046B8` é BSTR UTF-16 `CRIPTO`. O significado semântico do marcador e o campo `+0x34` permanecem em aberto.

## Revisão 11 — escopo e limites

Readback `MARCO05_REV11_READBACK.md` registra CI 30 PASS nos runs 49391678673, 49391678352 e 49391678554; artefato 16808548871 verificado por SHA-256/CRC/conteúdo; quatro ZIPs de origem e manifestos verificados. O relatório registra 259 instruções/742 bytes nos callbacks de unwind, com delta normal de pilha zero dentro das premissas. `local_original_bytes_verified=false`, `live_sql_verified=false` e `semantic_equivalence=false`. Não elevar Marco 05 a concluído.

## Pendências prioritárias

| Prioridade | Tarefa | Critério de conclusão |
|---|---|---|
| P0 | Rastrear inicialização de `[0x004DC0C4]` no Sorteio | Callers e fluxo de seleção de produto demonstrados por CFG/def-use |
| P0 | Comparar CRIPTO entre os dois EXEs | Algoritmo, conversão ANSI, bytes e testes ASCII/acentos/>0x7F reproduzidos sem segredos |
| P1 | Investigar `frmVBGuard +0x34` e marcador `CRIPTO` | Origem, setter e todos os usos rastreados |
| P1 | Buscar consumidores de `0x0040E038` e quatro parâmetros extras | Receptor confirmado por fluxo de dados/call-site; ausência não inferida de busca linear |
| P1 | Correlacionar `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema` com Sorteio | Consumidores e persistência demonstrados |
| P2 | Atualizar matriz global de equivalência | Evidência de execução controlada em ambiente VB6/ADO, sem tocar banco real |

## Artefatos de referência

- `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/ANALISE_FORENSE.md`
- `decompiler/33_ALTERACONFIG/MARCO05_REV11_READBACK.md`
- `decompiler/33_ALTERACONFIG/MARCO05_REV11_NAMESPACE_UNWIND.json`
- `decompiler/33_ALTERACONFIG/verify_marco05_rev11.py`
- Publicação principal: `main:Sorteio/decompile/Sorteio.bas`

## Estado de certificação

**Marco 05 permanece PARTIAL.** Não há comprovação de equivalência semântica integral, execução original, conexão SQL real, escrita em banco, nem consumidor do mapa global. As listagens descompiladas são evidência técnica, não fonte VB6 recompilável.
