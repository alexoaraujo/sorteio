# AC-R42 — rastreamento do despacho +0x710 e do consumidor do Variant global

**Data:** 2026-12-19  
**Branch:** `decompiler`  
**Estado:** PARTIAL  
**PE:** `AlteraConfig.exe`, SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`  
**Preservação:** binários originais não alterados/executados; nenhuma compilação; sem acesso ao Registro.

## 1. Custódia e reprodução dos artefatos

Os ZIPs históricos foram baixados novamente e seus SHA-256 foram comparados com os valores do checkpoint AC-R40/roadmap:

| Artefato | ID | SHA-256 verificado |
|---|---:|---|
| Índice SQLite | 16800562688 | `1f7586b434fb06099adb48d95bf7296a228792b376036ec8ed877ca0f48d862a` |
| Desassemblagem | 16797424078 | `3bc84f0b6513352adedffb1b9d722694b16acf09b7a9e29eb45fe0359b92dd2b` |
| Decompilação Ghidra | 16796404688 | `b5e028e61b748ca454b4f379e291bc78490a00abcce279d573bdcbafd8b87316` |
| Runtime checks | 16798509711 | `cbaf28fc76cc2102eb725d0cc113bb1e38ebca1d9900ba3ed6390ea63df65c54` |
| Contratos | 16799040482 | `ff98470da0dbece88c9f25a0c2d32055fdf01ffa54bc79b6f6d44d13c45113c2` |

O índice SQLite passou em `PRAGMA integrity_check = ok`; contém 3.588 registros, 1.038 fluxos Ghidra, 2.380 arestas lineares e 24 entradas de função. O ZIP de desassemblagem contém 18.779 instruções e 2.380 arestas.

## 2. frmConfigura+0x710 — identidade estrutural e ausência de chamador direto

A tabela `MARCO05_REV8_VTABLES.json` resolve o slot 1808 (`+0x710`) de frmConfigura para o corpo RVA 45360 / VA `0x0040B130`. O thunk correspondente é RVA 15502 / VA `0x00403C8E`, cujo único corpo é um salto relativo para `0x0040B130`.

A leitura independente de `objdump.asm` encontrou apenas uma ocorrência textual de `0x00403C8E`: a própria instrução do thunk. A tabela `ghidra_flows.tsv` contém 1.038 fluxos e nenhum `target_rva=b130`. As 2.380 arestas lineares não contêm destino direto para RVA `0xB130`. A varredura anterior de AC-R41 também não encontrou `CALL [reg+0x710]` nem operando de memória com deslocamento `0x710`.

**Limite:** isso exclui apenas as formas diretas e referências representadas nesses artefatos. Não exclui despacho por índice/descritor, chamada via ponteiro calculado, callback de runtime ou mecanismo externo.

## 3. O que Proc_0_6_40B130 faz de fato

O corpo `0x0040B130` recebe a instância frmConfigura em `arg_8` e monta um SAFEARRAY Variant com 20 elementos (índices 0–19). São dez pares nome/referência ByRef:

| Índices | Nome | Campo da instância | Descritor |
|---|---|---:|---:|
| 0–1 | Nm_Server | +0x34 | 0x4008 |
| 2–3 | Nm_Database | +0x38 | 0x4008 |
| 4–5 | User | +0x3C | 0x4008 |
| 6–7 | Password | +0x40 | 0x4008 |
| 8–9 | StrConexao | +0x44 | 0x4008 |
| 10–11 | AbreDialogoImpressao | +0x48 | 0x4008 |
| 12–13 | ImprimeNotaAbaixoColorida | +0x4C | 0x4008 |
| 14–15 | PathFotos | +0x50 | 0x4008 |
| 16–17 | LayOutPlano | +0x54 | 0x4008 |
| 18–19 | Cd_Cliente | +0x58 | 0x4002 |

No final:
- `0x0040B575`: chama `rtcArray`;
- `0x0040B586`: prepara o endereço do Variant local;
- `0x0040B589`: carrega `0x0040E038` como destino;
- `0x0040B58E`: chama `__vbaVarMove`.

O projeto aponta para a base global `0x0040E008` por meio do campo RVA `0x24BC`; `0x0040E038` corresponde a base + `0x30`. A análise de referência absoluta no PE encontrou apenas o operando produtor já conhecido. Não foi encontrado leitor literal no .text.

## 4. Separação de frmVBGuard.SetProgrammerData

O caminho de `frmVBGuard.SetProgrammerData` não fecha o consumidor do Variant global:
- `modVBGuard.Proc_1_0_40B5D0` constrói um array local de dois elementos e chama `frmVBGuard+0x6F8`;
- `SetProgrammerData` em `0x0040D330` lê os índices 0 e 1 do argumento recebido;
- os valores são copiados para os campos de frmVBGuard `+0x34` e `+0x38`;
- não há leitura de `0x0040E038` nesse método nem identidade entre o array local de dois elementos e o SAFEARRAY global de vinte elementos.

**Resultado:** a hipótese de que `SetProgrammerData` seja o consumidor do Variant `0x0040E038` fica **rejeitada para esse caminho específico**. O consumidor geral continua PENDING.


## 4-A. Exclusão do callback individual dos controles

A auditoria REV32-AA enumerou as 25 entradas de controles de frmConfigura e os 25 campos auxiliares `aux+0x18`:
- somente três callbacks não nulos: `cmdOk` → `0x004071F0`, `optLoto` → `0x0040AB30` e `optLotoMania` → `0x0040AE30`;
- o registro `Form` (índice 13) tem callback nulo;
- o thunk de método `0x00403C86 → 0x0040B130` consta no inventário de 14 adaptadores da classe, mas não é um dos três callbacks gravados em `aux+0x18`.

**Resultado:** `Proc_0_6_40B130` não é callback individual de nenhum dos 25 controles conhecidos, nem callback do registro `Form` nessa tabela. Isso não exclui um evento de formulário registrado por outro descritor/runtime ou um método chamado por outro dispatcher.


## 4-B. Semântica do helper runtime `__vbaVarMove`

A DLL runtime usada na revisão foi analisada pelo artefato `recovery-MSVBVM60.DLL-disassembly` (ID 16752856066; SHA-256 `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`) e pelo contrato de exports (ID 16753225635; SHA-256 `53a6c10861e50ed39794080e5dea5c5630a3455cecd1f2c3ecd657fea89cb4b9`).

O export `__vbaVarMove` é ordinal 145, RVA `0x106B2E`, VA `0x66106B2E`. Seu corpo coloca ECX em ESI (destino) e EDX em EDI (origem), trata/libera o conteúdo anterior do destino conforme o tipo Variant, copia os campos do Variant de origem para o destino e zera o tipo da origem (`[EDI]=0`) antes de retornar. Portanto, a chamada em `0x0040B58E` é uma **transferência de propriedade/movimentação do Variant local para o global**, não uma rotina que procure ou execute um consumidor.

**Resultado:** o helper runtime confirma a natureza de publicação do valor em `0x0040E038`; não fornece evidência de leitura posterior nem de invocação de `Proc_0_6_40B130`.

## 5. Conclusões e estado

| Pergunta | Estado AC-R42 |
|---|---|
| Slot frmConfigura+0x710 → corpo | CONFIRMADO: `0x0040B130` |
| Corpo monta 20 elementos | CONFIRMADO |
| Global destino = `0x0040E038` | CONFIRMADO |
| Chamador direto no PE | NÃO ENCONTRADO |
| Chamador via dispatcher/runtime | PENDING |
| Leitor literal no .text | NÃO ENCONTRADO |
| SetProgrammerData lê esse Variant | REJEITADO para o caminho analisado |
| Consumidor global final | PENDING |
| Equivalência semântica | NÃO CERTIFICADA |

Não foi executado o PE nem DLL, não houve compilação, nem ativação COM, conexão SQL ou acesso ao Registro.

## 6. Próxima etapa — AC-R43

1. Reconstruir o descritor completo de frmConfigura e a tabela de eventos/métodos para determinar se o índice 6 corresponde a callback de formulário ou membro chamado por dispatcher.
2. Rastrear no MSVBVM60 o acesso à área global do projeto (base `0x0040E008`, deslocamento `+0x30`) e identificar qualquer caminho genérico que possa ler o Variant sem referência absoluta no PE.
3. Analisar a ordem de inicialização e callbacks de frmConfigura para testar estaticamente a hipótese de invocação durante Load/Activate/Initialize.
4. Manter o consumidor e o chamador como PENDING até surgir referência/dado de fluxo positivo.
