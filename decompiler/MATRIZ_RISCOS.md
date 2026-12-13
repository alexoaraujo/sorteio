# Matriz de riscos — análise estática inicial

| Risco | Evidência | Impacto potencial | Estado |
|---|---|---|---|
| Exposição de conexão | Strings de conexão e chaves de configuração embutidas | Exposição de parâmetros de acesso | Valores redigidos; não avaliar credenciais ativas |
| Regras financeiras não recuperadas | Campos de premiação e atualização de `Jogador.Premios` | Erros de cálculo ou reconciliação | Pendente |
| Concorrência na persistência | Consultas e procedures associadas a rodada/bola | Duplicidade ou estado inconsistente | Não testado |
| Falha de transação | Corpo de procedures não fornecido | Persistência parcial | Pendente |
| Integridade de sorteio | Consulta em `BolasRodada` e rotina nomeada | Repetição ou inconsistência de sequência | Algoritmo não recuperado |
| Dependências legadas | VB6, OCX, DLLs PE32 | Risco de manutenção e compatibilidade | Inventariadas |
| Autorização e autenticação | Nomes de usuário, senha e direitos no binário | Controle de acesso inadequado | Não auditado dinamicamente |
| Redistribuição de componentes | Bibliotecas e controles de terceiros no pacote | Risco de licença | Binários não publicados |

## Limites

Esta matriz não é um relatório de vulnerabilidade confirmado. Nenhum teste dinâmico, exploração, acesso ao banco ou avaliação de credenciais foi realizado. Os riscos representam áreas que exigem investigação autorizada.
