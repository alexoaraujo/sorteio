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


## Resultado validado — execução GitHub Actions #255

A execução integral do workflow terminou com `success`:
https://github.com/alexoaraujo/sorteio/actions/runs/53069544073

- Instruções decodificadas no segmento `.text`: 284.596.
- Callsites nativos encontrados com deslocamento `0x2B8`: 1.
- Callsite: `004DA9A3`, operando `call DWORD PTR [edx+0x2b8]`.
- Procedimentos no listing: 142.
- Associação por intervalo: `004DA960` até `004DA9F0`, objeto `frmVBGuard`, rótulo `Sub cmdImprimir_Click()`.
- Associações válidas: 1 de 1; associações ambíguas ou sem procedimento anterior: 0.

A associação do endereço `004DA9A3` ao intervalo de `cmdImprimir_Click` é consistente com o listing e com a faixa nativa analisada. Isso fortalece a localização da chamada dentro do procedimento, mas **não comprova que o membro chamado seja PrintForm**. O nome da interface, membro, assinatura e contrato continuam não resolvidos.

O inventário e a correlação foram inspecionados nos artefatos publicados pela execução #255. O resultado não extrapola o segmento `.text` e o listing disponíveis no commit validado.
