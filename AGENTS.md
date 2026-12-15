# Sorteio no Codex

Trabalhe a partir de decompiler em uma branch separada. Preserve os originais, inclusive binários, MDF e LDF. Não execute o legado nem restaure bancos durante a configuração. Não publique dados de jogadores, logs de login ou credenciais.

## Validação sem acesso à AWS

Na raiz, execute `python3 -I tools/sorteio/check.py` com Python 3.10 ou superior. Não há pacotes externos. O workflow sorteio-codex-aws também analisa os scripts PowerShell do laboratório sem carregá-los. Confira o SHA e o resultado no resumo do job. Não acione o laboratório dinâmico como teste de configuração.

## AWS

Manter FREE_ONLY e PLAN_ONLY. Não configurar segredos, OIDC, IAM, provisionamento ou builds de imagens. O perfil peos-winre existe somente no Windows depois do login. Projeto em us-east-2 e catálogo do Toolkit em us-east-1. O [procedimento PEOS](https://github.com/alexoaraujo/peos-knowledge-hub/blob/f25a4cf25a1e664bcc328aae64cd45ef59a66e05/infrastructure/windows-re-lab-aws/docs/AGENT_TOOLKIT.md) descreve a verificação local. Manter checkpoints pessoais fora deste repositório público. A validação da CI não comprova identidade, plano, franquias, Skills ou conexão MCP.
