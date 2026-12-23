# Sorteio — Codex Cloud + AWS

Ambiente privado Sorteio-Decompiler-AWS publicado em 15/12/2026 (Only me). Base testada d251a5adc5130589291928474721d51682c3f842, Python 3.12.14, PASS_CODEX_CLOUD_STATIC. Console AWS indisponível pelo Work (HTTP 403). Autenticação e franquias pendentes.

## Configuração do ambiente

Para reproduzir no Codex web: Work in > Cloud > Create environment, selecionar o repositório e nomear o ambiente. Privacidade Only me; Python 3.12; acesso de rede limitado aos gerenciadores de pacotes; sem credenciais AWS, VPN, identidade de saída ou segredo. No Install script, usar:

```bash
set -eu
cd /workspace/sorteio
git status --short
test -z "$(git status --porcelain)"
git fetch origin refs/heads/decompiler
git switch --detach FETCH_HEAD
git rev-parse HEAD
bash decompiler/CODEX_CLOUD/setup.sh
bash decompiler/CODEX_CLOUD/check.sh
```

Escolher branch decompiler na tarefa. Se o checkout inicial estiver em outra branch, selecionar o commit/branch apropriado antes de executar os scripts; não alterar a branch padrão do repositório. Revisar o relatório e publicar somente se os testes passarem. Scripts usam o HOME do ambiente temporário; não instalar no computador do usuário. Fixação das quatro dependências diretas usa versões observadas no run Windows 49552858600; dependências transitivas ainda não estão lockadas. O teste Linux no Actions não prova que o ambiente Codex foi publicado.

## Divisão de trabalho

Codex Linux: Python, Capstone, angr, Unicorn, PEfile, grafo COM, evidências, automação e reconstrução. Não é Windows Server nem executa os originais. Actions Windows 2022: bancada nativa [41](../../.github/workflows/41-sorteio-windows-analysis-lab.yml), run_original=false; [run aprovado](https://github.com/alexoaraujo/sorteio/actions/runs/49552858600). A opção histórica de execução original não é autorizada por esta configuração. Não disparar com true. AWS: futura VM persistente com bastion, bloqueada; [PR PEOS #47](https://github.com/alexoaraujo/peos-knowledge-hub/pull/47), [preflight Toolkit](https://github.com/alexoaraujo/peos-knowledge-hub/actions/runs/49552693689). Sem compartilhamento de credenciais com a bancada.

## AWS Agent Toolkit

Região do projeto us-east-2, nova experiência, perfil peos-winre; região do Toolkit us-east-1. Guia oficial fixado em https://raw.githubusercontent.com/aws/agent-toolkit-for-aws/417c8c2819a906255211f65317a225418c7c700f/setup-instructions/setup.md. Preflight PEOS verificou CLI, schema do comando, proxy --help, hashes de fontes, sem login. Não instalar MCP ativo nem transferir sessões nesta fase. Para autenticação futura, verificar suporte do projeto AWS a OIDC e do ambiente Codex a AWS CLI/boto3 em Advanced > OIDC; configurar somente após aprovação de trust e escopos efetivamente de leitura. Não presumir compatibilidade da identidade OIDC com o proxy Toolkit; testar separadamente. Alternativa: conexão remota OAuth suportada, com autorização do titular e escopos de consulta. O fluxo aws login exige navegador e credenciais temporárias de 12 horas renováveis até 90 dias conforme guia. Não copiar tokens para repositório ou CI. Verificar FREE/ACTIVE, expiração e franquias antes de qualquer implantação. Nenhuma autorização financeira.

## Retomada

Manter estados semânticos: Marco 05 parcial, 23/34 DSX pendentes; identificar receptor efetivo e MethodLinks +6F8/+6FC, produtor IStream. Consultar evidências mais recentes e os marcadores históricos; não inventar confirmações. Marco 06 e 10 dependem de VB6 licenciado e equivalência executada. A bancada estática não é certificação. dbBingo deve ser recuperado de cópia autorizada privada; não publicar MDF/LDF/BAK.

Referência Codex: https://learn.chatgpt.com/docs/environments/cloud-environments
