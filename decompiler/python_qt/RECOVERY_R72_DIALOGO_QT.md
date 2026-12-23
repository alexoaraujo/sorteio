# R72 — diálogo PySide6 para frmSenhaMes

Data: 2026-12-22  
Base: `05b1b7cf463e3efb7fff270712ff8e611a1ee630`

## Alteração

Criado `decompiler/python_qt/senha_mes_dialog.py`, adaptador visual opcional PySide6:
- diálogo modal com título derivado do número de tentativa;
- campo de entrada com eco mascarado;
- botões OK/Cancel;
- sinal `submission_ready(str)` para entregar a entrada ao chamador;
- limpeza do campo e encerramento após submissão ou cancelamento.

## Limites

O diálogo não calcula, deriva, valida ou armazena credenciais. Não substitui o provedor legítimo da porta `AuthorizationPort`. PySide6 não foi executado nesta etapa; a validação é estática até existir ambiente com a dependência e display de teste.

## Critério de aceite pendente

- instalar PySide6 no runner gráfico/headless apropriado;
- testar sinal, cancelamento, mascaramento, foco e fechamento;
- testar integração com provedor de autorização autorizado;
- não registrar o valor submetido em logs ou telemetria.

## Resultado

Adaptador de interface criado; equivalência visual e runtime ainda não homologadas.
