# AUD-552 — Inventário de evidências preservadas para MethCallEngine e ProcCallEngine

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: a9c75e2371a0391061b40988a2e194446fec840d

## Objetivo

Verificar se a branch autorizada contém disassembly, pseudocódigo ou xrefs adicionais para MethCallEngine (0x103C99) e ProcCallEngine (0xFD05D), além das evidências já descritas nos relatórios históricos. A consulta limita-se ao inventário Git preservado; não baixar artefatos externos, reexecutar Ghidra ou carregar DLL.

## Método

- Consultada a árvore Git recursiva do HEAD da branch autorizada.
- Filtrados caminhos por nomes e extensões associados a MSVBVM60, Ghidra, shards, pseudocode, functions.tsv, flows.tsv, manifest.json, analysis.log, export.log e complete.txt.
- Relidos os relatórios AUD-519, AUD-521, AUD-523, AUD-525 e AUD-526.
- Verificado o conteúdo de decompiler/ na branch autorizada.

## Resultado do inventário Git

A árvore contém:
- Sorteio/MSVBVM60.DLL (binário do runtime, não aberto);
- workflow .github/workflows/REA-MSVBVM60-REV32-BH.yml;
- relatórios docs/audits que documentam a proveniência e os resultados históricos;
- ferramentas e saídas de outro alvo, o frame 0x004D0750 do aplicativo Sorteio.

A árvore não contém arquivos preservados com estes nomes/padrões:
- pseudocode/*.c dos shards históricos;
- functions.tsv ou flows.tsv dos shards;
- manifest.json/export.log/complete.txt dos shards;
- analysis.log ou projeto Ghidra histórico extraído;
- diretório 18_MSVBVM60_RECOVERY na branch autorizada.

A ausência acima refere-se exclusivamente à árvore Git da branch examinada. Não significa que os artefatos históricos do GitHub Actions nunca tenham existido: sua existência, IDs e conteúdo foram registrados em AUD-516 a AUD-526.

## Evidências anteriores que permanecem documentadas

- AUD-519: os 16 ZIPs de shard foram baixados e inspecionados como dados; MethCallEngine e ProcCallEngine foram localizados em shards diferentes como unavailable.
- AUD-521: os 16 flows.tsv foram pesquisados para destinos diretos 0x103C99 e 0xFD05D; nenhum foi encontrado.
- AUD-523: foram examinados pseudocódigos de destinos resolvidos de ProcCallEngine, nos shards históricos: fd009.c, ceef9.c, d6381.c, cddb3.c e da28a.c.
- AUD-525: foram examinados pseudocódigos adjacentes 103ca7.c e fd40a.c; eles não são pseudocódigos das duas funções unavailable.
- AUD-526: o schema dos exports não contém body bounds, Listing disassembly ou bytes de instrução; as funções unavailable não têm pseudocódigo exportado.

Os relatórios anteriores contêm sínteses e observações dos arquivos examinados, mas os arquivos brutos .c/.tsv dos shards não estão presentes na árvore Git atual para nova inspeção independente.

## Conclusão

Não foi encontrado material novo no repositório para aprofundar a interpretação das duas funções. O conjunto de evidências disponível nesta branch está esgotado para uma nova inspeção dos pseudocódigos/flows brutos, sem recuperar novamente os artefatos Actions.

Não repetir a varredura de 16 shards nem tentar gerar novos exports nesta etapa. Não usar Sorteio/MSVBVM60.DLL como substituto dos exports, pois o carregamento está proibido.

## Próxima ação segura

Manter HOLD e aguardar autorização específica para recuperar novamente os artefatos históricos do GitHub Actions ou para inspecionar uma cópia descartável do banco Ghidra sob o contrato AUD-546. Sem essa autorização, limitar-se à análise dos relatórios já preservados e não inferir semântica ou body bounds.

## Segurança e integridade

Nenhum artefato binário foi aberto ou baixado nesta etapa. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum Ghidra foi instalado/executado. Nenhum workflow, build ou teste foi executado. Nenhum arquivo de código foi alterado. VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-553

Verificar a existência e o estado dos artefatos históricos no GitHub Actions por metadados de workflow/artifact, sem baixar nem executar conteúdo. Se os artefatos tiverem expirado ou não estiverem acessíveis, registrar o bloqueio. Se estiverem disponíveis, não recuperar bytes sem autorização explícita. Manter HOLD.
