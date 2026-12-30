# AUD-547 — Matriz consolidada de evidências, hipóteses e pendências AUD-516 a AUD-546

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 7709473c8c5a58ac3fc001ae5f8444ed857167fb

## Objetivo

Consolidar a trilha de auditoria do projeto Ghidra histórico, desde a proveniência dos artefatos até os requisitos de recuperação de body bounds. Esta matriz evita repetir varreduras e separa fatos comprovados de hipóteses não comprovadas e operações bloqueadas.

## 1. Proveniência e estado do recovery histórico

| Item | Evidência | Estado |
|---|---|---|
| Ghidra project artifact | Actions artifact 16754611361; SHA-256 do project.tar.gz 0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab | Confirmado |
| Banco db.1.gbf | 22.511.616 bytes; SHA-256 619bc0bf26ef11c296fac21724da21b048efedaf809259dd3641495d49375f48 | Confirmado |
| Versão de ferramenta no log | ghidra_12.2_PUBLIC | Confirmado |
| Runtime histórico | Temurin 25.0.5.1 | Confirmado |
| Shards | 16 artefatos inspecionados | Confirmado |
| Relatório final | analysis=timeout; functions=4793; historical_verified=41; candidate=4791; unavailable=2; recovery_checkpoint=HOLD; equivalence_certified=false | Confirmado |
| Funções unavailable | MethCallEngine 0x103C99 e ProcCallEngine 0xFD05D | Confirmado |
| Causa das duas indisponibilidades | Export não contém exceção/código específico | Não determinada |
| Timeout global | Decompiler Switch Analysis 125.818 s; limite 120 s; analysis timed out | Confirmado |
| Consolidação | Job falhou com ValueError: Ghidra recovery partial | Confirmado |

Os estados candidate não constituem equivalência certificada nem recuperação completa. Não afirmar sucesso global do pipeline histórico.

## 2. Evidência de fluxo de controle

| Observação | Resultado | Limite |
|---|---|---|
| MethCallEngine 0x103C99 | Flow exportado 0x103CA2 → 0xFD06C, unconditional jump | Não identifica body owner do destino |
| ProcCallEngine 0xFD05D | 33 instruções de fluxo; 6 destinos de função identificados; 2 COMPUTED_CALL sem destino; 1 COMPUTED_JUMP sem destino | Export parcial não substitui Listing/body bounds |
| Busca direta por destinos 0x103C99/0xFD05D | Nenhum destino literal nos flows exportados | Não exclui referências de dados, indiretas ou dispatch não exportado |
| Funções adjacentes 0x103CA7 e 0xFD40A | Pseudocódigos distintos com warnings/indirect calls | Não são pseudocódigos das funções unavailable |
| 0xFD06C | Está numericamente entre entrada 0xFD05D e próxima entrada indexada 0xFD40A | Body ownership não comprovado |

Nenhuma semântica COM/evento foi inferida. Nenhum endereço foi atribuído a função por proximidade numérica.

## 3. Evidência do banco Ghidra

| Estrutura | Evidência estática | Estado |
|---|---|---|
| Function Data | Schema lógico de atributos de assinatura; não contém body bounds | Confirmado no código-fonte 12.2 |
| Symbols | Tabela relaciona Key, Name, Address, Namespace e Symbol Type | Confirmado no código-fonte 12.2 |
| SCOPE ADDRESSES | AddressRangeMapDB associa namespace/symbol ID a intervalos | Confirmado no código-fonte 12.2 |
| ADDRESS MAP | Decodifica chaves persistidas em endereços usando AddressFactory | Confirmado no código-fonte 12.2 |
| Fragment Table / Fragment Addresses | Estrutura separada de fragmentos do Program Tree | Confirmado no código-fonte 12.2 |
| Program map | Contém Language ID, Compiler Spec ID, Language Version, Image Offset e outros dados | Confirmado no código-fonte 12.2 |
| Registros reais dessas tabelas no banco preservado | Não decodificados | Pendente |
| Versões efetivas dos schemas no banco preservado | Não confirmadas | Pendente |
| Body bounds de MethCallEngine/ProcCallEngine | Não recuperados | Pendente |
| Ownership de 0xFD06C | Desconhecido | HOLD |

## 4. Hipóteses descartadas ou não aceitas

1. Function Data contém os intervalos do corpo: descartada; o schema analisado não possui campos de body bounds.
2. Fragment Table é a fonte direta dos corpos de função: não aceita; os fragmentos do Program Tree usam estrutura distinta de SCOPE ADDRESSES.
3. 0xFD06C pertence a ProcCallEngine por estar dentro do intervalo numérico entre entradas indexadas: não provado.
4. Pseudocódigo das funções adjacentes substitui as funções unavailable: descartada.
5. Ausência de destino direto em flows exportados prova ausência de referências: descartada.
6. READ_ONLY/IMMUTABLE significa que o programa não será aberto: descartada; ProgramDB IMMUTABLE instancia o modelo Program.
7. project.prp/00000000.prp contêm Language ID/Image Offset: não comprovado.
8. Um parser próprio pode ser escrito com segurança apenas a partir de strings ASCII do GBF: não aceito.
9. DBHandle isolado é parser independente: falso; pertence ao subsistema DB do Ghidra.

## 5. Riscos e operações bloqueadas

- Não executar Sorteio.exe.
- Não carregar MSVBVM60.DLL, OCX ou ActiveX.
- Não abrir DomainObject, ProgramDB ou DBHandle.
- Não instalar/executar Ghidra ou workflows históricos nesta fase.
- Não usar OpenMode.UPGRADE, repair, save ou mutadores.
- Não acessar banco de produção/Neon nem executar SQL/DML.
- Não modificar Registry.
- Não inventar schema, tabela, campo, procedure, semântica COM ou regra de negócio.
- Não atualizar VB6, C# ou Python sem evidência semântica suficiente.

A inspeção futura requer autorização explícita separada, cópia descartável, hashes/inventário before/after, whitelist de tabelas, caminho de abertura revisado e critérios de interrupção. O contrato completo está em AUD-546.

## 6. Pendências técnicas priorizadas

1. Obter autorização específica para uma estratégia de leitura do banco em cópia descartável, caso o usuário decida prosseguir além da análise documental.
2. Confirmar schema/version reais de Program, Symbols, Function Data, SCOPE ADDRESSES e ADDRESS MAP.
3. Obter Language ID, Language Version, Compiler Spec ID, Image Offset e overlay/address-space metadata.
4. Decodificar símbolo de função e ID/namespace.
5. Decodificar todos os intervalos SCOPE ADDRESSES e seus extremos via AddressMap.
6. Determinar se 0xFD06C está dentro do corpo de ProcCallEngine, MethCallEngine ou de outra função/fragmento.
7. Investigar individualmente as causas de unavailable somente se artefatos/logs suficientes existirem.
8. Só então avaliar reconstrução de pseudocódigo e atualização dos projetos VB6/C#/Python.

## 7. Estado dos projetos e branches

- Branch de trabalho: docs/aud-242-form-descriptor-20261228.
- Nenhuma alteração de código VB6/C#/Python realizada nesta série de auditorias.
- Nenhum build, teste ou workflow executado nesta etapa.
- A branch main permanece no HEAD conhecido 3486c9400db51205f512681472efee71cd3ae342, com o incidente AUD-530 já documentado em AUD-532. Nenhuma remediação foi autorizada ou realizada.
- Não houve merge, reset, force-push ou promoção.

## Conclusão

A cadeia lógica para recuperar corpos de função está identificada, mas os registros do banco específico continuam sem decodificação. O estado de recuperação permanece HOLD, e a equivalência continua não certificada. A próxima ação permitida sem nova autorização é análise documental estática adicional ou organização de evidências já coletadas; não há base para alterar os projetos de código.

## Próxima etapa — AUD-548

Fazer uma revisão de consistência cruzada entre os relatórios AUD-516 a AUD-547: verificar nomes de arquivos, endereços, hashes, status e afirmações repetidas. Corrigir somente documentação com evidência direta e branch/HEAD controlados; não alterar os fatos históricos ou executar operações bloqueadas.
