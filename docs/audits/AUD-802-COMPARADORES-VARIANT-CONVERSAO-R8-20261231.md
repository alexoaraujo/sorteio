# AUD-802 — Comparadores VARIANT, concatenação e conversão R8 em cmdProcessar

Data: 2026-12-31  
Repositório: alexoaraujo/sorteio  
Branch: reconstruction/vb6-source-parser-20261230  
Fonte de desmontagem: audit/dbbingo-origem-2004-20261215 / decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt  
Inventário de IAT: decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv

## Escopo e método
Análise estática dos bytes e instruções já versionados. Nenhum EXE, DLL, OCX ou TypeLib foi executado/carregado; nenhum banco foi acessado. Os endereços de importação foram cruzados com o inventário IAT disponível. Esta auditoria separa endereços de chamada comprovados de interpretação semântica ainda pendente.

## 1. Comparador __vbaVarCmpNe
O endereço 004950B0 NÃO é o comparador: nele ocorre a chamada IAT 004011D4 (__vbaLateIdCallLd). A sequência observada é:

- 004950A0–004950A5: preparação e chamada LateIdCallLd.
- 004950AB–004950AF: empilha EAX e o endereço [ebp-0x58].
- 004950B0: chamada LateIdCallLd; 004950B6 limpa 0x10 bytes.
- 004950B9–004950C4: empilha EAX, endereço [ebp-0xCC] e endereço [ebp-0x68].
- 004950C5: chamada indireta pelo slot IAT VA 00401080. O PE map textual registra os bytes FF 15 80 10 40 00, mas não contém nome simbólico para esse slot; a associação com __vbaVarCmpNe permanece hipótese a validar contra o import directory/runtime exports.

Portanto, o ponto de chamada do comparador é 004950C5. A ordem física dos três pushes imediatamente anteriores está confirmada. Ainda é necessário recuperar o contrato exato do helper (número e ordem semântica de parâmetros, convenção de retorno, representação de Boolean/Variant e tratamento de Null/Empty) antes de atribuir significado à comparação.

## 2. Comparador __vbaVarCmpEq e cadeia subsequente
A sequência observada:

- 004950D9: chamada indireta por vtable do controle (bytes FF 90 5C 03 00 00); não é chamada LateId.
- 004950E4: chamada IAT 004010FC (__vbaObjSet).
- 004950EF: chamada IAT 004011D4 (__vbaLateIdCallLd).
- 004950F8–00495106: empilha EAX, endereço [ebp-0xDC] e endereço [ebp-0x88].
- 00495107: chamada indireta pelo slot IAT VA 004012F0. O PE map registra os bytes FF 15 F0 12 40 00, sem nome simbólico; a associação com __vbaVarCmpEq permanece hipótese a validar contra o import directory/runtime exports.
- 0049510D–00495114: empilha EAX e endereço [ebp-0x68].
- 00495115: chamada IAT VA 00401204? A instrução codificada é FF15 04124000, isto é, ponteiro absoluto 00401204; o inventário atual ainda não contém esse endereço com nome confirmado.

A ligação física entre o retorno do comparador e a chamada seguinte está demonstrada, mas não se deve rotular a chamada de 00495115 como __vbaVarCat sem confirmar o endereço no inventário IAT correto. O inventário existente confirma __vbaVarCat em 0040126C, não em 00401204.

## 3. Conversão __vbaR8Var
- 004962F9: chamada IAT 004011D4 (__vbaLateIdCallLd).
- 004962FF–00496303: empilha EAX e endereço [ebp-0xA8].
- 00496304: chamada IAT 004011D4 novamente? Bytes FF15 D4 11 40 00 codificam o endereço 004011D4. Portanto 00496304 é outra chamada __vbaLateIdCallLd, não __vbaR8Var.
- 00496320–0049632A: empilha endereço [ebp-0xCC] e [ebp-0xA8].
- 0049632B: chamada IAT VA 004012D4.
- 00496331–00496334: reserva oito bytes e executa fstp qword ptr [esp].

O endereço 004012D4 não consta no CSV IAT atual. O ponto 0049632B está confirmado como chamada indireta para esse endereço, mas a identificação nominal como __vbaR8Var permanece provisória até completar o inventário IAT/runtime. A materialização de oito bytes via FSTP é diretamente observável.

## 4. Chamadas LateId e concatenação nas quatro cadeias de data/hora
Os endereços 00494E79, 00494EB8, 00494F48 e 00494F87 são chamadas LateIdCallLd pela IAT 004011D4, não chamadas VarCat. As chamadas seguintes observadas são:

| Cadeia | Getter LateIdCallLd | Próxima chamada candidata a concatenação |
|---|---:|---:|
| Início — primeiro campo | 00494E79 | 00494E8E (IAT 0040126C) |
| Início — segundo campo | 00494EB8 | 00494EC9 (IAT 0040126C) |
| Fim — primeiro campo | 00494F48 | 00494F5D (IAT 0040126C) |
| Fim — segundo campo | 00494F87 | 00494F98 (IAT 0040126C) |

O inventário IAT identifica 0040126C como __vbaVarCat. Os quatro pontos de concatenação acima são, portanto, 00494E8E, 00494EC9, 00494F5D e 00494F98. A associação dos getters aos nomes de controles decorre do mapeamento anterior AUD-800 e deve ser lida como associação de fluxo/UI, não como prova de formato final ou semântica de negócio.

## 5. Matriz corrigida de evidência
| Item | Estado | Pendente |
|---|---|---|
| LateId em 004950B0 | Confirmado pelo IAT 004011D4 | Semântica do membro acessado |
| VarCmpNe em 004950C5 | Slot IAT 00401080 observado; nome pendente de confirmação | Confirmação no inventário runtime e contrato ABI |
| VarCmpEq em 00495107 | Slot IAT 004012F0 observado; nome pendente de confirmação | Confirmação no inventário runtime e contrato ABI |
| Chamada 00495115 | IAT 00401204 observada | Nome do helper ainda não confirmado |
| LateId em 00496304 | Confirmado pelo IAT 004011D4 | Semântica do membro acessado |
| Chamada 0049632B | IAT 004012D4 observada | Nome __vbaR8Var ainda não confirmado no CSV atual |
| FSTP em 00496334 | Materialização de 8 bytes confirmada | Consumidor e significado da unidade |
| Quatro chamadas VarCat | 00494E8E/00494EC9/00494F5D/00494F98 | Rastrear operandos e consumidores completos |

## 6. Impacto em Python/C#
Nenhuma alteração semântica nos modelos Python/C# é autorizada por esta etapa. Não introduzir regras de comparação, coerções, tratamento Null/Empty, formato de data/hora ou unidade de intervalo sem confirmar a ABI e rastrear consumidores.

## 7. Próxima investigação
1. Completar inventário de IAT para 00401080, 004012F0, 00401204 e 004012D4, confrontando nomes importados e exports de MSVBVM60.
2. Recuperar disassembly estático dos wrappers de comparação e conversão; documentar parâmetros e retorno sem extrapolar casos não demonstrados.
3. Rastrear todos os operandos das quatro chamadas __vbaVarCat e os destinos posteriores.
4. Atualizar os contratos apenas após evidência primária suficiente.

## Conclusão
A revisão corrigiu atribuições de endereços: os quatro endereços 00494E79/EB8/F48/F87 são getters LateId, e os pontos de VarCat subsequentes são 00494E8E/EC9/F5D/F98. Da mesma forma, 004950B0 e 00496304 são chamadas LateId; os candidatos a comparadores/conversão são 004950C5, 00495107 e 0049632B. A nomeação de três IATs ainda não listadas no CSV e a semântica de seus helpers ficam explicitamente pendentes. Não houve nova execução do GitHub Actions por esta alteração documental.
