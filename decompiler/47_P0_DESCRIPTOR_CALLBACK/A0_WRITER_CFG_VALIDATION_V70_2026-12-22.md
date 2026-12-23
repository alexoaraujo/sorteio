# Validação CFG dos escritores candidatos +A0h — revisão v70

Data: 2026-12-22  
PR: #22 — Draft  
Base: `MSVBVM60.DLL`, identidade de blob fixada pelo validador

## Método

A varredura v69 identificou instruções de escrita candidatas em deslocamentos +A0h e +28h nas seções executáveis. A revisão v70:

1. recupera até 16 prólogos `55 8B EC` próximos de cada escritor candidato +A0h;
2. valida se um CFG intraprocedural limitado alcança o endereço exato da instrução;
3. registra a cauda do CFG e as referências diretas de chamada da função candidata;
4. cruza escritores +28h que aparecem dentro das mesmas janelas de função dos candidatos +A0h.

## Interpretação

Um escritor alcançado pelo CFG é uma escrita de campo alcançável a partir de um prólogo candidato; isso não prova que o registrador-base seja o mesmo objeto do argumento 4 de `66032196`. A varredura linear pode decodificar dados embutidos como instruções, e os prólogos podem ser candidatos falsos. O relatório preserva essa distinção.

A próxima etapa é correlacionar o receptor do escritor +A0h com o objeto `[EDI+28h]` do fluxo de descritores por proveniência de registradores, chamadas e vtables — não por igualdade do deslocamento.

Nenhum binário foi executado ou alterado. Nenhuma credencial foi reconstruída.
