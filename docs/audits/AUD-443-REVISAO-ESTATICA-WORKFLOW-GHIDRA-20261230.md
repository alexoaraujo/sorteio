# AUD-443 — Revisão estática do workflow de recuperação Ghidra

Data: 2026-12-30  
Branch auditada: docs/aud-242-form-descriptor-20261228  
Referência auxiliar somente leitura: branch decompiler para scripts chamados pelo workflow.  
Método: leitura estática de YAML e scripts; workflow não foi disparado.

## Escopo

- .github/workflows/REA-MSVBVM60-REV32-BH.yml na branch de auditoria.
- decompiler/33_ALTERACONFIG/restore_msvbvm60_project.py na branch decompiler.
- decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh na branch decompiler.
- pyproject.toml e Sorteio.Frame4D0750.csproj como contexto de dependências.

## Achados

### 1. Workflow não é CI dos adapters

O workflow dispara manualmente ou por push na branch decompiler com caminhos específicos de recuperação Ghidra. Faz checkout explícito de decompiler, instala Python/JDK, restaura projeto Ghidra histórico e executa leitura limitada de MSVBVM60.DLL como alvo de análise Ghidra.

Não há etapa que compile/teste o projeto C#, instale/teste o pacote Python ou valide adapters/contratos SQL. Portanto, não supre a lacuna de testes C# independente registrada em AUD-441.

### 2. Permissões e checkout

O workflow declara contents: read e actions: read; checkout usa persist-credentials: false. O token é disponibilizado apenas ao passo de restauração para baixar artifact de Actions via GitHub CLI. Não há permissão declarada de escrita de conteúdo, deployment ou packages.

Avaliação: princípio de menor privilégio razoavelmente aplicado no YAML consultado. Não foi lido valor de token nem segredo.

### 3. Integridade do artifact e extração

O script de restauração verifica SHA-256 dos dois exemplares versionados da DLL, tamanho e SHA-256 do artifact, CRC do ZIP, duplicidade de membros, conjunto de arquivos, hashes/tamanhos internos, commit/hash de origem, hash do tar interno, tipos de membros e caminhos absolutos/.. antes da extração. A extração usa filtro data.

Avaliação: há controles explícitos de integridade e contenção contra traversal no artefato restaurado. O script usa GITHUB_REPOSITORY e token efêmero do workflow para obter artifact, sem imprimir token.

### 4. Download do Ghidra

O script baixa release Ghidra 12.2 por URL HTTPS e verifica SHA-256 antes de descompactar. Isso protege contra conteúdo diferente do hash esperado, embora a URL/tag e a cadeia de distribuição ainda sejam dependências externas.

### 5. Actions referenciadas por tags mutáveis

O YAML referencia actions/checkout@v4, actions/setup-python@v5, actions/setup-java@v5 e actions/upload-artifact@v4, não SHAs completos de commit.

Risco: tags de major podem apontar para revisões futuras; a revisão do workflow pode mudar sem alteração do YAML do repositório.

Recomendação: para hardening de supply chain, fixar cada action em SHA completo e manter comentário com versão legível; atualizar por processo revisado.

### 6. Relação com a restrição de não carregar MSVBVM60.DLL

O workflow passa MSVBVM60.DLL como arquivo-alvo a uma ferramenta de análise estática headless do Ghidra; o script de restauração verifica bytes/hash e restaura projeto, sem invocar o runtime VB6. Apesar disso, esta auditoria não executou o workflow, Ghidra ou qualquer comando que processe a DLL. A restrição operacional permanece respeitada nesta execução.

### 7. Branches e alcance

O workflow é orientado à branch decompiler, não à branch docs/aud-242-form-descriptor-20261228; o passo checkout usa ref: decompiler. Os scripts auxiliares referenciados foram lidos nessa branch somente para entender o workflow e não foram alterados.

## Recomendações

1. Criar CI independente e sem acesso a SQL para testes unitários Python e C#.
2. Fixar actions GitHub em SHAs completos.
3. Preservar permissões read-only e persist-credentials: false; evitar ampliar token.
4. Manter hashes verificados e validação de arquivos do artifact.
5. Não disparar este workflow durante auditoria estática quando a restrição exigir não processar a DLL.

## Integridade

- Workflow e scripts foram apenas lidos.
- Workflow, Ghidra, executáveis VB6 e DLLs não foram executados/carregados nesta etapa.
- Nenhum token ou segredo foi lido.
- Nenhum banco/Neon foi acessado; nenhum SQL/DML foi executado.
- Nenhum arquivo de código ou workflow foi alterado.
- main e decompiler não foram modificadas; sem merge, promoção, reset ou force-push.
