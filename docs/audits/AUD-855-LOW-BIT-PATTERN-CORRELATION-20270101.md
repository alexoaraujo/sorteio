# AUD-855 — Correlação global de padrões de bit baixo

## Objetivo
Verificar se o padrão observado em `cmdImprimir_Click` — extração do bit baixo com `AND reg, 1`, seguida da limpeza com `AND reg, 0xFFFFFFFE` — aparece em outros trechos do executável e se há chamadas próximas.

## Método
O scanner percorre a desmontagem linear da seção PE `.text`. Registra pares em que:
1. uma instrução `AND reg, 1` captura o bit baixo;
2. até oito instruções depois, uma instrução `AND` limpa o mesmo bit no mesmo registrador;
3. registra chamadas `CALL` até oito instruções depois da normalização.

O padrão de referência de `cmdImprimir_Click` é `004DA98E` / `004DA994`, com chamada conhecida em `004DA9A3`.

## Interpretação
A auditoria produz inventário comparativo, não atribui semântica ao bit. Coincidência sintática, mesmo registrador e proximidade de uma chamada não demonstram que o argumento normalizado seja consumido pela chamada, nem que os casos compartilhem protocolo de ownership ou significado.

## Limitações
- A desmontagem linear de `.text` pode interpretar dados embutidos ou bytes inalcançáveis como instruções.
- A correlação é heurística; não substitui análise de fluxo de dados/controle.
- Codificações alternativas e outras formas de máscara podem não ser detectadas.
- A identidade COM, o membro, a assinatura, a ABI e o significado do bit permanecem não resolvidos.

## Artefato
`AUD-855-LOW-BIT-PATTERN-CORRELATION.json`


## Resultado observado na execução CI #264
A varredura processou 284.596 instruções da seção `.text` e encontrou **zero** pares que satisfaçam a heurística estrita de captura e normalização no mesmo registrador, dentro da janela configurada. Portanto, o teste de integração que exigia ao menos um candidato era incorreto: um inventário negativo é um resultado válido e não deve ser convertido artificialmente em falha.

O procedimento de referência usa transformação entre registradores (o bit é capturado em um registrador e o argumento é normalizado em outro), logo não corresponde à heurística estrita atual. O zero encontrado não contradiz a AUD-854; apenas mostra que AUD-855, nesta versão, não generaliza esse padrão entre registradores. A próxima revisão deve modelar cópias/transferências de registradores com análise de fluxo de dados antes de tirar conclusões globais.

