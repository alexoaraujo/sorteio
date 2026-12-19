# AUD-AC-01 a AUD-AC-04 — reconciliação documental dos marcos e revisões

Data: 2026-12-19  
Branch: `decompiler`  
Escopo: checkpoints MARCO01–MARCO06, revisões REV31-E/REV32-BP/REV32-AB e marcos AC-R30/AC-R31.  
Regra: PASS de pipeline/artefato não é promovido a equivalência semântica.

## 1. MARCO01–MARCO06 — estado reconciliado

| Marco | Estado registrado | Evidência efetivamente declarada | Ressalva de auditoria |
|---|---|---|---|
| 01 — custódia do AlteraConfig | PASS no checkpoint | SHA-256 do PE coincide com o esperado; 65.536 bytes; PE32 x86; entry RVA dentro da imagem; CI PASS | `ci.artifact_content_independently_verified=false`; o artefato de CI não tem readback independente declarado. `semantic_equivalence=HOLD`. |
| 02 — desmontagem | PASS estrutural | 3/3 checkpoints de fase verificados; 4 archives e 33 manifest payloads verificados; readback independente; 18.779 instruções; 16.161 bytes com fronteira igual; 2.618 diferentes/sem correspondência; 3 focos não resolvidos | `semantic_recovery=PARTIAL`; não equivale a pseudocódigo completo nem a fonte recuperado. |
| 03 — base de conhecimento | PASS de indexação | 3.588 registros; SQLite integrity `ok`; CI e readback independentes; CSV/SQLite local e CI iguais; 29 chamadas Get/SaveSetting classificadas | 3 focos não resolvidos; `semantic_equivalence=false`. |
| 04 — COM/grafo | PASS estrutural | 297 arestas indiretas; 198 concordâncias de proprietário; CI/readback independentes; CSV e resumo CI iguais aos locais | 0 receptores confirmados; 0 mapeamentos de entrada de eventos confirmados; `semantic_equivalence=false`. |
| 05 — DSX/recuperação semântica | PARTIAL | 35 chamadas prioritárias; 14 chaves de Registro únicas; 3 grupos GUID; 6 candidatos de entrada de evento; 0 dispatches confirmados; CI geral PASS | Revisões 8–11 mantêm etapas 2, 4, 10 e 11 parciais; revisão 11 CI PENDING; nenhum consumidor global confirmado; sem equivalência semântica. |
| 06 — VB6/laboratório | BLOCKED | Preparação implementada; CI estático PASS e readback independente | VM Windows isolada e compilador VB6 licenciado não verificados; nenhuma compilação, execução original ou equivalência certificada. |

**Regra de leitura:** os PASS dos marcos 01–04 certificam apenas os seus escopos declarados. Não podem ser agregados para afirmar reconstrução funcional completa. MARCO05 permanece PARTIAL e MARCO06 BLOCKED.

## 2. MARCO05 — revisão das revisões 2–11

- Revisões 2, 3, 5, 7, 8, 9 e 10: CI PASS e readback independente declarado nos campos correspondentes.
- Revisão 4: evidência local de varredura literal/descritores; checkpoint não declara CI.
- Revisão 6: revisão local PASS; CI NOT_RUN.
- Revisões 8–10: continuam PARTIAL; etapas 2, 4, 10 e 11 não fechadas; zero consumidores globais confirmados.
- Revisão 11: PARTIAL, CI PENDING; `local_original_bytes_verified=false`; 11 callbacks/259 instruções/742 bytes e balanço normal de stack declarado, mas não há prova de mutação indireta, transferência excepcional completa ou validade de recursos.

O checkpoint principal MARCO05 tem `ci=PASS`, mas esse resultado não pode ser propagado para a revisão 11. A revisão 11 não é aprovada pelo CI geral do marco.

## 3. Revisões funcionais relacionadas

### REV31-E — User/Password

O relatório fecha estaticamente o ciclo:
- CRIPTO XOR com chave padrão `CCLSW` antes de SaveSetting;
- GetSetting recupera os valores;
- CRIPTO é aplicado novamente antes de atribuir Text aos controles;
- callsites e offsets são identificados.

Limite: teste runtime para ANSI estendido permanece pendente; a análise não certifica equivalência em execução.

### REV32-BP — persistência

- ordinais 681/689/690 resolvidos como rtcImmediateIf/rtcGetSetting/rtcSaveSetting;
- Conexao e EMail usam Registro VB6 sob HKCU;
- AppName de Conexao/EMail selecionado entre LOTO e LOTOMANIA, default LOTO;
- literal META.INI é AppName da API, seção LOTO, e não prova de arquivo físico;
- valor real de StrConexao e conteúdo efetivo do Registro original permanecem ausentes.

A divergência META.INI/LOTO no AlteraConfig versus META.INI/BINGO no consumidor Sorteio permanece pendente de reconciliação produtor/consumidor.

### REV32-AB — EVENT_SINK

Confirmados estaticamente:
- 25 registros em frmConfigura e 10 em frmVBGuard;
- 35 cabeçalhos com trio IUnknown comum;
- 6 callbacks não nulos e 29 nulos;
- seis destinos de callback identificados.

Pendente:
- criação/conexão dos sinks dentro de MSVBVM60.DLL;
- connection point/cookie/Unadvise;
- contagem e ordem runtime de AddRef/Release.

A estrutura do executável é confirmada; o ciclo interno do runtime não está fechado.

## 4. AC-R30/AC-R31 — correções aplicadas

### AC-R30
- array corrigido para 20 elementos, índices 0–19;
- dez pares alternados: índice par = nome; índice ímpar = endereço do campo;
- tabela de estado corrigida: não resta texto dizendo 19 posições;
- próxima etapa corrigida para AC-R32, pois AC-R31 já foi produzido.

### AC-R31
- busca textual negativa limitada aos fontes VB6 e reconstruções listadas;
- não prova ausência de xrefs no PE nem de consumidores no runtime/componentes externos;
- permanece PARTIAL e aponta corretamente para AC-R32.

## 5. Resultado AUD-AC

| Auditoria | Resultado |
|---|---|
| AUD-AC-01 — reconciliação MARCO01–06 | CONCLUÍDA DOCUMENTALMENTE, com ressalvas acima |
| AUD-AC-02 — correção documental AC-R30 | CORRIGIDA |
| AUD-AC-03 — consolidação REV31-E/REV32-BP/REV32-AB/AC-R30/R31 | CONSOLIDADA, sem promoção indevida |
| AUD-AC-04 — readback/hash dos arquivos de controle consultados | READBACK DE CONTEÚDO E BLOB SHA CONFIRMADOS; não equivale a revalidar os ZIPs históricos de cada CI |

## 6. Portão de continuidade

AC-R32 fica LIBERADO para investigação estática, mas deve começar somente por leitura dos artefatos PE originais já preservados e produzir novos xrefs reproduzíveis. Não deve alterar os binários nem inferir ausência por busca textual.

MARCO05 permanece PARTIAL. MARCO06 permanece BLOCKED. Equivalência funcional permanece NÃO CERTIFICADA.

**Preservação:** esta consolidação altera somente documentação e checkpoints. Não altera EXEs/DLLs, fontes reconstruídos, Registro Windows ou configuração de execução.


## 7. Complemento de auditoria — REV32-AC/AD

A listagem integral de arquivos de AlteraConfig revelou duas revisões adicionais relevantes que não estavam explicitadas na primeira versão desta consolidação. Foram lidas e incorporadas:

### REV32-AC — runtime EVENT_SINK

O documento analisa MSVBVM60.DLL PE32 x86, SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e. Identifica os exports EVENT_SINK QueryInterface/AddRef/Release/GetIDsOfNames/Invoke e um ciclo FindConnectionPoint/Advise/Unadvise para IID_IPropertyNotifySink.

Limite essencial: esse ciclo de connection point é especificamente IPropertyNotifySink e não prova a conexão dos eventos Click dos controles AlteraConfig. A identidade da cópia de runtime originalmente instalada também não é provada apenas pela compatibilidade PE/imports.

### REV32-AD — descritores, wrapper e dispatch

A revisão amplia a leitura do disassembly do runtime:
- identifica o IID privado DF0B3D60-548F-101B-8E65-082B2BD11904 no ramo especial EVENT_SINK;
- recupera wrapper de 0x18 bytes criado/localizado por 0x660C9A43, associado à interface original por identidade de ponteiro;
- recupera layout mínimo de descritor e tabelas de interface;
- esclarece GetIDsOfNames/Invoke: entry+0 é DISPID público; entry+4 é chave interna de dispatch, não endereço de callback;
- recupera dispatcher Automation e preparação/coerção de argumentos;
- separa outros caminhos Advise/cookies e estruturas TLS de stride 0x0C e lista stride 0x14 do wrapper EVENT_SINK.

Limite essencial: o binder que conecta os seis aux+0x18 do AlteraConfig ao descritor/tabela do runtime não está demonstrado; cookies individuais e Unadvise dos 35 controles continuam pendentes. A revisão explicitamente proíbe confundir cookies de IPropertyNotifySink ou de outros caminhos Advise com cookies dos controles.

### Correção de escopo

REV32-AC e REV32-AD devem ser considerados parte da consolidação de revisões relacionadas ao EVENT_SINK. Elas fecham mais detalhes estáticos do runtime, mas não promovem o ciclo de eventos do AlteraConfig a concluído. O estado continua PARTIAL quanto ao binder/cookies e runtime real.
