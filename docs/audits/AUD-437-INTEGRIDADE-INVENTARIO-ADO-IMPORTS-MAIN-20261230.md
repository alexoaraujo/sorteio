# AUD-437 — Auditoria estática do inventário ADO publicado e integridade de imports

Data: 2026-12-30  
Repositório: `alexoaraujo/sorteio`  
Referência examinada: `main` (somente leitura)  
Escopo: verificar se os arquivos publicados de inventário ADO e testes possuem dependências locais presentes na árvore versionada.

## Evidências

1. A árvore Git recursiva de `main` contém `python_qt/ado_inventory.py` e `python_qt/tests/test_ado_inventory.py`.
2. `ado_inventory.py` importa `Direction`, `ParameterSpec` e `SP_SORTEIO_PARAMETERS` de `python_qt.ado_contracts`.
3. `test_ado_inventory.py` também importa `Direction` de `python_qt.ado_contracts`.
4. A árvore recursiva examinada não contém `python_qt/ado_contracts.py`; a leitura direta desse caminho retorna HTTP 404.
5. A árvore examinada contém somente o inventário e um teste sob `python_qt`; não contém adapters de persistência, cliente de banco ou camada de serviço Python.

## Resultado

- **Defeito de integridade do snapshot main:** o módulo publicado `python_qt.ado_inventory` referencia `python_qt.ado_contracts`, ausente da árvore examinada. Consequentemente, o import do inventário/teste não pode ser considerado resolvível nesse snapshot.
- **Limite do achado:** isso não prova que o arquivo esteja ausente na branch de auditoria, em commits não examinados, em ambiente local ou em artefatos de staging. O achado se restringe à árvore `main` consultada.
- **Cobertura de persistência:** não há base suficiente nessa árvore para auditar adapters operacionais ou afirmar que estejam completos/seguros. O inventário declara expressamente que não executa SQL e não cria adaptadores de persistência.

## Ação recomendada

Antes de qualquer teste, identificar a origem/commit do arquivo `ado_contracts.py` e confirmar que ele está versionado na mesma referência do inventário. Se a ausência for intencional, remover ou corrigir os imports e ajustar os testes de contrato. Não copiar uma versão de outra branch sem comparar o histórico e confirmar a procedência.

## Segurança e integridade

A inspeção foi somente leitura. Nenhum teste foi executado, nenhum SQL foi enviado, nenhum banco foi conectado, nenhum binário foi executado e nenhum arquivo foi alterado em `main`. Não foi feito merge, cherry-pick ou promoção de branch.
