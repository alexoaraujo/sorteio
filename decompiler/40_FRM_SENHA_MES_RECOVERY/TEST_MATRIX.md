# Matriz de testes sintéticos — scaffold frmSenhaMes

Nenhum caso usa senha real, banco real, conexão ADO, credencial ou executável original.

| ID | Cenário | Ação | Resultado esperado | Estado |
|---|---|---|---|---|
| UI-01 | Abrir formulário | Iniciar o projeto VB6 | Diálogo centralizado, título Senha do Mês | A executar em VB6 |
| UI-02 | Navegação | TAB a partir do campo | Foco passa para cmdOK | A executar em VB6 |
| UI-03 | Enter | Pressionar Enter | cmdOK é acionado como botão Default | A executar em VB6 |
| MOCK-01 | Adaptador desconectado | Confirmar qualquer texto sintético | smNotConfigured; aviso informativo | Declarado no scaffold |
| MOCK-02 | Limpeza da entrada | Confirmar texto sintético | campo e variável local limpos após chamada | Declarado no scaffold |
| DB-01 | Sem conexão | Abrir/confirmar | nenhuma conexão SQL/ADO é iniciada | Revisão estática |
| SEC-01 | Sem logging | Confirmar texto sintético | nenhum texto é gravado em arquivo/log | Revisão estática |
| SEC-02 | Sem autenticação | Qualquer entrada | nenhuma entrada é aceita como credencial | Declarado no adaptador |
| REG-01 | Preservação | Comparar hashes das fontes originais | nenhum arquivo original alterado | Pré-condição |

## Critérios de aceite
- O projeto VB6 compila em bancada licenciada.
- O formulário abre e respeita a ordem de tabulação.
- O mock sempre retorna `smNotConfigured`.
- Nenhuma referência ADO/SQL ou conexão de rede está presente no scaffold.
- Não existe caminho de aceitação de senha.
- Relatório de teste registra versão do VB6, sistema, hash do pacote e resultado; não inclui dados digitados.

## Não coberto
- Equivalência funcional com o binário original.
- Comportamento de `PedeSenha`, `GeraSenhaMetaNEW`, `CRIPTO`, `Modulo11` ou `GetIdentKey`.
- Semântica integral dos sete procedimentos `Proc_8_*`.
- Persistência de `_TabCod` e tipo do campo `ULTIMO`.
