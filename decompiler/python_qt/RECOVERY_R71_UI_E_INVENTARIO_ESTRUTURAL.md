# R71 — inventário executável e fronteira segura da interface SenhaMes

Data: 2026-12-22  
Base: `62990de15900dd47728a90517df8c1d951d4d5f6`

## Objetivo

Avançar a migração não sensível de `frmSenhaMes` e converter o inventário PE do módulo em metadados verificáveis por teste. Esta etapa não implementa o cálculo nem a validação de autorização mensal.

## Alterações

- `senha_mes_structure.py`: registra os sete procedimentos de `basSenhaMes.bas`, seus endereços de entrada/retorno e métricas do inventário estrutural.
- `tests/test_senha_mes_structure.py`: verifica unicidade, limites básicos e os endereços dos eventos do formulário.
- `senha_mes_ui.py`: modelo de apresentação independente de Qt com título condicionado à tentativa, entrada de texto, submissão ao chamador e cancelamento.
- O modelo apaga a cópia local do texto e fecha após submissão/cancelamento. Não registra, persiste, compara ou deriva credenciais.

## Evidência e correspondência com VB6

| Evidência VB6 | Implementação de migração |
|---|---|
| `Form_Load` atualiza o título quando Tentativa > 1 | propriedade `caption` |
| `cmdOK_Click` lê `txtSenha.Text`, transfere ao global e descarrega o form | `set_text` + `submit` |
| O botão não contém a decisão final de autorização | `submit` apenas retorna `SenhaMesSubmission` |
| Fechamento/cancelamento da janela | `cancel` descarta o texto e fecha |

O modelo não depende de PySide6 e pode ser ligado a um widget Qt por um adaptador de apresentação. A decisão de autorização permanece atrás de `AuthorizationPort`, implementada somente por serviço legítimo.

## Verificações adicionadas

Os testes cobrem:
1. catálogo de sete procedimentos e endereços;
2. endereços dos eventos do formulário;
3. título da primeira e das tentativas subsequentes;
4. transferência do texto sem validação;
5. cancelamento e descarte;
6. rejeição de número de tentativa inválido.

## Limites

- Os campos do inventário são observações estáticas; não representam tipos completos dos argumentos.
- O modelo de apresentação não é ainda uma janela PySide6 e não prova equivalência visual.
- Não há teste diferencial contra o VB6.
- Nenhuma senha, algoritmo de geração, comparação ou bypass de autorização foi implementado.
- Nenhum SQL Server, COM, OCX ou executável foi iniciado.

## Resultado

**R71 concluída como migração de interface não operacional e inventário estrutural testável.** Execução de testes e CI ainda precisam ser confirmadas no commit publicado. A recuperação funcional da rotina de autorização permanece separada e não será transformada em gerador de credenciais.
