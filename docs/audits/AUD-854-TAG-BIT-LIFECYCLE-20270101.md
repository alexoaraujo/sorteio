# AUD-854 — Ciclo de vida da flag de bit e convergência do fluxo

## Objetivo
Investigar o ciclo local do bit extraído do argumento de `cmdImprimir_Click` e o fluxo de controle posterior à chamada indireta em `004DA9A3`.

## Evidência confirmada
O script valida onze instruções, incluindo:
- captura do bit: `EAX = ESI & 1`, em `004DA98E`;
- armazenamento em `[EBP-0x4]`, em `004DA991`;
- normalização de `ESI` com `AND 0xFFFFFFFE`, em `004DA994`;
- atualização do argumento em `[EBP+8]`, em `004DA998`;
- teste de EAX e salto condicional para `004DA9C1`;
- sequência de pushes e chamada auxiliar no caminho de queda;
- limpeza explícita de `[EBP-0x4]` em `004DA9C1`;
- recarga do argumento normalizado e chamada indireta seguinte.

## Resultado interpretativo
No trecho observado, o caminho do salto condicional e o caminho de queda (que contém a sequência de reporte de erro) convergem em `004DA9C1`. Nesse ponto, a variável local que recebeu o bit extraído é zerada antes da continuação.

Isso documenta o ciclo de armazenamento e limpeza da flag. **Não identifica o significado do bit**, não prova um protocolo de ownership/referência e não atribui semântica à chamada auxiliar.

## Limitações
É uma reconstrução de janela local de instruções, não uma prova de fluxo de dados de todo o programa. Identidade COM, nome de membro, assinatura e ABI permanecem não resolvidos.

## Artefato
`AUD-854-TAG-BIT-LIFECYCLE-CONTROL-FLOW.json`
