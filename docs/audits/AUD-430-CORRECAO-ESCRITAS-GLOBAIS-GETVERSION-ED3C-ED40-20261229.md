# AUD-430 — Correção das escritas ED3C/ED40 no fluxo GetVersion

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Motivo

A revisão cruzada de AUD-427 e AUD-429 identificou uma descrição incompleta das escritas dos globais `0x6610ED3C` e `0x6610ED40`. Este relatório fixa o mapeamento correto diretamente a partir da sequência de instruções já documentada em AUD-427.

## Sequência correta

```asm
66004F1D  and dword ptr [0x6610ED3C], 0
66004F24  and dword ptr [0x6610ED40], 0
66004F2B  call dword ptr [0x660011A0] ; KERNEL32!GetVersion
...
66004F4D  mov dword ptr [0x6610ED40], 1
...
66020359  mov dword ptr [0x6610ED3C], eax
6602035E  mov dword ptr [0x6610ED40], eax
```

Portanto:
- `0x66004F1D`: zera ED3C.
- `0x66004F24`: zera ED40.
- `0x66004F4D`: grava 1 somente em ED40.
- `0x66020359`: grava 1 em ED3C.
- `0x6602035E`: grava 1 em ED40.

## Correções necessárias na leitura de AUD-429

1. `0x66004F4D` é a instrução de escrita em ED40 no ramo da comparação `CX > 0x0333`; não deve ser interpretada como referência de leitura.
2. O caminho `0x66020352` grava ambos os globais, não apenas ED3C.
3. A afirmação de AUD-429 de que os usos de ED3C incluem `0x66020359` permanece correta, mas precisa ser complementada pela escrita imediatamente subsequente em ED40.
4. AUD-428 deve ser lido como inventário exploratório, com os candidatos de instrução sujeitos à validação de alinhamento descrita em AUD-429.

## Interpretação

Os dois DWORDs são inicializados como flags por uma rotina que consulta `GetVersion`. No caminho de comparação histórica sem o bit alto, o código define somente ED40. No caminho alternativo, se `AL >= 4`, define ambos. O significado funcional individual das flags continua desconhecido.

Este relatório não acrescenta leitores confirmados a ED3C/ED40 nem prova que ED40 não tenha consumidores. Também não resolve a entrada indireta da rotina de inicialização.

## Segurança e integridade

Somente reconciliação estática de instruções já documentadas. Nenhum EXE/DLL foi carregado ou executado; nenhum banco acessado; nenhum SQL/DML executado; nenhuma alteração em `main`, merge ou promoção.