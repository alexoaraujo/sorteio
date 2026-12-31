# AUD-802 — Proveniência dos comparadores VARIANT e conversão R8 em cmdProcessar

Data: 2026-12-31  
Repositório: alexoaraujo/sorteio  
Branch: reconstruction/vb6-source-parser-20261230  
Fonte: audit/dbbingo-origem-2004-20261215 / decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt  
Função: frmProgramacao.frm cmdProcessar_UnknownEvent_9, início 00494DD0.

## Escopo
Análise estática da desmontagem versionada. Nenhum binário ou componente COM foi executado. Esta auditoria registra fluxo de ponteiros e temporários; não atribui semântica de negócio sem evidência suficiente.

## 1. VarCmpNe — 004950B0
Trecho: 00495065 inicializa [ebp-0xC4] com zero, [ebp-0xCC] com 0x8003, [ebp-0xD4] com zero e [ebp-0xDC] com 0x8002. Em seguida, a chamada LateId em 004950A5 precede os pushes em 004950AB–004950AF e a chamada IAT 004011D4 (__vbaVarCmpNe) em 004950B0. O chamador empilha EAX retornado pela chamada LateId e os endereços [ebp-0xA8] e [ebp-0x44].

Fato confirmado: ponto de chamada, valores empilhados e endereços dos temporários. Pendente: interpretação semântica dos operandos, regra de coerção, Null/Empty e significado do resultado. Os VARTYPEs preparados em outros temporários não podem ser atribuídos diretamente aos argumentos sem reconstruir toda a vida útil.

## 2. VarCmpEq — 00495107
A chamada IAT 004012F0 (__vbaVarCmpEq) ocorre em 00495107. O fluxo anterior contém chamadas LateId em 004950D9 e 004950EF; o chamador empilha EAX e os endereços [ebp-0xDC] e [ebp-0x88]. EAX é encaminhado à operação seguinte: push em 0049510D e chamada IAT 004012D4 (__vbaVarCat) em 00495115, com endereço [ebp-0x98].

Fato confirmado: encadeamento físico VarCmpEq → VarCat. Pendente: regra de igualdade, coerções, tratamento de Null/Empty e semântica final da concatenação.

## 3. __vbaR8Var — 00496304
A chamada LateId em 004962F9 precede a chamada IAT 004012D4 (__vbaR8Var) em 00496304. O chamador empilha EAX e o endereço [ebp-0xA8]. Mais adiante, em 00496326–00496334, o fluxo prepara o argumento, reserva oito bytes e materializa o valor FPU com fstp qword ptr [esp].

Fato confirmado: ponto de chamada identificado pelo inventário IAT e materialização de um valor de 8 bytes. Pendente: VARTYPE de entrada, regras de coerção/exceção, consumidor final, unidade e significado de negócio de txtIntervalo.

## 4. Pontos VarCat associados a data/hora
Os pontos identificados na função são 00494E79 (txtDt_Inicio), 00494EB8 (txtHr_Inicio), 00494F48 (txtDt_Fim) e 00494F87 (txtHr_Fim). Cada chamada é precedida por obtenção LateId e preparação de temporários; existem concatenações subsequentes. Não se conclui que o resultado seja SQL nem se atribui formato sem rastrear todos os operandos e consumidores.

## 5. Matriz de evidência
| Item | Estado | Pendente |
|---|---|---|
| VarCmpNe em 004950B0 | Chamada e pushes confirmados | ABI semântica e coerções |
| VarCmpEq em 00495107 | Chamada e pushes confirmados | ABI semântica e coerções |
| VarCmpEq → VarCat | Encadeamento confirmado | Semântica final |
| R8Var em 00496304 | Chamada confirmada | VARTYPE, exceções e unidade |
| Materialização R8 | fstp de 8 bytes confirmado | Consumidor final |
| Quatro pontos VarCat | Endereços confirmados | Cadeia integral de operandos |

## 6. Impacto nos modelos Python/C#
Nenhuma alteração semântica nos modelos Python/C# é autorizada por esta etapa. Comparadores e conversões devem continuar caracterizados como operações ainda não completamente determinadas. Não inventar valores de retorno, coerções, tratamento Null/Empty ou formatos.

## 7. Segurança e validação
- Somente análise estática de desmontagem versionada.
- Nenhuma execução de EXE, DLL, OCX ou TypeLib.
- Nenhum acesso a banco de dados.
- Nenhuma reconstrução de algoritmo de credenciais.
- Alteração documental; não equivale a nova execução do GitHub Actions.

## Conclusão
AUD-802 confirma pontos de chamada e parte da proveniência física dos temporários em cmdProcessar. ABI semântica dos comparadores, regras de coerção e cadeia completa de concatenação/conversão permanecem pendentes. Não promover inferências a comportamento confirmado no decompiler ou nos modelos de alto nível.
