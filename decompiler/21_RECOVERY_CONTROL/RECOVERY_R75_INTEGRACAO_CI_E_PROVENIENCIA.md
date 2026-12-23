# R75 — integração, CI e correção da trilha de proveniência

Data: 2026-12-23  
Branch de referência: `decompiler`  
HEAD integrado: `c88ee62cec52e81b2b0672c892e3d69c0cc9c278`  
PR: [#22](https://github.com/alexoaraujo/sorteio/pull/22)

## 1. Estado da integração

A PR #22 foi fechada como mesclada em 2026-12-23 04:05:40 UTC. O merge commit é `c88ee62cec52e81b2b0672c892e3d69c0cc9c278`, com pais:
- base `dcb22f40e6eec845847a4fe4577d22752318e218`;
- head da PR `8978cf73029351192f46b07659ae1ace564128fe`.

A branch `decompiler` foi confirmada apontando para o merge commit. A PR #22 está `closed`, `merged=true`; nenhuma nova operação de merge foi executada nesta revisão.

## 2. CI do commit integrado

### Protótipo Python/Qt
- Run [51243694101](https://github.com/alexoaraujo/sorteio/actions/runs/51243694101): `success`.
- Job `unit-tests`: compilação Python concluída e 29 testes executados, todos `ok`.
- Cobertura observada nos logs: contratos ADO, coordenador de rodada, fake de repositório em memória (7 testes), diálogo Qt de senha mensal (3 testes), estrutura de senha mensal e máquina de estados do domínio.

O fake de repositório continua sendo um contrato sintético em memória. O resultado não comprova transações SQL Server, concorrência entre processos, equivalência com VB6 ou semântica de produção.

### Custódia de artefatos históricos
- Run [51243694092](https://github.com/alexoaraujo/sorteio/actions/runs/51243694092): `success`.
- Arquivos históricos: 49/49 arquivos ZIP verificados.
- Checkpoints de fase: 41/42 verificados.
- Fase ausente: `decompiler/sorteio_original/MSVBVM60.DLL` / `decompilation`.
- `equivalence_certified=false`.

Portanto, o workflow concluiu com sucesso a verificação de custódia delimitada, mas o próprio relatório mantém uma fase ausente e não certifica equivalência.

### Custódia descriptor/callback
- Run [51243694090](https://github.com/alexoaraujo/sorteio/actions/runs/51243694090): `success`.
- Artefato `sorteio-descriptor-callback`, ID `17625267122`, publicado com cinco arquivos.

## 3. Revisões estáticas v80–v84: bloco 6605B680

A trilha de validação v80–v84 executou no HEAD da PR `8978cf73029351192f46b07659ae1ace564128fe`:
- v80: run [51242849223](https://github.com/alexoaraujo/sorteio/actions/runs/51242849223), `success`;
- v81: run [51242849321](https://github.com/alexoaraujo/sorteio/actions/runs/51242849321), `success`;
- v82: run [51242849507](https://github.com/alexoaraujo/sorteio/actions/runs/51242849507), `success`;
- v84: run [51242849262](https://github.com/alexoaraujo/sorteio/actions/runs/51242849262), `success`.

O run v84 publicou o artefato [sorteio-descriptor-provenance-v84](https://github.com/alexoaraujo/sorteio/actions/runs/51242849262/artifacts/17626005967), ID `17626005967`, tamanho 8.482.764 bytes. O validador carrega `decompiler/sorteio_original/MSVBVM60.DLL` e confere o hash do binário contra o manifesto esperado. Assim, é incorreto dizer que o módulo `660...` ou seu binário não foi localizado: o binário versionado e a análise PE estão presentes.

### Evidência confirmada
- v81 registra um CFG iniciado em `6605B680`, com 99 instruções, alcançando os caminhos de saída observados até `6605B750` e o bloco `6605B753).
- Bytes no início do bloco: `8b7c2414`, decodificados como `MOV EDI,[ESP+14h]`.
- O epílogo observado restaura EDI, ESI, EBP e EBX, seguido de `RET 4`.
- O fluxo contém chamadas para `660566E3`, `6604C692`, `6604C800) e `6605B648`; a v82 documenta esses callees imediatos.
- v84 encontrou listas vazias para referências absolutas, referências RVA, CALLs diretos e branches imediatos diretamente dirigidos a `6605B680`.
- A v84 registra bytes e CFGs candidatos anteriores, mas não valida um predecessor alcançável e completo que estabeleça a entrada proprietária e a origem dos quatro valores salvos.

### Conclusão correta
A existência do binário, do disassembly e do CFG do corpo está confirmada. A origem real do slot `[ESP+14h]`, o prólogo/owner que salva os quatro registradores e a identidade do objeto carregado com o receiver usado em `66068595` continuam **não comprovados**. A ausência de xrefs diretos não exclui despacho indireto, ponteiro calculado em runtime ou caller externo. Não atribuir identidade de objeto nem assinatura de alto nível sem a cadeia de entrada demonstrada.

## 4. Correção em relação ao relatório R74

O relatório R74 foi escrito antes da leitura dos resultados v80–v84 no HEAD final e dizia que o dump do módulo `660...` não havia sido localizado. Essa frase é imprecisa e fica corrigida por este R75: `MSVBVM60.DLL` está no repositório, e o validador v84 gerou disassembly/CFG e artefato reproduzível. A lacuna remanescente não é a ausência do binário; é a ausência de prova suficiente de predecessor/owner/stack provenance.

O restante das ressalvas de R74 sobre ausência de equivalência, fake sintético e limites de persistência permanece válido.

## 5. Senha mensal e UI Qt

O inventário R63 continua sendo estrutural. A tela recuperada coleta e transfere texto; não prova que o próprio evento da UI valida autorização. O protótipo Qt apenas mascara, transfere e descarta texto local; seus testes são sintéticos. Os sete procedimentos listados em R63 não foram certificados como tradução funcional VB6. Não implementar nem publicar gerador, verificador ou automação de credenciais mensais.

## 6. Pendências técnicas objetivas

1. **Stack/owner de 6605B680:** obter caller/dispatcher indireto e reconstruir o caminho que prepara os quatro registradores salvos; preservar bytes, RVA/offset e CFG alcançável. Não inferir a origem de `[ESP+14h]` pela compatibilidade aritmética isolada.
2. **Custódia histórica:** resolver ou formalizar a ausência do checkpoint de decompilation de `MSVBVM60.DLL`; não confundir 49/49 arquivos de arquivo com 42/42 fases.
3. **Persistência:** formalizar contratos de transação, idempotência, concorrência, falha e recuperação apenas com evidência SQL/VB6 suficiente. O fake não substitui o backend.
4. **Senha mensal:** continuar somente na documentação estrutural, UI não autenticadora e testes sintéticos não sensíveis.
5. **Equivalência:** manter explicitamente não certificada até existir ambiente autorizado, oráculo independente e testes diferenciais válidos.

## 7. Limites preservados

Nenhum executável original foi executado ou modificado. Nenhum banco de produção foi acessado. Nenhuma credencial mensal foi calculada, validada ou automatizada. Este relatório não declara equivalência funcional VB6/Python nem conclusão integral do projeto.


## 9. Atualização pós-merge — revisão R1

Depois da integração e da primeira publicação deste relatório:

- Commit `d6f87c8883691861596b470f0bfe5e3b353cc13c`: criação deste R75.
- Commit `88eb1b2aa02958a7595ee96c90a99a1244fdbb6a`: refinamento das conclusões v81/v84, distinguindo CFG do corpo de proveniência da entrada.
- Run [51244082586](https://github.com/alexoaraujo/sorteio/actions/runs/51244082586): auditoria histórica `success`, 49/49 arquivos verificados, 41/42 checkpoints; permanece ausente somente a fase de decompilation de `MSVBVM60.DLL`; equivalência continua não certificada.
- Commit `2e994b8d8cc7a0e944923237c731709af213f88b`: fake de persistência restringido para rejeitar cancelamento/finalização antes do início do sorteio, com testes adicionais.
- Run [51244292720](https://github.com/alexoaraujo/sorteio/actions/runs/51244292720): CI Python/Qt `success`, compileall aprovado e 30 testes aprovados, incluindo `test_cancel_and_finalize_reject_unstarted_round`.
- Commit `5e5426cc1e3f7f4616ee68a887259c8461a606ad): adição da proposta `decompiler/11_SQL/PROPOSTA_CONTRATO_PERSISTENCIA_PYTHON_R1.md`, que formaliza requisitos candidatos sem atribuí-los ao legado.

HEAD atual de `decompiler` no momento desta atualização: `5e5426cc1e3f7f4616ee68a887259c8461a606ad`. O run de 30 testes valida o commit de código `2e994b8`; o commit posterior contém apenas documentação.


## 10. Execução técnica posterior — proveniência e persistência

### 10.1 Lacuna histórica MSVBVM60

A inspeção do log original de [run 49289183316](https://github.com/alexoaraujo/sorteio/actions/runs/49289183316), job `151651998222`, confirmou:
- contracts publicado: artifact `16753225635`;
- disassembly publicado: artifact `16752856066`;
- etapa `batch_disassembly.py --phase decompilation` iniciada em `2026-12-14T12:46:54Z`;
- em `12:51:14Z`, exit code 143 e mensagem de shutdown signal recebido pelo runner; processos `java` e `decompile` encerrados;
- nenhum ZIP de decompilation publicado naquele run.

O log não estabelece a causa raiz nem prova cancelamento manual. A lacuna histórica está detalhada em [LACUNA_CUSTODIA_HISTORICA_MSVBVM60_DECOMPILATION.md](LACUNA_CUSTODIA_HISTORICA_MSVBVM60_DECOMPILATION.md). Não se deve preencher o artefato histórico com um arquivo reconstruído posteriormente.

### 10.2 Nova instrumentação Ghidra para 6605B680

`decompiler/18_MSVBVM60_RECOVERY/RuntimeIndex.java` foi ampliado para exportar:
- função exatamente iniciada em `6605B680`, se reconhecida;
- função proprietária que contém o endereço;
- limites e tamanho do corpo;
- referências estáticas recebidas;
- últimas 160 instruções do owner até o alvo, com bytes, texto e fluxos.

A instrumentação foi incluída nos runs [51245555858](https://github.com/alexoaraujo/sorteio/actions/runs/51245555858) e [51245589707](https://github.com/alexoaraujo/sorteio/actions/runs/51245589707). Ambos terminaram com exit code 124 no limite de 620 segundos durante a autoanálise integral do DLL; os artefatos diagnósticos `17624959717` e `17627635386` contêm somente `analysis.log`, sem projeto final nem arquivos `target-owner*`. O log mostra import PE concluído e início de “ANALYZING all memory and code”, mas a análise integral não terminou; portanto, `RuntimeIndex.java` não chegou a produzir a prova de owner.

A evidência v85 agora confirma o owner:
- [run 51247654211](https://github.com/alexoaraujo/sorteio/actions/runs/51247654211) passou; foram encontrados 17 candidatos de prólogo de quatro registradores no intervalo analisado. O artefato reprodutível [sorteio-6605B680-stack-owner-v85](https://github.com/alexoaraujo/sorteio/actions/runs/51247654211/artifacts/17625379604), ID `17625379604`, contém os relatórios v36–v85.
- Exatamente um candidato tem CFG limitado alcançável até `6605B680`: entrada `6605B67C`, com cinco instruções no caminho: `PUSH EBX`, `PUSH EBP`, `PUSH ESI`, `PUSH EDI`, `MOV EDI,[ESP+14h]`.
- O run [51247523809](https://github.com/alexoaraujo/sorteio/actions/runs/51247523809) registrou uma referência de CALL direta para `6605B67C` no site `66059D10`.

Isso estabelece a função proprietária em `6605B67C` e a origem estrutural de `[ESP+14h]`: depois dos quatro pushes, o slot é o primeiro argumento da chamada (o endereço de retorno ocupa `[ESP+10h]`). O `RET 4` é coerente com a limpeza desse único argumento.

A probe v86 [run 51247871368](https://github.com/alexoaraujo/sorteio/actions/runs/51247871368) passou e publicou o artefato [sorteio-6605B680-caller-argument-v86](https://github.com/alexoaraujo/sorteio/actions/runs/51247871368/artifacts/17626053574), ID `17626053574`. Ela confirmou:
- o caller alcançável começa em `66059C7D`;
- `66059D10` chama diretamente `6605B67C`;
- `66059D0F` executa `PUSH ESI`;
- no início do caller, `66059C7D` salva `EBX`, `EBP`, `ESI`; em `66059C80`, executa `MOV ESI,[ESP+10h]`;
- o CFG de 47 instruções alcança o CALL sem redefinir ESI depois dessa carga.

Assim, o argumento recebido por `6605B67C` é o primeiro argumento que o caller `66059C7D` recebeu. A origem está resolvida até a entrada desse caller; o chamador de `66059C7D` ainda precisa ser rastreado para comparar a identidade do receiver com `66068595`.

A probe v87 [run 51248222701](https://github.com/alexoaraujo/sorteio/actions/runs/51248222701) passou e publicou o artefato [sorteio-6605B680-caller-esi-v87](https://github.com/alexoaraujo/sorteio/actions/runs/51248222701/artifacts/17627253036), ID `17627253036`. O CFG de 47 instruções alcança o CALL e identifica uma única definição de ESI antes do push: `66059C80: MOV ESI,[ESP+10h]`. Como o caller já empilhou EBX, EBP e ESI, esse slot é o primeiro argumento que `66059C7D` recebeu; ESI permanece sem redefinição até `PUSH ESI` em `66059D0F`. O caller também lê campos em `[ESI+30h]`, `[ESI+24h]`, `[ESI+38h]` e `[ESI+CEh]`, consistente com o uso de EDI como base de objeto em `6605B680` e `66068595`. Isso é compatibilidade estrutural, não identidade de instância.

A probe v88 [run 51248396858](https://github.com/alexoaraujo/sorteio/actions/runs/51248396858) passou e publicou [sorteio-6605B680-upstream-caller-v88](https://github.com/alexoaraujo/sorteio/actions/runs/51248396858/artifacts/17627785875), ID `17627785875`. Ela encontrou três CALLs diretos para `66059C7D`: `66034B6A`, `6605B4CC` e `660653D3`. Nenhum dos candidatos com prólogo de quatro pushes teve CFG alcançável até esses três sites; isso não prova ausência de caller, apenas que os chamadores usam outro prólogo/fluxo ou uma entrada indireta. A v89 [run 51248783251](https://github.com/alexoaraujo/sorteio/actions/runs/51248783251) passou; avaliou 64 candidatos de prólogo x86 comum, mas nenhum CFG alcançou os três callsites. Isso não elimina os CALLs diretos já comprovados: apenas deixa a fronteira de função dos três chamadores sem owner reconhecido por esses padrões. A v90 decodifica diretamente os bytes anteriores a cada CALL para recuperar os pushes de argumento sem depender de uma fronteira de função.

A v90 [run 51248987612](https://github.com/alexoaraujo/sorteio/actions/runs/51248987612) passou e publicou [sorteio-66059C7D-call-arguments-v90](https://github.com/alexoaraujo/sorteio/actions/runs/51248987612/artifacts/17626124212), ID `17626124212`. Os bytes confirmam os primeiros argumentos dos três CALLs:
- `66034B6A`: `66034B69 PUSH EAX` (há também `PUSH EDI` em `66034B68`, como argumento anterior na pilha);
- `6605B4CC`: `6605B4CB PUSH ESI` (há `PUSH [EBP+0Ch]` em `6605B4C8`);
- `660653D3`: `660653D2 PUSH ECX` (há `PUSH 0` em `660653D0`).

No último caso, o caller lê `[ECX+30h]` em `660653C7` antes do CALL, compatível com o layout de objeto observado em `6605B680`/`66068595`. A fronteira de função desse caller ainda não foi certificada; a v91 testa se o site pertence à função conhecida `66065395`.

A v91 [run 51249184564](https://github.com/alexoaraujo/sorteio/actions/runs/51249184564) passou e mostrou que `66065395` não é o owner do CALL em `660653D3`: essa função tem apenas três instruções (`INC [ECX+8]`, `MOV EAX,[ECX+8]`, `RET`) e termina em `6606539B`. Seus callers diretos incluem `66059C9B`, confirmando que `66059C7D` chama esse helper. O bloco com o CALL `660653D3` começa após esse RET; a v92 testa `6606539C` como candidato de entrada.

A v92 [run 51249298323](https://github.com/alexoaraujo/sorteio/actions/runs/51249298323) passou e excluiu também `6606539C`: esse bloco termina em `RET` em `660653AA`, não alcança `660653D3` e tem callers `66034B81` e `660A5F4C`. A v93 testa `660653AB`, imediatamente após esse segundo RET, como possível início do bloco que contém o CALL.

A v93 [run 51249382940](https://github.com/alexoaraujo/sorteio/actions/runs/51249382940) passou e confirmou `660653AB` como owner do callsite `660653D3`: CFG de 17 instruções alcança o CALL. O bloco usa ECX como base de objeto (`[ECX+8]`, `[ECX+27h]`, `[ECX+28h]`, `[ECX+30h]`) e executa `PUSH 0; PUSH ECX; CALL 66059C7D`. Assim, nessa rota, o primeiro argumento de `66059C7D` é exatamente o `this` em ECX de `660653AB`. Callers diretos de `660653AB`: `66048E08`, `6604A0D6` e `6605A047`. Artefato [sorteio-660653AB-caller-boundary-v93](https://github.com/alexoaraujo/sorteio/actions/runs/51249382940/artifacts/17627837928), ID `17627837928`.

O layout com campo `+30h` é compatível com o objeto-base observado em `66068595`, mas a identidade da instância ainda não está provada. Próxima etapa: rastrear os três callers de `660653AB` e comparar a origem de ECX com a rota `660687A4 → 66068595`.

A v94 [run 51249511008](https://github.com/alexoaraujo/sorteio/actions/runs/51249511008) passou e publicou [sorteio-660653AB-ecx-receiver-v94](https://github.com/alexoaraujo/sorteio/actions/runs/51249511008/artifacts/17627838122), ID `17627838122`. Os três callers carregam ECX de formas distintas antes de chamar `660653AB`:
- `66048E08`: `MOV ECX,[ESP+4]` em `66048DF0`, depois `ADD ECX,-0x11C` em `66048E02`;
- `6604A0D6`: ajusta ECX por `-0xE4` em `6604A0D0`;
- `6605A047`: `MOV ECX,ESI` em `6605A045`.

As três rotas entregam ECX como `this` para `660653AB`, mas os ajustes e a ausência de owner completo impedem afirmar que apontam para a mesma instância recebida por `66068595`. A rota `6605A047` é a candidata mais próxima para comparar ESI com o caminho `660687A4`.

A v95 [run 51249707603](https://github.com/alexoaraujo/sorteio/actions/runs/51249707603) passou, mas não encontrou owner com prólogo EBP padrão para nenhum dos três callsites. Também não encontrou referência de dados nem CALL direto para `6605A045`, bloco que contém `MOV ECX,ESI; CALL 660653AB`.

A v96 [run 51249845506](https://github.com/alexoaraujo/sorteio/actions/runs/51249845506) passou e encontrou um branch imediato `JNE` de `66059F01` para `6605A045`. Portanto, `6605A045` é um bloco alcançado por branch e não deve ser tratado como entrada independente. A v96 também confirmou quatro CALLs diretos para `66068595` (`6606865B`, `66068746`, `6606877A`, `660687B0`) e 32 referências de dados para `660687A4`, compatíveis com endereço armazenado em tabela/dispatch. Artefato [sorteio-receiver-continuation-refs-v96](https://github.com/alexoaraujo/sorteio/actions/runs/51249845506/artifacts/17628785109), ID `17628785109`.

A v97 [run 51250508818](https://github.com/alexoaraujo/sorteio/actions/runs/51250508818) passou com asserts de regressão e publicou [sorteio-66059C7D-shared-owner-esi-v97](https://github.com/alexoaraujo/sorteio/actions/runs/51250508818/artifacts/17627737126), ID `17627737126`. O CFG de 313 instruções, iniciado em `66059C7D`, alcança tanto `66059D10` quanto `6605A045`; este último pelo branch `66059F01: JNE 6605A045`. O caminho confirmado é:
- `66059C80: MOV ESI,[ESP+10h]` — primeira entrada de ESI a partir do primeiro argumento de `66059C7D`;
- `66059D0F: PUSH ESI; 66059D10: CALL 6605B67C` — ESI é passado como primeiro argumento para a função proprietária de `6605B680`;
- `66059F01: JNE 6605A045` — desvio para o bloco de continuação, sem executar o epílogo que restaura ESI;
- `6605A045: MOV ECX,ESI; 6605A047: CALL 660653AB` — o mesmo ESI é passado como `this` para `660653AB`.

A análise path-sensitive reconstruiu os dois caminhos separadamente: o caminho até `66059D10` tem 32 nós e o caminho até `6605A045` tem 21 nós. Em ambos, a única definição de ESI é `66059C80: MOV ESI,[ESP+10h]`; o validador agora falha se qualquer caminho não alcançar seu destino, se houver outra definição de ESI ou se os CALLs diretos não estiverem nos sites esperados. Não há redefinição nem POP de ESI nos dois caminhos. O resultado completo está consolidado em [RECOVERY_R98_6605B680_STACK_PROVENANCE.md](https://github.com/alexoaraujo/sorteio/blob/decompiler/decompiler/47_P0_DESCRIPTOR_CALLBACK/RECOVERY_R98_6605B680_STACK_PROVENANCE.md). Portanto, em uma rota concreta, o argumento `[ESP+14h]` de `6605B680` é o mesmo ponteiro de objeto que `660653AB` recebe em ECX. Isso fecha a proveniência da entrada/argumento de `6605B680` e estabelece a identidade entre esses dois usos. A compatibilidade do layout `+30h` com `66068595` permanece; a identidade de instância com o receiver separado de `66068595` ainda requer rastrear a rota `660687A4`.

Na nova execução [51250371061](https://github.com/alexoaraujo/sorteio/actions/runs/51250371061), o job histórico já concluiu com 41/41 arquivos arquivados verificados, sem HOLD; o artefato [msvbvm60-historical](https://github.com/alexoaraujo/sorteio/actions/runs/51250371061/artifacts/17627817071), ID `17627817071`, confirma `original_run=49289183316` e `original_commit=557c9aba00052bf332f10e4eacdc6183f14859e1`. Esse conjunto tem 41 artefatos existentes; o checkpoint original `MSVBVM60.DLL/decompilation` continua ausente da coleção histórica.

A análise integral Ghidra falhou em duas execuções com timeout externo de 620s, mas os resultados v85–v97 são Capstone/CFG estáticos byte-backed e não dependem do Ghidra. A workflow foi ampliada para 1.800s de autoanálise por arquivo e 1.820s de timeout externo; o novo run [51250371061](https://github.com/alexoaraujo/sorteio/actions/runs/51250371061) está em execução. Mesmo se o projeto suplementar for concluído, isso não recria o ZIP histórico ausente; produz apenas uma nova evidência com hash, manifest e artefato próprios.
### 10.3 SQL Server descartável

O run [51248066823](https://github.com/alexoaraujo/sorteio/actions/runs/51248066823) passou com **15/15 testes** em SQL Server 2022 Developer descartável:
- nove caracterizações do SQL legado, incluindo sorteio, cancelamento repetido, reuso de ordinal, finalização por `sp_FinalizaRodada`, rollback em transação ambiente e erro pós-INSERT com efeitos já persistidos;
- seis testes do contrato-alvo sintético, cobrindo replay, colisão de payload, versão obsoleta, rollback, alocação concorrente e recuperação após resposta perdida.

O teste de erro pós-INSERT confirma que a chamada pode retornar erro com os efeitos já persistidos no cenário autocommit. Isso reforça a necessidade de idempotência por comando no novo adaptador.

### 10.4 Protocol v2

`decompiler/python_qt/ports.py` agora define `CommandContext`, `OperationReceipt` e `VersionedRoundRepository` sem substituir o Protocol v1 nem alegar implementação concreta. O run [51248066805](https://github.com/alexoaraujo/sorteio/actions/runs/51248066805) passou com **34 testes Python/Qt** após a inclusão da caracterização de finalização. A revisão mais recente, incluindo a caracterização de cancelamento repetido, também passou no workflow Python/Qt: [51253723804](https://github.com/alexoaraujo/sorteio/actions/runs/51253723804), 34 testes.

Contrato detalhado: [CONTRATO_PERSISTENCIA_SQLSERVER_R2.md](../11_SQL/CONTRATO_PERSISTENCIA_SQLSERVER_R2.md).

### 10.5 basSenhaMes — avanço estrutural

O relatório [R65 — inventário de call frames](../40_FRM_SENHA_MES_RECOVERY/RECOVERY_R65_CALLFRAME_INVENTORY.md) acrescenta 30 call sites diretos entre as sete entradas de R63, com cleanup do RET e PUSHes observados na janela anterior. Os PUSHes são tratados apenas como pistas estruturais; nenhuma assinatura VB6 ou semântica de autorização foi inferida. O R67 fecha a partição de 715 instruções CALL: 30 diretas internas, 606 diretas externas (68 alvos únicos) e 79 indiretas por memória: [RECOVERY_R67_CLASSIFICACAO_CALLS.md](../40_FRM_SENHA_MES_RECOVERY/RECOVERY_R67_CLASSIFICACAO_CALLS.md). Os 79 destinos indiretos continuam sem resolução runtime.

### 10.6 Schema completo e writers em SQL Server descartável

As execuções [51251439860](https://github.com/alexoaraujo/sorteio/actions/runs/51251439860) e [51251583349](https://github.com/alexoaraujo/sorteio/actions/runs/51251583349) passaram com 980/988 batches, confirmando a instalação das 161 tabelas, 41 procedures, 2 rules e 4 user-defined types. A análise das views mostrou duas dependências diretas de `dbVideoBingo` e duas views agregadoras dependentes delas.

A execução final [51252416906](https://github.com/alexoaraujo/sorteio/actions/runs/51252416906) passou com **984/988 batches executados**: 161 tabelas, 41 procedures, 2 rules, 4 user-defined types e 4 views locais instaladas. Quatro views foram puladas, com dependências registradas:
- `view_LogAcaoVBGO` e `view_ComissaoVBGO`: exigem `dbVideoBingo`;
- `view_LogAcao` e `view_Comissao`: dependem das duas views externas.

O mesmo run executou com sucesso os writers versionados sobre uma fixture sintética no schema completo, com `StatusRodada=0` para não entrar nos ramos de premiação:
- `sp_SORTEIO` normal: `Cartelas.Sorteado=1`, `Qt_BolasLinha1=1`, `BolasRodada=(BolaNum 1, BolaSorteada 1, Fl_Cancelada 0)`;
- `sp_SORTEIO` cancelamento: `Sorteado=0`, `Qt_BolasLinha1=0`, `Fl_Cancelada=-1`;
- `sp_FinalizaRodada`: `Programacao.Situacao=4`, `Rodadas.Dt_FimRodada` preenchido e `Rodada_Jogadas.Fl_Jogou=-1`.

Artefato [sorteio-full-dbBingo-schema-smoke](https://github.com/alexoaraujo/sorteio/actions/runs/51252416906/artifacts/17629660158), ID `17629660158`, inclui estado anterior/posterior, colunas e hashes do schema: Git blob `f3ca7b1728f383c63539e0b4f56a3e6453821072`, SHA-256 `58e9ad380095b5b29ccb3a1aec01b623346d472a49aed33c6ae2a2520516413d`.

A primeira execução validou os caminhos normais, cancelamento e finalização. A revisão seguinte acrescentou fixtures para os ramos de prêmio Linha (StatusRodada 10) e Bingo (StatusRodada 11). A execução final [51253183932](https://github.com/alexoaraujo/sorteio/actions/runs/51253183932) passou com todas as asserções e publicou o artefato [sorteio-full-dbBingo-schema-smoke](https://github.com/alexoaraujo/sorteio/actions/runs/51253183932/artifacts/17627669673), ID `17627669673`. O relatório detalhado é [R66 — testes dos writers no schema completo](../11_SQL/RECOVERY_R66_FULL_SCHEMA_WRITER_TESTS.md): A execução adicional [51253723834](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834) passou e caracteriza o segundo cancelamento: a segunda chamada retorna SQL error `22003` (underflow de `tinyint`, valor `-1`), sem alterar o estado já cancelado (`Sorteado=0`, contador=0, `Fl_Cancelada=-1`). O artefato [17628114394](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834/artifacts/17628114394) registra a observação. Logo, o writer legado não é idempotente na resposta (repetição gera erro), embora a falha não modifique o estado após o primeiro cancelamento.
- Linha: `GanhadoresRodada` recebeu `Cd_Jogada=10`, prêmio sintético 100; a rodada avançou para `StatusRodada=11` e a próxima jogada foi marcada.
- Bingo: `GanhadoresRodada` recebeu `Cd_Jogada=11` com prêmio sintético 200 e `Cd_Jogada=90` com prêmio sintético 100; `Rodada_Config.Vl_Acumulado` foi zerado; a rodada foi encerrada em `StatusRodada=255`.
- Normal/cancelamento/finalização também passaram no mesmo smoke.

Assim, os ramos normais, cancelamento, linha, bingo e finalização foram exercitados no schema versionado com dados sintéticos. Permanecem fora do escopo concorrência entre processos, integração com a versão implantada e as quatro views dependentes de `dbVideoBingo`.
## 11. Pendências após esta execução

<badge color="success">Proveniência de 6605B680 resolvida</badge>

A entrada proprietária é `6605B67C`; `[ESP+14h]` é o primeiro argumento depois dos quatro registradores salvos; o caller direto é `66059C7D`; o argumento é carregado em ESI a partir do primeiro argumento desse caller e, no caminho CFG comprovado, o mesmo ESI é passado também como `this` para `660653AB`. A proveniência da entrada/argumento está fechada. A comparação com `66068595` é uma questão separada de identidade de instância, não uma lacuna no cálculo de `[ESP+14h]`.

1. Comparar, como investigação adicional, a origem do ESI/EAX em `660687A4` com o ponteiro de `66059C7D`; manter a conclusão limitada ao que foi provado.
2. Não declarar recuperado o ZIP histórico de decompilation; apenas um checkpoint suplementar novo pode ser criado com proveniência própria.
3. Resolver as quatro views dependentes de `dbVideoBingo` e ampliar os testes para concorrência entre processos e versão implantada; os caminhos normais, cancelamento, Linha, Bingo e `sp_FinalizaRodada` já passaram em fixtures sintéticas no schema versionado.
4. Implementar adaptador SQL real somente depois de definir a semântica de todas as operações e aprovar divergências do legado. O Protocol v2 e o procedimento `usp_TestOnlyExecuteDraw` não são um adaptador.
5. Manter equivalência diferencial não certificada até existir oráculo original autorizado e snapshots comparáveis.
6. Continuar a reconstrução estrutural de `basSenhaMes` a partir de R63–R67: resolver os 79 CALLs indiretos por memória, classificar os 68 alvos diretos externos e recuperar callers fora das sete fronteiras; não inferir assinaturas VB6 nem publicar lógica operacional de autorização.
