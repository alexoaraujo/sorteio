# AUD-851 — Correlação de callsites 0x2B8 com intervalos de procedimentos

## Objetivo
Associar os callsites nativos identificados no AUD-850 a procedimentos do listing do decompilador, usando exclusivamente os endereços de entrada e intervalos delimitados pela próxima entrada listada.

## Método
O script `tools/vb6_vtable_callsite_procedure_correlation.py` lê o listing `Sorteio/decompile/Sorteio.txt` e o JSON gerado pelo AUD-850. Para cada callsite, seleciona a entrada de procedimento mais alta que não exceda o endereço da chamada. O intervalo é semiaberto: [início, próxima entrada). Endereços de entrada duplicados são marcados como ambíguos.

## Interpretação
Uma associação válida significa apenas que o endereço do callsite cai no intervalo de endereços atribuído pelo listing ao procedimento. Isso não prova que o rótulo do decompilador descreva semanticamente a chamada, nem identifica a interface COM, o membro, assinatura ou ABI do slot 0x2B8.

O último procedimento listado não possui limite superior derivável do listing e, portanto, qualquer associação dentro dele depende apenas do maior endereço de entrada conhecido. Essa limitação permanece explícita.

## Artefatos
- `AUD-851-VTABLE-0X2B8-PROCEDURE-CORRELATION.csv`
- `AUD-851-VTABLE-0X2B8-PROCEDURE-CORRELATION.json`

## Limitações
- Entradas do listing podem omitir procedimentos ou rótulos gerados pelo compilador.
- O intervalo é uma heurística estrutural baseada em endereços consecutivos, não um CFG completo.
- Decodificação linear de .text pode incluir dados embutidos.
- Nenhuma identidade de método/interface é inferida.
