# AUD-350 — Fluxo de controle e referências ao local EBP-48 — 2026-12-29

## 1. Escopo e fonte

Análise estática de `main:Sorteio/Sorteio.exe`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, 909.312 bytes, ImageBase `0x00400000`. O frame examinado inicia em `004D0750` e termina no epílogo em `004D1A90`. O mapeamento PE já registrado em AUD-336 confirma `.text` com RVA e RawPointer `0x1000`.

Nenhuma execução do binário, acesso a banco, alteração de `main`, build ou deploy foi realizada.

## 2. Resultado da classificação de referências a [EBP-0x48]

A busca de instruções que formam explicitamente o endereço efetivo `[EBP-0x48]` no frame encontrou:

| Endereço | Instrução/uso observado | Classificação |
|---|---|---|
| `004D09DB` | `LEA EDX,[EBP-0x48]`, empilhado antes de `__vbaObjSet` | Destino de atribuição de referência |
| `004D0B14` | `LEA ECX,[EBP-0x48]`, parte da lista de quatro locais | Liberação/limpeza |
| `004D0D3D` | `LEA EDX,[EBP-0x48]` | Passagem por referência em sequência de objeto |
| `004D0ECC` | `LEA EDX,[EBP-0x48]`, parte da lista de quatro locais | Liberação/limpeza |
| `004D0F0E` | `LEA ECX,[EBP-0x48]` | Passagem por referência em sequência de objeto |
| `004D109D` | `LEA ECX,[EBP-0x48]`, parte da lista de quatro locais | Liberação/limpeza |
| `004D10DF` | `LEA EAX,[EBP-0x48]` | Passagem por referência ao método COM slot +40 |
| `004D126E` | `LEA EAX,[EBP-0x48]`, parte da lista de quatro locais | Liberação/limpeza |
| `004D1A16` | `LEA EDX,[EBP-0x48]`, parte da lista de quatro locais | Liberação/limpeza |

A primeira referência explícita encontrada no frame é `004D09DB`. A atribuição efetiva ocorre na chamada a `__vbaObjSet` em `004D09DF`, cujo valor de origem é o retorno da chamada virtual +328 em `004D09D4` (AUD-348/AUD-349).

Não foi localizada, na varredura de referências diretas a esse deslocamento, outra instrução anterior que forme o endereço de `[EBP-0x48]`. Isso não exclui inicialização implícita pelo runtime, alias por ponteiro, escrita indireta por chamada anterior ou caminho de exceção não reconstruído.

## 3. Desvios de controle diretos relevantes

Foram decodificados os desvios relativos diretos visíveis no intervalo. A lista abaixo registra os pontos que afetam a segmentação do fluxo; não pretende substituir uma desmontagem integral de cada instrução nem uma análise de exceções do runtime VB.

| Origem | Instrução | Destino calculado | Observação |
|---|---|---|---|
| `004D083B` | `0F 80 3C 12 00 00` — JO | `004D1A7D` | Saída para epílogo/retorno |
| `004D0873` | `73 0C` — JAE | `004D0881` | Desvio condicional em sequência anterior de objeto |
| `004D087F` | `EB 0C` — JMP | `004D088D` | Salto incondicional |
| `004D09F2` | `75 1C` — JNZ | `004D0A10` | Bifurcação após atribuição a EBP-48 |
| `004D0C0B` | `0F 8F 01 01 00 00` — JG | `004D0D12` | Salto condicional para trecho posterior |
| `004D0D11` | `E9 66 06 00 00` — JMP | `004D137C` | Salta bloco intermediário extenso |
| `004D1746` | `0F 85 84 00 00 00` — JNZ | `004D17D0` | Bifurcação no fluxo de encerramento |
| `004D1847` | `74 24` — JE | `004D186D` | Seleção de caminho de saída |
| `004D1850` | `0F 84 7B 01 00 00` — JE | `004D19D1` | Salto para bloco de saída/limpeza |
| `004D185D` | `0F 84 7F 01 00 00` — JE | `004D19E2` | Salto para bloco de saída/limpeza |
| `004D1863` | `E9 89 01 00 00` — JMP | `004D19F1` | Salto incondicional para cauda comum |
| `004D1868` | `E9 84 01 00 00` — JMP | `004D19F1` | Salto incondicional para cauda comum |

Os destinos foram calculados como endereço da próxima instrução mais o deslocamento relativo signed. Os desvios confirmam que o procedimento contém múltiplas bifurcações e blocos de saída; por isso, a ordem linear dos endereços não basta para provar dominância ou alcançabilidade.

## 4. Consequência para a hipótese de primeira atribuição

A evidência disponível permite afirmar:

1. `004D09D4` é o único call site +328 encontrado neste frame.
2. `004D09DB–004D09DF` é a primeira referência explícita encontrada a `[EBP-0x48]` no intervalo do procedimento.
3. A chamada `__vbaObjSet` em `004D09DF` é a primeira atribuição explícita de referência de objeto identificada para esse local.
4. Depois da atribuição, o fluxo bifurca em `004D09F2`; os usos posteriores incluem passagens por referência e cinco sequências de limpeza registradas em AUD-346.
5. O frame contém saídas e blocos de erro que tornam incorreto declarar, com base somente na sequência linear, que a atribuição domina todos os caminhos ou que é a primeira definição dinâmica em todas as execuções.

Não se declara prova formal de dominância: para isso seria necessário reconstruir todos os limites de bloco e sucessores, validar instrução a instrução os destinos internos e externos, e considerar transferências de controle do runtime VB/COM e caminhos de exceção. Esta auditoria é um inventário verificável dos desvios diretos e das referências explícitas ao local, não uma alegação de CFG formal completo.

## 5. Distinção dos outros locais

Os deslocamentos `[EBP-0x44]`, `[EBP-0x40]` e `[EBP-0x3C]` são locais distintos no mesmo frame. A sua inclusão conjunta em chamadas `__vbaFreeObjList` não estabelece igualdade de origem, interface ou papel semântico. A trilha BSTR `[EBP-0x34]` também permanece separada. Os outros locais devem ter sua própria cadeia de produtor/consumidor reconstruída.

## 6. Conclusão

AUD-350 consolida o inventário de referências explícitas ao local `[EBP-0x48]` e os desvios diretos relevantes do frame. O melhor enunciado sustentado continua sendo: **a primeira atribuição explícita identificada para [EBP-0x48] é a chamada a `__vbaObjSet` em `004D09DF`, alimentada pelo retorno do slot vtable +328 em `004D09D4`**. A alegação mais forte — primeira definição em todos os caminhos dinâmicos — permanece não provada.

## 7. Próxima sequência prioritária — AUD-351

- Fazer análise por blocos básicos e sucessores para o trecho `004D09CB–004D0A40`, confirmando a bifurcação de erro e a convergência.
- Reconstruir, em separado, os produtores e consumidores de `[EBP-0x44]`, `[EBP-0x40]` e `[EBP-0x3C]`.
- Rastrear os valores passados aos métodos COM +40/+54 sem atribuir nomes sem contrato independente.
- Procurar metadados de tipo/interface no PE/recursos e documentar a ausência se não houver evidência recuperável.
