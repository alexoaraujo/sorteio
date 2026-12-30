# AUD-526 — Inspeção passiva do projeto Ghidra e limites dos exports para recuperação de body bounds

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Base verificada antes da escrita:** `806754112fe9d4f36b2490e882c25f25871f576a`  
**Escopo:** inspeção estática dos artefatos históricos já baixados. Nenhum projeto foi aberto no Ghidra e nenhum binário foi executado.

## 1. Objetivo

Dar sequência à AUD-524/AUD-525 e verificar se os artefatos históricos disponíveis permitem determinar os limites de corpo (body bounds) das funções em torno de `0x103C99`, `0x103CA7`, `0xFD05D`, `0xFD06C` e `0xFD40A`. A questão principal permanece: o destino `0xFD06C` do salto observado em `0x103CA2` pertence ao corpo de `ProcCallEngine` ou a outra região/função?

## 2. Inspeção do projeto compactado

O ZIP `msvbvm60-project.zip` contém `project.tar.gz` (6.860.599 bytes). A listagem do TAR mostrou um projeto Ghidra com:
- `recovery.gpr` vazio;
- `recovery.rep/project.prp`;
- `recovery.rep/idata/00/00000000.prp`;
- `recovery.rep/idata/00/~00000000.db/db.1.gbf` (22.511.616 bytes);
- índices e journal da pasta `idata`.

O arquivo `00000000.prp` identifica o item de projeto como `CONTENT_TYPE=Program`, `NAME=MSVBVM60.DLL`, `FILE_ID=a104eaf63333048680317`. O arquivo de dados `db.1.gbf` foi apenas identificado por tamanho e primeiros bytes; não foi interpretado como banco Ghidra. Os metadados examinados não expõem Listing, instruções, intervalos de função ou body bounds.

**Limite:** a presença do banco binário do projeto não equivale a evidência legível dos limites das funções. Decodificá-lo exigiria um leitor compatível com o formato Ghidra ou abrir o projeto, ações fora desta inspeção passiva. Nenhuma conclusão de body ownership pode ser extraída somente dos arquivos XML/índices examinados.

## 3. Esquema efetivo dos exports de shards

Foram enumerados os 16 ZIPs de shards locais. Todos usam arquivos tabulares com estes cabeçalhos:
- `functions.tsv`: `rva\tstatus`;
- `flows.tsv`: `function_rva\tsource_rva\tflow_type\ttarget_rva`.

Os exports incluem também `pseudocode/*.c`, `manifest.json`, `export.log` e `complete.txt`. Não foi encontrado, no esquema tabular exportado, campo de início/fim de corpo, tamanho de função, endereço final, bytes de instrução ou Listing disassembly. O pseudocódigo só existe para funções exportadas como candidatas; as duas funções classificadas como unavailable continuam sem pseudocódigo.

A verificação confirma que o dataset atual não permite estabelecer se `0xFD06C` está dentro do corpo de `ProcCallEngine`. A ordenação numérica entre entradas de `functions.tsv` não substitui um limite de corpo: funções podem conter blocos não contíguos, saltos, dados ou regiões sobrepostas/partilhadas, e o índice de entradas não define esses limites.

## 4. Estado das cinco referências

| RVA | Evidência preservada | Conclusão permitida |
|---|---|---|
| `0x103C99` | Entrada nomeada `MethCallEngine`; flow `0x103CA2 -> 0xFD06C` | Transferência registrada; corpo/destino sem ownership demonstrado |
| `0x103CA7` | Entrada adjacente e pseudocódigo próprio exportado | Função distinta no índice; pseudocódigo não prova relação com `0x103C99` |
| `0xFD05D` | Entrada nomeada `ProcCallEngine`; status unavailable | Sem pseudocódigo próprio |
| `0xFD06C` | Destino de salto registrado em `flows.tsv` | Não há registro de body bounds que permita atribuição |
| `0xFD40A` | Entrada adjacente e pseudocódigo próprio exportado | Função distinta no índice; não é substituto do pseudocódigo unavailable |

## 5. Consequência para a reconstrução

1. A hipótese de que `0xFD06C` seja código pertencente a `ProcCallEngine` continua **plausível, mas não comprovada**.
2. Não é permitido classificar `MethCallEngine` como wrapper, alias ou tail-call de `ProcCallEngine` com base apenas no flow exportado.
3. Os pseudocódigos de `0x103CA7` e `0xFD40A` continuam sendo evidência de funções adjacentes, não das duas funções unavailable.
4. Nenhum código-fonte VB6, C# ou Python foi atualizado: falta evidência semântica para converter estes fluxos em comportamento de alto nível.

## 6. Próxima coleta mínima necessária

Para resolver a atribuição de `0xFD06C`, a próxima evidência necessária é uma extração controlada do banco Ghidra já preservado, que exponha, no mínimo:
- endereço de entrada e intervalo/endereço final de cada função relevante;
- instruções/bytes e seus endereços em torno de `0x103C99–0x103CB0` e `0xFD05D–0xFD420`;
- flags de sobreposição, blocos compartilhados ou referências de fluxo que expliquem saltos entre funções.

Para as duas funções unavailable, uma nova execução de análise deverá registrar individualmente mensagem de erro/estado do decompilador, tempo por função e exceções, sem relaxar os gates de timeout ou disponibilidade. Esta auditoria não inicia workflow nem modifica a automação histórica.

## 7. Segurança e integridade

- Inspeção somente leitura dos ZIPs e metadados; nenhum executável foi iniciado.
- Não foi carregado `MSVBVM60.DLL`, nem OCX/ActiveX.
- Nenhuma alteração de Registry, banco de produção ou Neon.
- Nenhum workflow foi executado.
- Nenhum código-fonte VB6/C#/Python foi alterado.
- Não foi executado build ou teste.

## 8. Decisão

**HOLD — body ownership de `0xFD06C` não determinado.** O artefato Ghidra está preservado, mas os exports textuais disponíveis não carregam os limites de corpo ou o Listing necessário. A retomada deve priorizar extração passiva e versionada desses metadados, mantendo a distinção entre fato observado, hipótese e semântica ainda não comprovada.
