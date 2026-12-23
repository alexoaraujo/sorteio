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

## Resultado reproduzível do CI v70

- Run: [51209356690](https://github.com/alexoaraujo/sorteio/actions/runs/51209356690) — sucesso.
- 10 candidatos de escrita em +A0h foram submetidos à busca de prólogo e CFG.
- 5 candidatos foram alcançados por pelo menos um CFG:
  - `6600ABB2` e `6600ABDE`, na função candidata `6600AB41`;
  - `66098E07`, na função candidata `66098C85`;
  - `6609CF61`, na função candidata `6609CF3D`;
  - `6609CFCF`, na função candidata `6609CFBE`.
- Os outros cinco candidatos (`6600AB14`, `6600AB37`, `66021582`, `660331D7`, `6605B78C`) não tiveram um prólogo candidato alcançável no raio e orçamento usados; isso não prova que sejam dados ou código morto.
- Nenhuma escrita +28h foi encontrada dentro das janelas das funções candidatas +A0h validadas.

A função `66098C85` é uma pista útil: após escrever `[ESI+A0h]`, também lê `[ESI+2Ch]) e depois `[EAX+28h]`. A semelhança de deslocamentos não estabelece que o ponteiro lido seja o mesmo subobjeto de `66032196`; a correlação de receptores fica para v71.
