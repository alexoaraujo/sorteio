# AUD-360 — DECODIFICAÇÃO DOS RAMOS E LIMPEZA DO FRAME 004D0750

Data: 2026-12-29  
Base: PE original verificado na AUD-358, analisado estaticamente em Ghidra 12.2 headless.  
Escopo: continuação dirigida dos destinos do comparador em `004D1845–004D1868`.

## Integridade e limites

O projeto Ghidra `Sorteio_Frame4D0750_AUD358_R2` foi reaberto e os scripts `Frame4D0750DecodeBranches.java` e `Frame4D0750DecodeCleanup.java` terminaram com exit code 0. A análise usou o executável original previamente identificado pelo Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` e SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

Não houve execução de `Sorteio.exe`, conexão a banco, SQL/DML, registro/carregamento de ActiveX/OCX, alteração de registry, build, deploy ou alteração do binário em `main`.

## 1. Fluxo recuperado

A comparação em `004D1845–004D1868` tem quatro saídas:

| Condição | Destino | Evidência |
|---|---:|---|
| valor = 3 | `004D1872` | `JZ` em `004D184C` |
| valor = 4 | `004D19D6` | `JZ` em `004D1855` |
| valor = 5 | `004D19E7` | `JZ` em `004D1862` |
| outro valor | `004D19F6` | `JMP` em `004D1868` |

O caminho inicial também alcança `004D19F6` por `JMP` em `004D17EB`. Os valores 4 e 5 executam prólogos/epílogos locais com marcadores `0x42` e `0x44`, empilham `-2` e `-1` respectivamente, chamam a IAT em `0040107C` e convergem em `004D19F6`. Não atribuir nome/semântica ao helper sem prova independente.

## 2. Ramo do valor 3

O bloco `004D1872–004D19D5` contém:

- `004D1872`: grava marcador `0x40` em `[EBP-4]`.
- `004D1879/004D18CB`: chamadas indiretas à IAT `004012DC`; resultados são convertidos/atribuídos via `004010FC` para temporários em `[EBP-0x40]` e `[EBP-0x3C]`.
- `004D1890–004D18C4`: quatro estruturas de 8 bytes são inicializadas com `0x80020004` e `0x0A`. Não atribuir tipos ou nomes de parâmetros.
- `004D18F8`: chamada indireta pelo slot `+0x1C` no objeto temporário `[EBP-0xF8]`; HRESULT/retorno em EAX é testado em `004D1903`.
- Falha: `004D1921` chama a IAT `004010A8`, passando código `0x1C`, texto `0x4188D4`, objeto e HRESULT. O retorno é guardado em `[EBP-0x1A0]`; o fluxo salta para `004D1939`.
- Sucesso: `004D192F` zera `[EBP-0x1A0]` e cai em `004D1939`.
- `004D1939–004D1997`: prepara quatro endereços de estruturas e um argumento adicional; chama slot `+0x44` em `004D1962`; testa o retorno em `004D196D`. Falha usa novamente helper IAT `004010A8`, com código `0x44`, texto `0x4188D4`, objeto e HRESULT.
- Sucesso e falha convergem em `004D19A3`.
- `004D19A3–004D19B3`: chama `00401058` para liberar dois temporários de objeto (`[EBP-0x40]` e `[EBP-0x3C]`), seguido de ajuste de pilha.
- `004D19B6–004D19D1`: passa os quatro endereços das estruturas e contagem 4 à IAT `0040104C`; em seguida salta para `004D19F6`.

Os offsets `+0x1C` e `+0x44` são identificadores de slots observados, não nomes de métodos. As quatro estruturas são tratadas como áreas de argumentos/temporários pelo uso de seus endereços, mas seu tipo COM/Variant e seus significados permanecem não resolvidos.

## 3. Convergência e saída

Referências cruzadas recalculadas confirmam entradas em `004D19F6` provenientes de `004D17EB`, `004D1868`, `004D19E5` e `004D19D4`.

Em `004D19F6` o código chama a IAT `004010E0`, empilha `004D1A68` e salta para `004D1A5E`. Em `004D1A5E–004D1A67`, prepara `[EBP-0x24]`, chama `004013A8` (helper previamente identificado como `__vbaFreeStr`) e executa `RET`.

O bloco `004D1A7D–004D1A83` continua separado, com entrada por `JO` em `004D083B`, chamada IAT `00401288` e `INT3`. O epílogo `MOV ESP,EBP; POP EBP; RET 0x04` em `004D1A78–004D1A7C` permanece distinto do retorno simples em `004D1A67`.

## 4. Reconstrução de código-fonte

Foi criado `reconstruction/sorteio_frame_4d0750/` com README, matriz de rastreabilidade e código C/H. O primeiro módulo implementa somente a classificação comprovada do valor de controle (3, 4, 5, default). Não é código-fonte original recuperado nem reimplementação funcional. A semântica dos ramos, slots e helpers continua desconhecida e está explicitamente separada do código executável.

## 5. Pendências

1. Decodificar os blocos de saída e erro ao redor de `004D1A68`, `004D1A77` e a chamada `00401288`.
2. Identificar com evidência independente os helpers IAT `0040107C`, `004010A8`, `004010E0`, `0040104C` e `00401288`.
3. Determinar o contrato do objeto em `[EBP-0xF8]` e slots `+0x1C`/`+0x44` sem inferência por offset.
4. Completar os tipos/semântica dos quatro argumentos de `004D1890–004D18C4`.
5. Evoluir o código C somente conforme evidência suficiente; manter o switch atual como a única implementação funcional sustentada.

## Resultado

AUD-360 recupera a estrutura de controle do comparador, o ramo do valor 3, a convergência de limpeza e as referências de entrada no bloco comum. Os ramos 4/5 e o caso padrão têm prólogos/saídas observados, mas não semântica de negócio estabelecida. A reconstrução C permanece intencionalmente parcial.
