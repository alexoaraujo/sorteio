# AUD-556 — Plano mínimo e controlado para recuperar artefatos dos shards 0 e 12

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 57a659d7f6bfc544b3f90ddf1d4e03c5b4e9f8ad

## Objetivo

Definir um procedimento mínimo para recuperar novamente os artefatos históricos necessários à investigação de MethCallEngine e ProcCallEngine, preservando proveniência e sem abrir o projeto Ghidra ou carregar a DLL. Este documento não executa nem autoriza download.

## Escopo mínimo

Artefatos prioritários:
1. msvbvm60-project — ID 16754611361 — 6.577.190 bytes — SHA-256 6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c.
2. msvbvm60-shard-12 — ID 16754192868 — 189.296 bytes — SHA-256 bb0fa4ef17d300f2f7ac22d4b158d66ff5cb1c4c6ead6d204336fed21097d711.
3. msvbvm60-shard-0 — ID 16755240509 — 180.827 bytes — SHA-256 324dca31194e3c2bfa3430c003fdb6156fb9f6a0dd52fb2171209448234e9a4b.
4. msvbvm60-final-report-1 — ID 16756265310 — 651 bytes — SHA-256 8b1aca2c7740eb551fb215947a6bba5bb90e8a2576d342e7b743a5484d84abbd.
5. msvbvm60-historical — ID 16753983404 — 3.279 bytes — SHA-256 09550cf91ed258eed40406e9e84ef68b54b3818f8858d6028f16885e06d54b6a.

Os tamanhos e hashes são os metadados publicados pelo GitHub Actions, registrados em AUD-553. A expiração observada foi 2027-03-14T13:09:35Z.

## Fase 0 — Autorização e preparação

Antes de qualquer download:
- obter autorização explícita para baixar os cinco artefatos acima;
- manter a branch de trabalho docs/aud-242-form-descriptor-20261228;
- não escrever em main ou decompiler;
- não disparar workflow nem rerun;
- preparar diretório isolado sem acesso a produção;
- garantir espaço suficiente e registro de auditoria;
- confirmar novamente no GitHub os IDs, nomes, tamanhos, digests e expired=false.

A autorização para download não autoriza abrir Ghidra, ProgramDB, DBHandle ou carregar MSVBVM60.DLL.

## Fase 1 — Download e integridade

Para cada artefato:
1. baixar o ZIP diretamente pelo endpoint oficial de artifact download;
2. registrar URL/ID, data/hora e tamanho recebido;
3. calcular SHA-256 do ZIP completo;
4. comparar exatamente com o digest publicado na AUD-553;
5. se divergir, interromper, preservar o arquivo divergente em quarentena e não extrair;
6. registrar o resultado em manifesto de custódia.

Não confiar apenas no HTTP 200, no nome do arquivo ou no tamanho.

## Fase 2 — Inspeção estrutural dos ZIPs como dados

Somente após digest válido:
- listar entradas do ZIP sem executar arquivos;
- verificar nomes, caminhos, contagens e tamanhos declarados;
- rejeitar path traversal, entradas absolutas, links inesperados, arquivos duplicados ou tamanhos anômalos;
- extrair para diretório temporário isolado apenas os membros necessários;
- registrar hash SHA-256 de cada membro extraído;
- nunca executar scripts, binários, classes Java, macros ou conteúdo dos ZIPs.

## Fase 3 — Conteúdo esperado por artefato

### Projeto
- verificar presença de project.tar.gz, manifest.json, analysis.log, functions.tsv, historical-report.json e arquivos auxiliares documentados;
- comparar SHA-256 de project.tar.gz com 0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab;
- não extrair ou abrir o banco Ghidra além do inventário já autorizado como dados;
- não abrir recovery.gpr, ProgramDB ou DomainFile.

### Shard 12
- verificar manifesto/índice do shard;
- localizar o registro RVA 103c99 com status unavailable;
- confirmar a linha de fluxo 103ca2 → fd06c;
- preservar pseudocode/, functions.tsv, flows.tsv, manifest e logs se presentes;
- não gerar pseudocódigo novo.

### Shard 0
- verificar manifesto/índice do shard;
- localizar o registro RVA fd05d com status unavailable;
- preservar functions.tsv, flows.tsv, pseudocode/, manifest e logs se presentes;
- não gerar pseudocódigo novo.

### Relatórios de controle
- validar o report.json/historical-report.json contra as sínteses AUD-518 e AUD-520;
- manter separados estado do pipeline, status das funções e certificação de equivalência.

## Fase 4 — Comparação com a custódia anterior

- comparar os hashes ZIP com os digests publicados;
- comparar os hashes internos com AUD-516/518/528;
- comparar os registros de função/flow com AUD-519/521;
- qualquer divergência deve ser registrada sem sobrescrever a evidência anterior;
- os novos downloads devem receber novos identificadores de custódia, nunca substituir os artefatos originais.

## Proibições que permanecem

- Não executar Sorteio.exe.
- Não carregar MSVBVM60.DLL, OCX ou ActiveX.
- Não instalar/executar Ghidra.
- Não abrir ProgramDB, DBHandle ou DomainObject.
- Não executar workflow de recovery ou exportação.
- Não modificar Registry.
- Não acessar banco de produção/Neon nem executar SQL/DML.
- Não atualizar VB6, C# ou Python com base em funções ainda unavailable.
- Não inferir body bounds ou semântica COM.

## Critérios de parada

Interromper imediatamente se:
- digest não conferir;
- artifact ID/nome/tamanho mudar;
- artefato estiver expirado ou indisponível;
- ZIP tiver estrutura suspeita;
- extração criar arquivos fora do diretório isolado;
- for necessário executar algum conteúdo para continuar;
- o procedimento exigir abrir Ghidra/ProgramDB/DBHandle;
- surgir necessidade de escrita em branch não autorizada.

## Estado

Plano documental concluído. Nenhum download foi iniciado. Nenhum conteúdo foi aberto. A recuperação continua HOLD até autorização explícita para a Fase 1. Mesmo após download autorizado, as fases de abertura do banco e carregamento da DLL continuarão bloqueadas sem autorização específica separada.

## Próxima etapa — AUD-557

Verificar se a documentação de custódia histórica especifica os membros internos esperados dos artefatos shard 0 e 12 e os hashes dos arquivos internos. Se os hashes internos não estiverem preservados, registrar que a verificação independente dependerá da comparação com manifests/logs do próprio ZIP, sem assumir digest de membro não documentado.
