# AUD-438 — Reconciliação da dependência ado_contracts entre main e branch de auditoria

Data: 2026-12-30  
Repositório: `alexoaraujo/sorteio`  
Referências comparadas: `main` e `docs/aud-242-form-descriptor-20261228`  
Método: GitHub somente leitura; fetch de arquivos e comparação de commits.

## Resultado principal

O achado AUD-437 estava corretamente delimitado ao snapshot de `main`, mas a continuidade da investigação localizou o módulo ausente na branch de auditoria:

- `python_qt/ado_contracts.py` existe na branch de auditoria, blob `60457d9901dc140f6a6260aaf93d3741fee6741b`.
- O mesmo caminho retorna 404 em `main`.
- O módulo declara `Direction`, `ParameterSpec` e `SP_SORTEIO_PARAMETERS`, exatamente os símbolos importados por `ado_inventory.py` e pelo teste.
- `ado_inventory.py` e `test_ado_inventory.py` têm versões diferentes nas duas referências; as versões da branch contêm atualizações adicionais e referências às auditorias recentes.

## Estado reconciliado

| Verificação | main | Branch de auditoria |
|---|---|---|
| `ado_contracts.py` | Ausente | Presente |
| Import de `ado_contracts` pelo inventário | Não resolvível na árvore | Dependência disponível |
| Import pelo teste | Não resolvível na árvore | Dependência disponível |
| Inventário e teste | Versões anteriores | Versões atualizadas |

A comparação de commits retornou `diverged`, `ahead_by=454`, `behind_by=2`. Isso reforça que a branch não deve ser tratada como espelho sincronizado de `main`, nem promovida implicitamente.

## Inspeção adicional dos adapters Python

Foram lidos estaticamente:

- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py`

Observações:
1. O adapter de sorteio mantém o corpo de negócio em `dbo.sp_SORTEIO` e usa parâmetros posicionais para os três inputs; declara outputs e converte resultados conforme helpers de compatibilidade VB6.
2. O adapter de ciclo de vida usa uma allowlist fechada de três nomes de procedures antes de interpolar o identificador SQL; o identificador da rodada é parametrizado.
3. Ambos importam `pyodbc` dentro do método, recebem connection string no construtor e usam `autocommit=True`. Isso não comprova configuração segura em produção; exige política externa de segredo, TLS, permissões mínimas e isolamento de ambiente.
4. Não foi observada montagem de SQL com valores de entrada concatenados nesses dois arquivos.
5. A leitura estática não prova comportamento do driver, retorno de rowcount, semântica de transação do servidor ou segurança da configuração real.

## Próximas verificações

- Inspecionar os testes de contrato dos adapters para confirmar que mockam o driver e não abrem conexão real.
- Verificar se connection strings e credenciais são obtidas de configuração segura, sem valores em código ou logs.
- Confirmar o tratamento de exceções e a política de timeout/retry sem inventar semântica transacional.
- Manter qualquer validação de integração em staging isolado e sem SQL real até autorização específica.

## Integridade

Nenhum arquivo foi alterado em `main`; nenhuma promoção, merge ou cherry-pick foi realizado. Não foram executados testes, chamadas SQL, conexões de banco, binários ou DLLs. Esta revisão é somente leitura.
