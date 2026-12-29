# AUD-359 — INVESTIGAÇÃO DIRIGIDA DOS BLOCOS DESCONTÍNUOS DO FRAME 004D0750

Data: 2026-12-29  
Escopo: análise estática do PE original, sem execução do aplicativo.

## Integridade e limites

Foi reutilizado o projeto Ghidra `Sorteio_Frame4D0750_AUD358_R2`, com o PE previamente verificado como idêntico ao blob de `main:Sorteio/Sorteio.exe` (Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`; SHA-256 local `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`). O headless terminou com exit code 0 nas execuções dirigidas.

Não houve execução de `Sorteio.exe`, acesso a banco, SQL/DML, registro/carregamento de OCX/ActiveX, alteração de registry, build, deploy ou modificação de `main`.

## 1. Região 004D17F0–004D19F5

A extração dirigida de bytes (script `Frame4D0750Directed.java`) mostrou bytes x86 com forte aparência de código, embora a listagem inicial do Ghidra os classificasse como `DataDB`/unidades indefinidas. Portanto, a classificação inicial como dados não é evidência de que sejam dados reais.

A decodificação dirigida (script `Frame4D0750DecodeCandidate.java`) confirmou, entre outras, estas instruções:

- `004D17F0`: grava `0x3E` em `[EBP-4]`;
- `004D17FF` e `004D180D`: chamadas indiretas à IAT em `004012B8`;
- `004D181B`: chamada direta a `004D89D0`;
- `004D1845–004D1868`: comparação do valor local `[EBP-0x19C]` com 3, 4 e 5; desvios para `004D1872`, `004D19D6` e `004D19E7`, ou salto para `004D19F6`;
- `004D1872–004D18DC`: criação/atribuição de objetos temporários, inicialização de quatro estruturas com constantes `0x80020004` e `0x0A`;
- `004D18F8`: chamada indireta por slot `+0x1C`, seguida de teste do retorno;
- `004D190A`: ramo de sucesso para `004D192F`; no caminho de falha, chamada ao helper IAT `004010A8` em `004D1921`, seguida de salto para `004D1939`.

A decodificação sequencial foi interrompida no primeiro salto incondicional em `004D192D`. Assim, os blocos seguintes (`004D192F`, `004D1939`, `004D19D6`, `004D19E7`) ainda não foram integralmente decodificados nesta auditoria.

### Interpretação permitida

O trecho é código x86 plausível e contém ramificações internas, chamadas e tratamento de retorno. Porém, não há evidência suficiente para classificá-lo como bloco de exceção, cauda de função, código morto ou função independente. O salto em `004D17EB` vai diretamente a `004D19F6`, contornando o início do trecho; isso não explica por si só como/por que os blocos intermediários seriam alcançados.

Não atribuir nomes semânticos às chamadas indiretas nem às estruturas locais. Em particular, não inferir contratos COM ou significados de slots apenas pelos offsets.

## 2. Referências e entradas

A varredura dirigida inicial do ReferenceManager encontrou referência direta para `004D1A7D` originada em `004D083B` (`JO`). Nenhuma referência direta foi registrada para o início `004D17F0` na base tal como estava antes da decodificação candidata. Isso não exclui referências indiretas, metadados de exceção, entradas por dispatch, nem referências internas ainda não analisadas.

O fluxo interno já decodificado contém desvios para `004D1872`, `004D19D6` e `004D19E7`; esses alvos precisam ser reconciliados com a continuação do grafo de fluxo antes de atribuir uma função ao bloco.

## 3. Epílogo e divergência de endereço

A extração byte-a-byte do intervalo `004D1A68–004D1A83` confirmou:

- `004D1A78`: `MOV ESP,EBP` (bytes `8B E5`);
- `004D1A7A`: `RET 0x04` (bytes `C2 04 00`);
- `004D1A7D`: `CALL DWORD PTR [00401288]`;
- `004D1A83`: `INT3`.

Logo, o epílogo manual correto é `004D1A78–004D1A7C`, não `004D1A77–004D1A7C`. O bloco `004D1A7D–004D1A83` é separado e recebe o desvio condicional de overflow em `004D083B`. A saída original do Ghidra que listava `004D1A67 RET` permanece consistente com um retorno simples de outro caminho de limpeza; não substitui o epílogo `RET 0x04` localizado imediatamente após os bytes em `004D1A78`.

## 4. Próxima sequência necessária

1. Decodificar separadamente `004D192F–004D19D5`, `004D19D6–004D19E6` e `004D19E7–004D19F5`.
2. Recalcular referências após a decodificação e mapear todas as origens dos alvos internos.
3. Investigar o uso de `[EBP-0x19C]`, `[EBP-0x40]`, `[EBP-0x3C]`, `[EBP-0x34]`, `[EBP-0x38]` e dos offsets `+0x1C`, sem lhes atribuir semântica não demonstrada.
4. Comparar o grafo de fluxo resultante com as tabelas/handlers VB6 antes de decidir se o bloco é código da mesma rotina, bloco de erro/exceção ou fragmento independente.

## Resultado

AUD-359 corrige o endereço do epílogo `RET 0x04` e demonstra que `004D17F0–004D19F5` não deve continuar rotulado simplesmente como dados não interpretados. A classificação estrutural permanece **em aberto**. Nenhuma alteração foi feita em `main`.

## 5. Nota de publicação e integridade de branches

Durante a publicação dos scripts, a criação de `Frame4D0750DecodeTail.java` foi inicialmente enviada por engano para `main`. O arquivo foi removido em seguida por um commit corretivo (`3cecf857b7163cde65c24f44a4db1f57159f9dd7`); a leitura da árvore de `main` não mostra esse arquivo e o diff atual `main...main` é vazio. **A árvore foi restaurada quanto a esse arquivo, mas o histórico de `main` recebeu dois commits (adição e remoção)**. Portanto, não afirmar que o histórico de `main` permaneceu intocado.

O compare atual entre `main` e `docs/aud-242-form-descriptor-20261228` retorna `diverged`, branch de auditoria 192 commits à frente e 2 atrás. Nenhum merge, reset, force-push ou promoção foi realizado. A divergência foi preservada deliberadamente para não reescrever o histórico remoto sem autorização.
