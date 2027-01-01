# AUD-865 — Inventário de branches e saídas em torno da restauração de FS:0

## Objetivo
Complementar AUD-864 com um inventário linear dos branches diretos e instruções RET no intervalo nativo `0x4DA960–0x4DA9F0`, relacionando seus endereços com a restauração observada em `0x004DA9D9`.

## Escopo e método
O scanner identifica instruções de salto direto (condicionais e JMP), tenta extrair o destino codificado no operando e inventaria instruções RET e seus bytes imediatos de limpeza. Cada salto é classificado apenas conforme esteja antes ou depois do endereço de restauração de FS:0.

## Limitações
Este inventário não constrói CFG, não demonstra alcançabilidade, não resolve saltos indiretos e não prova que todos os caminhos de saída executam a restauração. Um salto que cruza o limite do endereço de restauração é apenas candidato a revisão. O valor imediato de RET não identifica parâmetros ou convenção de chamada de alto nível.

## Evidência nativa
A execução integrada irá gerar `AUD-865-FS-RESTORE-BRANCH-EXIT-INVENTORY.json` a partir do disassembly de `Sorteio.exe`. As contagens e destinos serão registrados após inspeção do artefato real.

## Testes
Seis testes sintéticos cobrem branches, relação com o endereço de restauração, detecção automática, override explícito, ausência de restauração e limites de faixa.
