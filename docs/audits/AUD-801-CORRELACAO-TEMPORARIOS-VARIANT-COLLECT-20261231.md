# AUD-801 — Correlação dos temporários VARIANT com os setters Collect — 2026-12-31

## Objetivo

Avançar a análise dos oito resultados late-bound copiados para temporários de 16 bytes, identificando o consumidor virtual subsequente e correlacionando-o aos campos atribuídos por `Recordset15.Collect`, sem declarar resolvida a posição exata do argumento até fechar o fluxo completo da pilha.

## Fontes e evidências herdadas

- AUD-800: primeiros consumidores dos 15 resultados VARIANT.
- AUD-766: contrato ADO de `Recordset15.Collect` property_put no slot `+0x100`, DISPID `-8`, com dois argumentos; lista os onze callsites Collect.
- AUD-768: mapeamento dos oito controles aos campos gravados.
- AUD-769: correspondência dos onze campos com o DDL versionado de `dbo.Programacao`.
- AUD-771: proveniência do Recordset armazenado em `Me+0x34` e reutilizado por `cmdProcessar`.
- CSV atualizado `DE_CMDPROCESSAR_LATEID_RESULT_CONSUMERS.csv`.

## 1. Identificação do receptor e do slot

O objeto obtido a partir de `Me+0x34` foi identificado em AUD-771 como o mesmo Recordset15 aberto por `Abre_rsGrid`.

AUD-766 documenta o contrato da interface ADO:

| Membro | Slot vtable | Invocação | Argumentos |
|---|---:|---|---:|
| Collect | `+0x100` | property_put | 2 |

Assim, a chamada virtual subsequente no slot `+0x100`, quando realizada sobre o receptor `Me+0x34`, é identificada como `Recordset15.Collect` property_put. A identificação do membro vem da correlação de IID/vtable/typelib registrada em AUD-766, não apenas do offset isolado.

## 2. Correlação dos oito pares

| Getter Value | Controle | Setter Collect | Campo |
|---:|---|---:|---|
| `00495852` | txtVl_Cartela | `004958BD` | Vl_Cartela |
| `00495954` | txtVl_Serie | `004959BF` | Vl_Serie |
| `00495A56` | txtVl_Linha | `00495AC1` | Vl_Linha |
| `00495B58` | txtVl_Bingo | `00495BC3` | Vl_Bingo |
| `00495C5A` | txtQt_BolaMaxima | `00495CC5` | Qt_BolaMaxima |
| `00495D5C` | cboTipoSerie | `00495DC7` | TipoSerie |
| `00495E5E` | txtQt_CartJogador | `00495EC9` | Qt_CartJogador |
| `00495F60` | cboTipoRodada | `00495FCB` | TipoRodada |

A correlação combina a ordem dos blocos de leitura e atribuição com a lista de callsites e literais de campo documentada em AUD-766 e o mapeamento de controle/campo em AUD-768. Todos os oito campos são também compatíveis com as colunas da tabela versionada em AUD-769.

## 3. O que está confirmado

1. Cada callsite de getter listado em AUD-800 retorna um ponteiro para VARIANT.
2. O código faz stack probe por `__vbaChkstk` e copia 16 bytes para um temporário local.
3. O receptor `Me+0x34` é o Recordset15 compartilhado.
4. O slot `+0x100` nesse receptor corresponde a `Collect` property_put.
5. Os oito callsites Collect e seus nomes de campo estão registrados em AUD-766.
6. A associação controle→campo está registrada em AUD-768.

## 4. Limite ainda aberto: argumento físico

A correlação temporal/estrutural é forte, mas esta etapa não declara que a origem copiada ocupa definitivamente o argumento de valor do setter. Para elevar isso a confirmação integral, é necessário fechar, em cada bloco, a sequência de pushes, os endereços dos temporários, o cleanup da chamada e a posição dos dois argumentos do contrato Collect (campo e valor).

Portanto, o CSV preserva:
- primeiro consumidor do getter: confirmado como stack probe + cópia de 16 bytes;
- consumidor virtual subsequente: correlacionado a `Recordset15.Collect property_put`;
- proveniência exata do temporário até o argumento físico de valor: pendente.

## 5. Consequência para os tipos

AUD-769 correlaciona os campos a tipos SQL (money, smallint, tinyint e int), mas isso não prova o VARTYPE efetivo devolvido pelo controle nem a coerção realizada antes do Collect. Permanecem pendentes:
- VARTYPE real de cada resultado;
- eventual coerção VB6/ADO;
- tratamento de erro e ownership dos temporários;
- correspondência exata dos endereços de temporário com o argumento de valor em cada setter.

Não converter automaticamente os tipos SQL em tipos VARIANT ou em declarações VB6.

## 6. Próximas ações

1. Obter/recuperar o trecho integral de disassembly de cada bloco entre getter e Collect.
2. Fazer rastreamento de stack por instrução, incluindo todos os pushes, calls com cleanup callee/caller e cópias de 16 bytes.
3. Identificar os argumentos físicos de Collect e demonstrar a origem do argumento de valor.
4. Rastrear os VARTYPEs e conversões sem ativar ADO/COM.
5. Depois, seguir o ramo EOF falso e a lógica de registro já existente, mantendo o banco intocado.

## Salvaguardas

- Apenas evidência estática e contratos já documentados.
- Nenhum EXE/DLL/OCX/TypeLib foi executado ou carregado.
- Nenhum banco foi acessado e nenhum SQL foi executado.
- Nenhuma credencial foi reconstruída.
- Nenhum merge foi realizado.

## Conclusão

AUD-801 fecha a identidade do consumidor virtual subsequente: `Recordset15.Collect` property_put, slot `+0x100`, para os oito blocos que copiam o resultado VARIANT. Também correlaciona cada getter ao respectivo campo Collect. A posição exata do temporário como argumento físico de valor permanece explicitamente pendente, evitando promover uma correlação de blocos a prova de fluxo de pilha completa.
