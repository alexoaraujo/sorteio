# Resolução dos escritores +A0h sem prólogo local — v74

Data: 2026-12-22  
PR: #22 — Draft

A revisão v74 investiga os três candidatos que permaneceram sem função proprietária em v70/v71:

- `66021582`
- `660331D7`
- `6605B78C`

Para cada endereço, o validador:
1. amplia a busca de prólogos para 0x10000 bytes;
2. testa CFGs limitados até a instrução candidata;
3. coleta chamadas diretas e referências absolutas ao endereço;
4. preserva a janela de bytes para análise de fronteira de instrução.

O objetivo é determinar se `660331D7` pertence a uma rotina de inicialização próxima do parser `660329D1), ou se é apenas uma coincidência da varredura linear. A mesma cautela vale para os outros dois candidatos.

## Resultado reproduzível do CI v74

- Run: [51210687530](https://github.com/alexoaraujo/sorteio/actions/runs/51210687530) — sucesso.
- Artefato: `sorteio-descriptor-provenance-v74`, ID `17611721778`.
- SHA-256: `c7cfe8eab2e48007d15cb6e32dcd9ecaa0ea5fff02226cf8d83c5e1d7c4797ce`.

Achados:
- `66021582` está em uma sequência que carrega `[obj+A0h]`, limpa o bit 0 com `AND 0FFFFFFFEh) e grava o valor de volta. Isso é compatível com atualização de flag, não com a origem do ponteiro descritor.
- `660331D7` aparece numa sequência de inicialização que zera vários campos de `ESI`, incluindo +A0h, usando `EBX`. A função proprietária ainda não foi recuperada por CFG; a janela linear mostra a sequência, mas a origem de EBX precisa ser confirmada.
- `6605B78C` não apresentou call xrefs nem referências absolutas ao endereço; a janela imediatamente anterior termina em `RET` em `6605B750`. O candidato permanece sem fronteira de função e pode ser resultado da varredura linear.

Nenhum dos três endereços foi promovido a escritor do ponteiro. O candidato +A0h mais próximo de um possível valor de ponteiro continua sendo o par `6609CF61/6609CFCF`, mas ambos escrevem em `[[arg1+30h]+34h]+A0h`, sem identidade comprovada com o argumento 4 do descritor.
