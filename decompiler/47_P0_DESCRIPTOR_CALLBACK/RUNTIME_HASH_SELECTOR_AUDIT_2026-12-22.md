# Revisão v37 — seletor de hash em runtime

Data: 2026-12-22  
PR: #18 — Draft  
Binário: `decompiler/sorteio_original/MSVBVM60.DLL`  
SHA-1: `794c35890febf980e4d86402a72bb58d83139110`

## Resultado

A global `0x6610EC38`, chamada indiretamente pelo helper `66008BF0`, contém zero no arquivo PE. A varredura das referências absolutas no código identificou 19 referências: duas escritas de inicialização e 17 chamadas indiretas `FF 15 [0x6610EC38]`.

A inicialização em `0x66004879` seleciona entre dois endereços de função, com base no valor de EBX:

- EBX = 0: grava `0x6600490E` no slot.
- EBX != 0: mantém/grava `0x66063D9D` no slot.

A sequência local é `TEST EBX,EBX`, gravação inicial de `0x66063D9D`, `JNE +0Ah` e gravação alternativa de `0x6600490E`. A interpretação é confirmada pelos bytes do PE e pela direção do salto. A origem semântica de EBX ainda não foi estabelecida.

## Variantes observadas

### Candidato A — 6600490E

A listagem limitada até o retorno mostra um laço orientado a bytes que consulta dados em `0x66019738`, rotaciona o acumulador à esquerda em dois bits e soma o byte transformado.

### Candidato B — 66063D9D

A segunda rotina também consulta dados em `0x66019738` e usa rotação/soma. O ramo especial compara o byte corrente com dois bytes endereçados por `[ESI + 0x661108B4]`; quando há correspondência, transforma o byte por uma segunda tabela indexada a partir de `0x661106B0`, usando `ESI << 8`, e retorna ao laço principal.

A constante `0x661108B4` aparece em dois operandos: uma escrita `[ECX + disp32]` e uma comparação `[ESI + disp32]`. Como os registradores-base são diferentes, a auditoria não presume alias nem interpreta esses bytes como uma variável global simples. A cadeia de inicialização de ECX/ESI e a proveniência dos dois bytes permanecem pendentes. Não é equivalente, com a evidência atual, à variante A.

## Evidência quantitativa

- Slot no PE: DWORD zero.
- Referências absolutas ao slot: 19.
- Chamadas indiretas pelo slot: 17.
- Escritas de seleção observadas: 2.
- Variantes de destino observadas: 2.

## Limites

1. O arquivo PE não revela qual valor de EBX será usado numa sessão específica.
2. A origem e o significado semântico de EBX permanecem desconhecidos.
3. Os nomes das rotinas são rótulos por endereço, não nomes exportados.
4. A análise não determina política de caixa, locale, normalização textual, identidade de token ou tratamento de colisões.
5. A constante `0x661108B4` foi observada como displacement com bases ECX e ESI; não há prova de alias entre os acessos.
5. Não houve execução de MSVBVM60.DLL, Sorteio.exe, COM, ADO, SQL ou qualquer fluxo de autorização.

## Validação automatizada

O script `validate_v37.py` reaproveita os gates v36 e acrescenta:
- integridade SHA-1 do DLL;
- bytes exatos da seleção condicional;
- confirmação do DWORD inicial zero;
- contagem de 19 referências e 17 chamadas indiretas;
- listagens Capstone limitadas das duas variantes até o retorno.

O workflow produz `report_v37.json`. O PASS do workflow atesta apenas o analisador estático, não equivalência em runtime.

## Estado P0

Este resultado fecha a existência de um seletor dinâmico e de duas implementações candidatas de hash no slot. Não fecha o valor efetivo do seletor em runtime, a semântica do comparador dependente de LCID, a identidade do contexto/registro, o receptor de `vtable+14h`, nem a proveniência do IStream. Objetivos 6/7/8/10 permanecem abertos ou parciais; 23 DSX continuam pendentes. PR #18 permanece Draft e não deve ser mesclado com base apenas nesta revisão.


## CI v37 — readback final

- Workflow: run `51008721903`, conclusão `success`.
- Head: `ec9eaa1ad09b3545fab57c0b72353a07c18bc089`.
- Artefato: `sorteio-descriptor-provenance-v37`, ID `17526275729`.
- SHA-256 do ZIP: `ed337755a1a2b1f45c07ffdd3817d2946c4bc39b9010f04a38f07242f10a7d5b`.
- Readback independente de `report_v37.json`: PASS; confirmou 19 referências, 17 chamadas indiretas, dois destinos selecionáveis, os dois contextos de displacement e o salto de retorno `66063DE3 -> 66063DBC`.

A aprovação cobre apenas a execução do analisador estático e a consistência dos bytes/listagens verificadas; não é validação dinâmica.


## Proveniência local de EBX — limite de alcance

O fragmento de inicialização a partir de `0x66004838` começa com `PUSH EBX; XOR EBX,EBX`. O registrador é testado em `0x66004879`. Entre a zeragem e o teste, a única chamada observada é a IAT em `0x66004848`, identificada na auditoria v36 como `KERNEL32!GetUserDefaultLCID`; pelo ABI Win32 x86, EBX é preservado pelo chamado. Portanto, no caminho sequencial normal desse fragmento, EBX permanece zero e a variante A (`0x6600490E`) é selecionada.

A varredura de chamadas rel32 encontrou um chamador direto em `0x66003D32`; não foram encontrados ponteiros absolutos para a entrada. A invocação direta confirma que o fragmento é alcançado estaticamente por esse caminho. Como o próprio fragmento zera EBX antes do teste, esse caminho seleciona a variante A. Outras invocações indiretas ou entradas alternativas não são excluídas; a variante B permanece um ramo presente no código, mas não há evidência de que seja selecionada em runtime.


## CI e readback da proveniência de EBX

- Workflow run `51009725203`: **success**, head `20bbfd84397073aa76299e22d7bab1b7e137f594`.
- Artefato `sorteio-descriptor-provenance-v37`, ID `17527300241`, SHA-256 `e07f03edc31e6d5b51595d1ba0c7429daafe20507067dddccf1c3d6c4f97de6c`.
- Readback de `report_v37.json`: a função candidata `66004838` tem um chamador rel32 direto em `66003D32`, dentro do owner CFG `66003A8C`; o callsite não empilha argumentos.
- O listing confirmou `PUSH EBX` em `66004838`, `XOR EBX,EBX` em `66004839`, chamada IAT `GetUserDefaultLCID` em `66004848` e `TEST EBX,EBX` em `66004879`.

Conclusão limitada: no caminho direto observado, EBX é zerado antes do teste e a variante A é selecionada. O resultado não exclui outras invocações indiretas nem demonstra comportamento de toda sessão runtime.


## CI final do head 47b87e0 — 22/12/2026

- Run `51009909073`: **success**.
- Head: `47b87e0e8db5720f153030cf08a107ceca671951`.
- Artefato: `sorteio-descriptor-provenance-v37`, ID `17526477311`.
- SHA-256 do ZIP: `e39ee2283e0870b88b20079b1164c2ba8303215691ffb265b87a1b0a840fdcde`.
- Readback de `report_v37.json`: PASS; confirmou 19 referências ao slot, 17 chamadas indiretas, entrada candidata `66004838`, chamador rel32 `66003D32`, owner CFG `66003A8C`, zeragem de EBX e teste em `66004879`.

A validação continua restrita ao analisador estático e à consistência dos artefatos; não executa a DLL nem prova comportamento runtime.


## Revisão complementar — guardas anteriores ao seletor (22/12/2026)

A leitura integral do listing de `66004838` revelou que a seleção em `66004879` não é alcançada incondicionalmente em toda entrada do inicializador. Antes do `TEST EBX,EBX` existem desvios condicionais:

- `6600483B`: compara `[0x6610EC3C]` com EBX;
- `66004844`: `JNE 66004897`, que salta sobre o seletor;
- `6600485B`: `JE 6601DB8B`;
- `66004864`: `JE 6601DB71`;
- `6600486B`: `JE 6601DB5D`;
- `66004873`: `JNE 6601DBA5`.

O validador foi ampliado para conferir os bytes exatos dessas guardas e incluí-las em `report_v37.json`. A conclusão correta fica restrita: **quando o fluxo chega a `66004879`, EBX já foi zerado em `66004839` e a variante A (`6600490E`) é escolhida**. Isso não prova que toda invocação do inicializador percorra esse bloco nem determina o comportamento dos caminhos que desviam antes dele. O chamador direto `66003D32` permanece confirmado.

Esta correção refina a conclusão anterior sem alterar os achados de 19 referências/17 chamadas indiretas ao slot. O gate continua estático e não executa a DLL.


## Revisão complementar — callsites de origem do arg5 (22/12/2026)

O validador v37 agora inclui janelas lineares limitadas e tails iniciados nos endereços de callsite já identificados para os três produtores do arg5 original. Readback do artefato do run 51110734107 (SHA-256 do ZIP: 75b6aa93dc3147e84d68aac9ac8ef1738ff3ed723de89bd611fe530875c58a56) confirmou:

- 66032935 chama 6605A425 e é alcançado pela janela linear iniciada em 660328DC;
- 66067598 chama 6605A425 e é alcançado pela janela linear iniciada em 6606752A;
- 6605AC87 chama 6605A11F, mas não é alcançado pela decodificação linear iniciada em 6605AA98; o tail do callsite confirma a instrução de chamada, não a conectividade do CFG até ela.

Essa diferença é importante: não classificar o terceiro callsite como inalcançável nem como comprovadamente conectado ao entry apenas por essa janela. A próxima análise deve recuperar os blocos básicos e os desvios que conduzem a 6605AC87, depois validar o estado de EBX no momento em que é passado como arg5. As janelas são auxiliares de revisão e não constituem prova de alias interprocedural ou identidade com child+74h.

## Revisão v38 — CFG dos produtores do argumento 5

O validador v37 foi estendido com uma travessia intraprocedural limitada de instruções alcançáveis, registrando arestas de branch e continuidade do chamador após CALL. O CI 51113070100 concluiu com sucesso. O artefato confirma:
- entrada 660328DC: alcança 66032935, que chama 6605A425;
- entrada 6605AA98: alcança 6605AC87, que chama 6605A11F;
- entrada 6606752A: alcança 66067598, que chama 6605A425.

O segundo caso não era recuperado pela desmontagem linear, mas é alcançado pelo CFG limitado. O resultado fecha apenas a conectividade intraprocedural na janela analisada. Não demonstra a origem semântica do argumento 5, alias entre bases/registradores, identidade do objeto com child+74h, nem o receptor concreto do callback +14h. As fronteiras de janela e o orçamento de instruções permanecem explícitos no relatório JSON; nenhum binário foi executado.

## Revisão v39 — origem imediata de arg5

Os slices de argumentos lógicos preservados no relatório v36 foram incorporados ao JSON v37/v38 como `arg5_source_evidence`. O quinto argumento dos callsites é carregado por: `6603292A PUSH [EBP-8]` para `66032935`; `6605AC7B PUSH EBX` para `6605AC87`; `6606758A PUSH [ECX+24h]` para `66067598`. Isso identifica a origem imediata do argumento na pilha, não o objeto/valor semântico. Permanecem pendentes a definição do local `[EBP-8]`, a origem de EBX e a proveniência do objeto-base ECX. Não inferir que os três valores sejam equivalentes ou que algum deles seja `child+74h`.

## Revisão v40 — cadeia imediata dos produtores de arg5

O relatório v37 agora inclui `arg5_provenance_chains`, com asserts de bytes para as instruções relevantes. Para `66032935`, arg5 é o conteúdo de `[EBP-8]`, cujo endereço foi passado ao helper `660327D8` como parâmetro de saída; o helper recebe também um campo obtido via `[ESI+58h]+7Ch`. Para `6605AC87`, arg5 é EBX, carregado de `[EAX+0Ch]` após `66062D15` ou, no caminho alternativo, após os helpers `6605C240`/`6605C3AC` por meio de `[EBP-0Ch]`. Para `66067598`, arg5 é `[ECX+24h]`, com `ECX=[ESI+20h]` imediatamente antes do PUSH.

Essas cadeias estreitam a origem imediata, mas não identificam semanticamente os objetos, não provam alias entre caminhos e não ligam qualquer origem a `child+74h` ou ao receptor `+14h`. Os helpers e a proveniência dos objetos-base continuam como trabalho pendente. Nenhum binário foi executado.

## Revisão v41 — tabela serializada e nó de hash como fontes imediatas

O primeiro produtor foi aprofundado: `660327D8` lê o cursor `[ESI+14h]` e o buffer `[ESI+4]`, copia o registro para o buffer de saída e lê o byte seletor. No caminho não-`0xFF`, o endereço `0x66031F20 + 2*seletor` é gravado através do quinto argumento, que no chamador `660328DC` corresponde a `[EBP-8]` e é depois passado como arg5. A origem é, portanto, uma entrada da tabela estática indexada pelo fluxo serializado; a semântica dessa entrada segue aberta.

Para o segundo produtor, `66062D15` calcula bucket por `66008BF0`, compara chaves via `66008D09`, percorre nós pelo campo inicial e retorna o nó correspondente ou nulo. O chamador usa o campo `+0Ch` do nó como EBX/arg5. Um caminho alternativo carrega o mesmo deslocamento a partir de objeto obtido pelos helpers `6605C240`/`6605C3AC`; não foi provada equivalência do payload.

O validador fixa bytes dos pontos-chave e interrompe a análise na fronteira semântica: não atribui tipo ao registro serializado, não nomeia a entrada da tabela, não afirma identidade com `child+74h` e não conclui qual objeto recebe callback `+14h`.

## Revisão adicional — xrefs absolutas da tabela do seletor (22/12/2026)

O validador v37 agora registra todas as referências absolutas ao endereço-base candidato `0x66031F20` e salva os bytes de contexto. O readback do run `51127489589` (success), artefato `sorteio-descriptor-provenance-v37`, confirma:

- Uma referência absoluta ao endereço-base, no site de operando `0x66032834`.
- Contexto de bytes: `741f0fb6c18d0445201f03668b4d185f`.
- A referência corresponde ao cálculo de endereço após a leitura do byte seletor no helper `0x660327D8`.
- O relatório continua registrando 44 WORDs `0..43`, o byte zero separador em `0x66031F78` e início candidato de código em `0x66031F79`.

A busca de xrefs absolutas é um inventário, não prova exaustiva de referências calculadas/indiretas nem prova de validação upstream. O leitor ainda não contém comparação superior com `0x2B`; o domínio alcançável do byte serializado continua aberto. O artefato do run tem SHA-256 `13fbc3b3e73c3a2a5495dd4e150feb5c19eb692b47aecdc45797f0cee6638cb2`.

## Revisão adicional — helper compartilhado antes do leitor serializado (22/12/2026)

A revisão do alvo `0x660549E8` evita classificá-lo como construtor: o CFG intraprocedural limitado registra 75 instruções e 83 arestas, e o inventário encontra 25 CALLs diretos no módulo. O helper acessa campos em offsets `+0x04`, `+0x10`, `+0x14`, `+0x18`, `+0x20` e `+0x22` do objeto recebido, com ramificações e uma chamada indireta pela IAT em `0x66054A81`; os nomes/semântica desses campos e do destino IAT não são atribuídos nesta revisão.

Dois callsites se relacionam diretamente com o leitor `0x660327D8`:
- `0x66032624`: `PUSH EBX` em `0x6603261D` antes do helper; depois `PUSH EBX` em `0x66032639` como argumento 2 do leitor chamado em `0x6603263D`.
- `0x6603271B`: `PUSH EBX` em `0x6603271A` antes do helper; depois `PUSH EBX` em `0x66032731` como argumento 2 do leitor chamado em `0x66032735`.

O helper preserva EBX no próprio prólogo/epílogo (`PUSH EBX` em `0x660549EE` e `POP EBX` em `0x66054A66`). Portanto, nesses dois contextos o mesmo valor de registrador é encaminhado ao helper e em seguida ao leitor. Isso não prova que `0x660549E8` construa o objeto, não classifica os campos, não demonstra alias com o terceiro callsite `0x660328FF` e não fecha o domínio do seletor `0..43`.

Readback do run `51130852812` (success) validou as novas asserções de bytes e CFG. A análise continua estática, limitada e sem execução de PE/COM.


## Revisão v42 — CFG do produtor de EBX no segundo callsite arg5 (22/12/2026)

A revisão do produtor 6605AC87 foi ampliada para recuperar o CFG intraprocedural limitado do chamador candidato 6605AA98 até o callsite, além de inventariar callsites diretos dos helpers 66062D15, 6605C240 e 6605C3AC. O relatório JSON passa a preservar os contextos de chamada e os slices de bytes dos loads de payload.

O fluxo imediato conhecido permanece separado por ramo:

- Caminho de lookup: 66062D15 retorna em EAX um nó correspondente ou nulo; 6605ABC5 carrega EBX=[EAX+0Ch].
- Caminho alternativo: o valor local em [EBP-0Ch] é carregado em EAX em 6605AC15; 6605AC18 carrega EBX=[EAX+0Ch]. Os helpers 6605C240/6605C3AC aparecem na proveniência anterior do valor local, mas não se presume que entreguem payload equivalente ao lookup.
- Encaminhamento: 6605AC7B empilha EBX como quinto argumento antes do callsite 6605AC87.

A extensão valida por bytes os quatro pontos de carga/encaminhamento e exige que o CFG limitado alcance o callsite. Também registra xrefs e janelas dos helpers, sem seguir chamadas interprocedurais.

**Limite:** o mesmo deslocamento +0Ch em dois caminhos não prova identidade de tipo, instância, conteúdo ou equivalência. A origem de [EBP-0Ch], os valores retornados pelos helpers e o contrato do nó de hash continuam pendentes. A análise não estabelece relação com child+74h nem com o receptor do callback +14h.

O novo gate depende do CI do head atualizado; até o readback do workflow, esta revisão é uma extensão proposta do analisador, não uma validação concluída.


## Revisão v43 — fluxo de retorno do lookup e parâmetros de saída dos helpers

O readback do CFG v42 do chamador 6605AA98 recuperou 157 instruções e 172 arestas, sem esgotar o orçamento, alcançando o callsite 6605AC87. O caminho de lookup contém CALL 66062D15 em 6605ABB9; o EAX retornado é armazenado em [EBP-0Ch] em 6605ABC0. No ramo em que o retorno é não nulo, 6605ABC5 carrega EBX=[EAX+0Ch]. O ramo alternativo usa o endereço da mesma variável local como argumento de saída para os helpers.

Os callsites alternativos têm esta forma observável:
- 6605ABE8 chama 6605C240; antes da chamada, 6605ABDC/6605ABDF empilha o endereço de [EBP-0Ch].
- 6605AC06 chama 6605C3AC; antes da chamada, 6605ABFC/6605ABFF empilha o endereço de [EBP-0Ch].
- Depois do segundo helper, 6605AC15 lê EAX=[EBP-0Ch] e 6605AC18 carrega EBX=[EAX+0Ch].
- 6605AC7B empilha EBX como arg5 do callsite 6605AC87.

O analisador agora fixa por bytes a chamada do lookup, o armazenamento do retorno, os dois endereços de saída e as chamadas dos helpers. Também preserva os xrefs completos: 66062D15 tem nove callsites diretos no módulo, 6605C240 tem dois e 6605C3AC tem um; os contextos são emitidos no JSON.

**Conclusão limitada:** o segundo arg5 não provém de uma única fonte uniforme. O chamador primeiro tenta um lookup de hash; em um ramo alternativo, chama helpers recebendo por referência o endereço do local [EBP-0Ch]. Ambos os caminhos posteriormente leem o campo +0Ch do objeto apontado e encaminham o valor em EBX. A igualdade de deslocamento e o uso do mesmo local não provam equivalência dos objetos, payload ou semântica dos helpers. Não há identidade demonstrada com child+74h ou com o receptor do callback +14h.

CI: run 51136421333, job 157920388526, conclusão success. O artefato sorteio-descriptor-provenance-v37 (ID 17580526363) foi produzido; SHA-256 do ZIP: 55af95d0db5c7c93ffb7e6866858290eb208e0111a24dec0faa3cabfb9a308c4. O run valida o analisador estático v42 e seus asserts de bytes/CFG, não execução dinâmica nem equivalência dos helpers.


## Readback CI da revisão v43

- Run 51136679463, job 157921284587: success.
- Head analisado: f1870fc8d28460c66311d4c7b9f2e83c2da5c564.
- O relatório JSON confirma CFG de 157 instruções/172 arestas, chegada ao callsite 6605AC87 e orçamento não esgotado.
- Xrefs diretas: 66062D15 em nove callsites; 6605C240 em dois; 6605C3AC em um.
- O JSON confirma a captura do retorno de 66062D15 em [EBP-0Ch], o ramo de load EBX=[EAX+0Ch] e os dois callsites que passam o endereço de [EBP-0Ch] aos helpers alternativos.
- Artefato 17581545016; SHA-256 do ZIP: d50c0f89f61799dc7f02ad1c8353e149c8e50b4014aa4a6fc3c236f2b64df159.

Runs de documentação posteriores: 51136717162 e 51136744235 também concluíram success nos commits que atualizaram o relatório e o README. A aprovação valida o analisador estático e as asserções de bytes/CFG; não executa os helpers nem resolve a semântica dos objetos.


## Revisão v44 — CFGs limitados dos helpers alternativos

O validador passou a emitir CFG intraprocedural e listagem linear limitados para os helpers 6605C240 e 6605C3AC, os dois destinos do ramo alternativo do produtor de arg5. Cada janela tem limite explícito e orçamento de 192 instruções; chamadas externas não são seguidas. Os resultados são registrados em hash_payload_alternate_helper_cfgs e hash_payload_alternate_helper_linear no JSON.

O objetivo desta expansão é identificar os acessos locais e os limites de fluxo de cada helper antes de atribuir qualquer contrato. A existência de uma saída por referência nos callsites foi observada, mas não se deve inferir que o helper preencha um objeto de determinado tipo, que retorne um nó de hash, ou que produza o mesmo payload do lookup 66062D15. A extensão aguarda CI.


## Revisão v45 — estrutura interna dos helpers alternativos

A listagem/CFG dos helpers revela diferenças internas que impedem tratá-los como um único caminho equivalente:

- 6605C240 recebe o primeiro argumento em ESI e o quarto em EDI; zera o DWORD apontado por EDI em 6605C255. Após validar/obter um campo em [arg1+3Ch], chama 66062D15 em 6605C29C e grava EAX no endereço apontado por EDI em 6605C2A3. A rotina contém outras consultas a 66062D15 e chamadas auxiliares antes de retornar.
- 6605C3AC recebe o terceiro argumento em EBX e zera o DWORD apontado por EBX em 6605C3BA. No caminho observado, calcula comprimento de uma entrada textual, prepara um buffer temporário, chama a IAT em [0x66001998] em 6605C403 e depois chama 6605C433 em 6605C420.

O validador fixa os bytes das instruções acima e mantém CFGs limitados separados: 6605C240 (142 instruções/154 arestas) e 6605C3AC (58 instruções/60 arestas), ambos sem esgotar o orçamento e alcançando seus RETs locais. A chamada indireta de 6605C3AC não foi resolvida para nome de API; não se atribui semântica de COM ou tipo ao objeto sem análise adicional.

**Conclusão:** 6605C240 contém consulta explícita à mesma rotina hash 66062D15 e escreve o resultado em um ponteiro de saída; 6605C3AC tem uma estrutura diferente, com buffer temporário e chamada indireta. Isso refina a proveniência do arg5 alternativo, mas não prova que o payload resultante seja equivalente ao nó do lookup primário, nem que qualquer um deles seja child+74h ou receptor do callback +14h. CI desta revisão pendente.


## Revisão v46 — seguimento do helper aninhado 6605C433

O helper 6605C3AC chama diretamente 6605C433 em 6605C420. O analisador foi ampliado para recuperar CFG intraprocedural limitado de 6605C433 e inventariar seus callsites diretos. O relatório mantém a fronteira do helper e não atribui tipo ao objeto nem semântica à chamada indireta em 6605C403. CI pendente.


## Readback CI das revisões v45–v46

- Run 51137203997, job 157923086409: success; validou os CFGs e asserts dos helpers 6605C240 e 6605C3AC. O readback confirmou 142 instruções/154 arestas para 6605C240 e 58 instruções/60 arestas para 6605C3AC, ambos com RET alcançado e orçamento não esgotado. Artefato 17580967360; SHA-256  do ZIP: e5b8ea047c5840709771ec839dc5428b1bc24db33c13a11e603d51db6e203cc8.
- Run 51137359923, job 157923625290: success; validou o seguimento de 6605C433. O CFG contém 97 instruções/101 arestas, alcança RET em 6605C4C4 e não esgota o orçamento. Foram observadas oito chamadas no recorte, incluindo duas chamadas indiretas por [ECX+8]; os alvos/objetos dessas chamadas indiretas não foram resolvidos. O único xref CALL direto para 6605C433 encontrado é 6605C420. Artefato 17578154846; SHA-256 do ZIP: 8056ada6fafdc85f8a098bdfbd0ce172ce1496f9ae1aaa285e36d07448f0642b.

Os PASS validam somente os analisadores e os limites de CFG/listings. Não estabelecem tipo semântico, equivalência de payload, identidade COM ou receptor do callback.


### Correção de escopo da janela 6605C433

A primeira janela v46 terminava em 6605C540 e, portanto, não alcançava destinos de branch posteriores como 6605C6DC. Os números 97 instruções/101 arestas descrevem somente aquela janela parcial, não o CFG completo do helper. A revisão seguinte amplia o limite até 6605C740 e o orçamento para 384 instruções, para incluir os ramos internos alcançáveis e os retornos adicionais. Não interpretar o readback parcial v46 como função completa.


### Correção de escopo da janela ampliada 6605C433

O readback da janela 6605C433–6605C740 alcançou instrução em 6605C73A sem capturar o término desse caminho; portanto, mesmo a janela v47 ainda era parcial. O limite foi ampliado novamente até 6605C900 com orçamento de 512 instruções. A extensão só será classificada como cobertura suficiente se o readback demonstrar retorno(s) e ausência de orçamento esgotado; branches externos ao limite continuam sendo registrados como limitação.


## Revisão v47 — readback do CFG ampliado de 6605C433

O limite ampliado 6605C433–6605C900 foi executado no CI e recuperou 319 instruções e 347 arestas, sem esgotar o orçamento de 512 instruções. O maior endereço alcançado no CFG foi 6605C7D7; o retorno local alcançável registrado é 6605C4C4. O readback inclui caminhos que passam por 6605C6DC e 6605C7D7 e retornam ao epílogo comum; as chamadas indiretas por [ECX+8] e [0x660019F0] permanecem sem resolução de objeto/alvo.

CI: run 51137842791, job 157925298164, success. Artefato 17581160936; SHA-256 do ZIP: 906c17d078765d9497b10d1fc1a1451ead1ad4d2c76d33f19bdb74392fde5219. O resultado cobre a janela e CFG intraprocedural delimitados, não prova identidade COM nem semântica das chamadas indiretas.
