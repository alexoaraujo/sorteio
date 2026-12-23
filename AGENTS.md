# Sorteio Decompiler — instruções do agente

Escopo: repositório Sorteio, branch de trabalho baseada em decompiler. Política vigente AWS_ONLY / CLOUD_ONLY / FREE_ONLY / PLAN_ONLY. Não depender do computador do titular.

- Começar por decompiler/15_SORTEIO_EXE/ULTIMO_PONTO.md, decompiler/21_RECOVERY_CONTROL/roadmap.json e decompiler/CODEX_CLOUD/README.md. Priorizar evidência recente validada; não confundir marcador histórico com último commit.
- Codex Cloud: análise estática Linux, automação, documentação e testes sintéticos. GitHub Actions Windows: ferramentas e testes nativos revisados. Não executar PE original, scripts de amostra ou COM não confiável no ambiente Codex; nunca colocar credenciais AWS em runner de análise.
- Preservar binários originais, hashes e histórico. Distinguir hipótese, evidência estática, observação dinâmica e equivalência. Não promover 23 comandos DSX, MethodLinks, IStream, receptor COM ou VB6 sem prova correspondente.
- Não modificar autorização/licenciamento do programa, fabricar credenciais, contornar gates ou executar procedures de negócio. Não publicar banco privado, dados pessoais, chaves, tokens, logs brutos ou binários adicionais.
- AWS us-east-2; Toolkit us-east-1; perfil peos-winre. Acesso AWS somente consulta quando autenticação e permissão efetiva forem comprovadas. Não criar IAM, recursos, conta paga, executar apply ou build Packer. Não introduzir outros provedores.
- Antes de alterações, verificar git status; preservar trabalho existente. Usar commits focados, testes reais e evidências reprodutíveis. Atualizar marcadores somente com resultados observados. Usar PR para trabalho Codex, sem force push ou merge automático.

Preflight Linux: bash decompiler/CODEX_CLOUD/setup.sh e bash decompiler/CODEX_CLOUD/check.sh. Nenhuma autenticação é necessária.

## Validação isolada do laboratório Sorteio

- O workflow `.github/workflows/sorteio-codex-aws.yml` e `tools/sorteio/check.py` fazem somente validação estática/offline; não autenticam na AWS nem executam o laboratório.
- Manter `FREE_ONLY` e `PLAN_ONLY`, com `deploy=false`, `aws_login_ci=false` e `execute_original=false`. Não adicionar secrets, OIDC, IAM, provisionamento, builds de imagem ou custos.
- O perfil `peos-winre` só pode ser verificado localmente depois de login explícito no Windows; a CI não comprova identidade, plano, franquias, Skills ou conexão MCP.
- Preservar os scripts, binários, MDF/LDF e bancos originais. Não executar PE legado nem restaurar bancos como parte do preflight.
- O checker valida a política, casos negativos, AST Python e presença dos scripts. A CI analisa PowerShell sem executar os scripts. Registrar resultados apenas como validação estática; não inferir acesso AWS ou prontidão operacional.

