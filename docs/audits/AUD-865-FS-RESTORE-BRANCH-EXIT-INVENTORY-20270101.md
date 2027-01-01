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

## Resultado nativo — execução integrada

- Workflow run: 53096255811 — `completed/success`, 100/100 etapas.
- Commit validado pelo run: `1ff5d56e870f9a5cd656c1545bf297718b2562b7`.
- Artefato: `18384112283`.
- Intervalo: `0x4DA960–0x4DA9F0`, 56 instruções.
- Escritas de `FS:0`: 2 no total (instalação e restauração).
- Restauração explicitamente selecionada: `0x004DA9D9`, encontrada exatamente uma vez.
- Eventos: 2.
  - `004DA9AD: jge 0x004DA9C1` — origem e destino estão ambos antes da restauração, portanto o salto não cruza o limite do endereço de restauração.
  - `004DA9E4: ret 0x4` — retorno codifica quatro bytes de limpeza.
- O relatório JSON confirmou `restore_instruction_found=true`, `restore_instruction_count=1` e `fs_zero_write_count=2`.

A inspeção do artefato confirma apenas o inventário linear. O fato de o único branch direto observado permanecer antes do endereço de restauração não prova que todos os caminhos executem a restauração: não foram resolvidos fluxo de controle completo, saltos indiretos ou alcançabilidade.

## Validação local cruzada

No computador remoto `DESKTOP-C84FVAL`, a cópia de trabalho foi sincronizada com a branch de reconstrução. Os sete testes focados AUD-865 passaram e a suíte completa `tools/tests` passou com 149 testes. A suíte Python de reconstrução passou com 73 testes; o build Release C# terminou sem avisos/erros e o harness confirmou o contrato de despacho de ciclo de vida e os sete parâmetros de `sp_SORTEIO`. Os artefatos locais de build/cache foram removidos; `git status` ficou limpo.
