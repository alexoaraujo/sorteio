# Inspeção dos blocos candidatos de inicialização +A0h — v75

Data: 2026-12-22  
PR: #22 — Draft

A revisão v75 aprofunda as três regiões deixadas em aberto por v74. Em particular, examina a sequência em torno de `660331D7` para determinar se o registrador EBX é zerado antes da gravação em `[ESI+A0h]), e se a sequência pertence a um bloco de inicialização reconhecível.

Também preserva janelas de instruções em torno de `66021582` e `6605B78C), prólogos próximos, call xrefs e referências absolutas. As janelas lineares são evidência de bytes decodificados, não substituem a validação de limites de função.

## Resultado reproduzível do CI v75

- Run: [51211105724](https://github.com/alexoaraujo/sorteio/actions/runs/51211105724) — sucesso.
- Artefato: `sorteio-descriptor-provenance-v75`, ID `17612031678`.
- SHA-256: `70a375ffdb944ee269cbf16128875594044cabf22970b9b91d6b9e1e07dc7299`.

A janela de `660331D7` mostra uma sequência extensa de inicialização do objeto em `ESI`: gravações em +2Ch, +34h, +38h, +3Ch, +78h, +7Ch, +80h, +84h, +88h, +90h, +94h, +9Ch, +A0h, +A4h, +A8h e outros campos. `EBX` é usado repetidamente como valor de preenchimento, e `EAX` é zerado antes dos `STOSD`. A hipótese de inicialização nula em +A0h é forte, mas a definição anterior de EBX e o proprietário do bloco ainda precisam ser confirmados.

A região contém saltos para `66032FED` e `66032FF6`, sugerindo um bloco maior com laços/ramificações. O CFG anterior de `660329D1` foi limitado a `66032C00), portanto não basta para provar ou excluir que o bloco pertence à mesma rotina. A próxima auditoria estende o CFG e verifica referências aos destinos de salto.

Em `66021582`, a sequência limpa o bit 0 do campo +A0h antes de gravá-lo de volta. Em `6605B78C`, a janela anterior termina em `RET` em `6605B750`; o candidato não possui call xrefs nem pointer refs, permanecendo suspeito de falso positivo linear.
