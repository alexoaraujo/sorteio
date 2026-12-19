# AC-R46 — validação física do ProjectInfo e triagem dos descritores do runtime

Data: 2026-12-19  
Branch: `decompiler`  
Base: AC-R45  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
Blob Git: `4d85f6841e39be69c224c310b01ce9cf9d3063e3`

## 1. Objetivo

Validar no PE bruto o campo RVA `0x24BC` apontado por AC-R44/45, reler as revisões REV32-AC/AD e os scripts de recuperação do projeto Ghidra, sem repetir as buscas de CALL rel32 nem atribuir ao runtime offsets de AlteraConfig.

## 2. Validação PE do RVA 0x24BC

O conteúdo Base64 do executável foi recuperado do branch `decompiler` e decodificado em memória, sem gravar ou alterar o binário.

| Campo | Valor observado |
|---|---|
| Tamanho | 65.536 bytes |
| Assinatura PE | `PE\0\0` |
| Máquina | `0x014C` (x86) |
| ImageBase | `0x00400000` |
| Seção que contém RVA 0x24BC | `.text` |
| VirtualAddress da seção | `0x1000` |
| PointerToRawData | `0x1000` |
| Offset físico correspondente | `0x24BC` |
| Bytes em 0x24BC | `08 E0 40 00 B6 1A 40 00 00 E0 40 00` |
| DWORD little-endian em 0x24BC | `0x0040E008` |

Como a seção tem VA e raw pointer iguais a `0x1000`, o mapeamento RVA→offset para este endereço resulta em `0x24BC`. O DWORD observado confirma fisicamente que o campo documentado em RVA `0x24BC` contém o endereço `0x0040E008`.

Isto confirma o valor do ponteiro/base registrado em REV32-U. Não prova, sozinho, que todo o bloco seja exclusivamente uma tabela de globals, nem identifica qualquer consumidor do Variant em `0x0040E038`.

A sequência de DWORDs seguintes inclui `0x00401AB6` e `0x0040E000`; não lhes atribuo semântica nesta etapa.

## 3. Reconciliação das revisões do runtime

### REV32-AC

O relatório descreve exports EVENT_SINK do MSVBVM60 e um caminho de connection point para `IID_IPropertyNotifySink`, com FindConnectionPoint/Advise/Unadvise. O próprio relatório separa corretamente esse sink de propriedade dos eventos Click dos controles.

### REV32-AD

A revisão aprofunda `EVENT_SINK_QueryInterface` em `0x660C99A5`, a rotina `0x660C9A43`, o wrapper de 0x18 bytes e a associação de callbacks. O binder que conecta os seis callbacks de AlteraConfig a publishers/event sinks continua não identificado. Os cookies individuais e o IID de eventos dos controles também continuam pendentes.

Esses endereços pertencem ao espaço do MSVBVM60 (ImageBase `0x66000000`), não ao espaço do AlteraConfig (ImageBase `0x00400000`). Nenhum offset do runtime foi tratado como offset do executável.

## 4. Projeto Ghidra histórico e workflow BH

O script `restore_msvbvm60_project.py` referencia o manifesto versionado `decompiler/19_MSVBVM60_RESUME/prior-artifacts.json`. Esse manifesto identifica um projeto Ghidra histórico pinado:
- run: `49293726999`;
- commit de origem: `d23aaa6d54d61f6251a31ac4d05388aa43e60f63`;
- artefato `msvbvm60-project`: ID `16754611361`;
- tamanho: 6.577.190 bytes;
- SHA-256 publicado no manifesto: `6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c`;
- SHA-256 do runtime de origem: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.

O workflow REV32-BH restaura esse projeto em cópia de trabalho e executa readback delimitado. A lista de alvos desse script não inclui `0x660C9A43`; portanto, BH não pode ser tratado como prova de readback dessa função. O projeto pinado é uma fonte potencial para a próxima etapa, mas o conteúdo interno do artefato não foi extraído nesta AC-R46.

## 5. Matriz de resultado

| Questão | Estado |
|---|---|
| PE x86 e ImageBase | CONFIRMADOS |
| RVA 0x24BC → offset físico 0x24BC | CONFIRMADO |
| DWORD em RVA 0x24BC | CONFIRMADO: 0x0040E008 |
| Relação 0x0040E008 + 0x30 = 0x0040E038 | CONFIRMADA aritmeticamente |
| Consumidor do Variant 0x0040E038 | PENDENTE |
| Layout completo do bloco ProjectInfo/globals | PARCIAL |
| Função runtime 0x660C9A43 no projeto Ghidra | NÃO EXTRAÍDA NESTA ETAPA |
| Binder dos callbacks de AlteraConfig | PENDENTE |
| IID de eventos e cookies individuais | PENDENTES |
| Dispatcher do slot frmConfigura+0x710 | PENDENTE |

## 6. Conclusão e próxima etapa

AC-R46 fecha uma incerteza física importante: RVA `0x24BC` contém de fato `0x0040E008`. Isso reforça a relação estrutural documentada em REV32-U, mas não fecha a leitura indireta do SAFEARRAY nem o dispatcher do slot `+0x710`.

Próxima etapa: **AC-R47 — extrair e validar o projeto Ghidra histórico pinado e executar readback focado em `0x660C9A43`, `0x660C96CB`, `0x660C96D1`, `0x660C96B3`, além dos xrefs para os thunks `00401D50/56/5C`; correlacionar apenas funções e estruturas demonstradas.** Em paralelo, reconstruir os campos vizinhos de ProjectInfo no PE com base nos consumidores reais, sem nomear campos por mera proximidade.

## 7. Preservação

Análise somente leitura. O EXE foi decodificado em memória para leitura de cabeçalhos/seções/bytes; não foi gravado, executado ou compilado. Nenhum DLL foi alterado ou ativado; nenhum COM, SQL ou Registro foi acessado. Equivalência semântica não certificada. Estado: **PARTIAL**.
