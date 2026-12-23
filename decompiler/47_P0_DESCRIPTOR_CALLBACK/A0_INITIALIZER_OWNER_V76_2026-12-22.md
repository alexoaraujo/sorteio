# CFG estendido do bloco inicializador +A0h — v76

Data: 2026-12-22  
PR: #22 — Draft

A revisão v76 verifica se o bloco que zera `[ESI+A0h]` em `660331D7` é alcançável a partir do parser `660329D1` ou do destino de ramificação `66032FED). Também rastreia definições de EBX anteriores ao store, referências aos destinos de salto e bytes imediatamente após o RET em `6605B750`.

O resultado distingue alcance de bloco básico de propriedade da função: alcançar `660331D7` a partir de `66032FED` não basta para atribuir o bloco a uma função sem recuperar uma entrada ou uma referência corroborante.

## Resultado reproduzível do CI v76

- Run: [51211578164](https://github.com/alexoaraujo/sorteio/actions/runs/51211578164) — sucesso.
- Artefato: `sorteio-descriptor-provenance-v76`, ID `17612801053`.
- SHA-256: `6135348fdd17dcd251d3f05bb63032528cdf7595a4e3839061fc7f7cd2cd9530`.

O CFG iniciado em `660329D1` termina em `RET` em `66032AEC` e não alcança `660331D7`. Já o CFG iniciado no destino de ramificação `66032FED` alcança `660331D7` em 44 instruções. Portanto, a escrita pertence a um bloco alcançável a partir desse destino, mas o proprietário de função ainda não está identificado.

A definição `XOR EBX,EBX` em `660329E5` está no CFG de `660329D1`, antes do RET. Ela não foi propagada para o CFG independente iniciado em `66032FED`; não se afirma que EBX seja zero no bloco +A0h sem recuperar a entrada que o alcança.

A janela pós-RET de `6605B750` mostra um bloco distinto:
- `6605B758: JE 6605B78C`
- `6605B763: LEA ECX,[ESI+A4h]`
- `6605B78C: MOV [ESI+A0h],ECX`

Isso indica que `6605B78C` grava um endereço interno `ESI+A4h` em `ESI+A0h` quando o ramo é tomado. Ainda falta provar se esse ESI é o argumento 4 de `66032196) ou outra instância do mesmo tipo.

## Correção v77 — valor efetivamente gravado em +A0h

A interpretação anterior que atribuía `ESI+A4h` ao campo +A0h foi corrigida após a análise da aresta de controle. `6605B758` salta diretamente para `6605B78C), antes de `6605B763: LEA ECX,[ESI+A4h]`. Portanto, nesse ramo, ECX ainda contém o valor carregado em `6605B753: MOV ECX,[EDI+2Ch]`, e o store efetivo é:

```asm
6605B753  MOV ECX,[EDI+2Ch]
6605B758  JE  6605B78C
6605B78C  MOV [ESI+A0h],ECX
```

Conclusão corrigida: `[ESI+A0h]=[EDI+2Ch]` nesse caminho. A relação `ESI+A4h` não é a origem do valor gravado nesse ramo. A identidade de ESI/EDI com o argumento 4 continua não provada.
