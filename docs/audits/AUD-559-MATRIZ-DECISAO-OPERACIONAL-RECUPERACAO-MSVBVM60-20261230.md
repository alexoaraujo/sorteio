# AUD-559 — Matriz de decisão operacional para continuidade da recuperação MSVBVM60

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: aa9098aa39792027ee99c77ff1cea13a967fcf7f

## Objetivo

Separar ações permitidas com a evidência já preservada, ações que dependem de autorização específica para download e ações que continuam proibidas mesmo após eventual download. Evitar interpretar "continue sem interrupções" como autorização implícita para operações anteriormente bloqueadas.

## A. Ações permitidas sem nova autorização

| Ação | Estado |
|---|---|
| Ler relatórios AUD já publicados na branch autorizada | Permitido |
| Consultar metadados de commits, branches, jobs e artefatos | Permitido |
| Ler código-fonte público Ghidra 12.2 de forma estática | Permitido |
| Consultar inventário Git de arquivos e diretórios da branch autorizada | Permitido |
| Atualizar documentação AUD na branch autorizada, após verificar HEAD | Permitido |
| Manter projetos VB6/C#/Python inalterados quando não há evidência nova | Obrigatório |
| Registrar hashes e IDs já publicados pelo GitHub Actions | Permitido |

## B. Ações que dependem de autorização explícita separada

| Ação | Escopo mínimo proposto | Pré-condições |
|---|---|---|
| Baixar ZIPs do GitHub Actions | project, shard 12, shard 0, final-report e historical, IDs registrados em AUD-553 | Digest validado; custódia isolada; autorização explícita |
| Extrair membros dos ZIPs | Somente membros permitidos na AUD-558 | SHA-256 do ZIP confirmado; validação anti-path-traversal; diretório isolado |
| Inspecionar conteúdo interno de manifests/TSV/logs | Leitura como dados, sem executar conteúdo | Download e extração autorizados; hashes dos membros registrados |

A autorização para download/extrair como dados não autoriza abrir o projeto Ghidra ou executar conteúdo.

## C. Ações que permanecem bloqueadas mesmo após download

| Ação | Motivo |
|---|---|
| Instalar/executar Ghidra | Não autorizado no escopo atual |
| Abrir recovery.gpr ou DomainObject | Transição para abertura do projeto/objeto |
| Instanciar ProgramDB, inclusive IMMUTABLE | Abre o modelo Program e managers |
| Instanciar DBHandle/Database | Abertura do subsistema DB ainda não aprovada |
| Executar parser próprio sobre GBF | Formato físico e compatibilidade não demonstrados |
| Executar scripts .py/.sh/.java/.class/.jar | Execução de conteúdo recuperado proibida |
| Carregar MSVBVM60.DLL, OCX ou ActiveX | Proibição explícita de carregamento |
| Executar Sorteio.exe | Proibição explícita |
| Disparar/reexecutar workflow histórico | Pode instalar Ghidra e carregar/processar DLL |
| Acessar banco de produção/Neon ou executar SQL/DML | Proibição explícita |
| Modificar Registry | Proibição explícita |

## D. Critérios para futura conclusão sobre body ownership

Uma conclusão só será aceita depois de:
1. confirmar os metadados Program: Language ID, Language Version, Compiler Spec ID e Image Offset;
2. confirmar schemas reais e versões das tabelas;
3. identificar Symbol Key, tipo FUNCTION, endereço e namespace;
4. decodificar todos os intervalos SCOPE ADDRESSES do símbolo;
5. decodificar os extremos via AddressMap/AddressFactory corretos;
6. verificar espaços, overlays, imagem-base e fragmentações;
7. comparar 0xFD06C com o conjunto completo de intervalos de ProcCallEngine;
8. preservar os registros brutos e a conversão para revisão independente.

A simples leitura de flows.tsv, ordenação de entradas ou proximidade numérica não satisfaz esses critérios.

## Estado operacional atual

- Artefatos históricos: 19 disponíveis e não expirados conforme metadados consultados; expiração indicada em 2027-03-14.
- Workflow histórico: 18 jobs success, consolidate failure; run global failure.
- Funções unavailable: MethCallEngine 0x103C99 no shard 12; ProcCallEngine 0xFD05D no shard 0.
- Flow relevante: 0x103CA2 → 0xFD06C.
- Body ownership de 0xFD06C: desconhecido.
- Recuperação/equivalência: HOLD / não certificada.
- Projetos VB6/C#/Python: sem alterações nesta série.

## Decisão

Continuar com análise documental e metadados não mutadores. Não iniciar download ou extração dos ZIPs sem autorização explícita. Não abrir o banco nem carregar DLL em qualquer hipótese sem uma autorização separada e uma revisão de segurança específica.

## Próxima etapa

A etapa seguinte que exige ação material é a recuperação autorizada dos cinco artefatos prioritários. Até essa autorização, não há uma operação técnica segura adicional que revele novos registros internos; novas auditorias devem limitar-se a documentação ou encerrar esta linha como HOLD. A sequência de auditoria pode continuar em outras frentes independentes, desde que haja evidência própria e não haja acesso a produção.
