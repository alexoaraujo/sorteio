# Auditoria estática — contrato da hash table (continuidade P0)

Data: 2026-12-21  
Branch: `codex/p0-descriptor-provenance-20261216-v12`  
PR: #18 — `P0: fechar contrato de hash table entre registro do descritor e normalizador`  
Commit auditado: `db1e33f8317e3872c0ef55031c650be54d5bd74c`  
Workflow: `58-sorteio-descriptor-provenance.yml`, run `49949526356`, job `153957613095`.

## 1. Escopo e método

Esta revisão usa os limites de função e os registros de desmontagem x86 emitidos pelo workflow para o commit indicado. Foram conferidos os trechos de:

- `66008AF9` — wrapper de inserção;
- `66008B38` — núcleo da tabela;
- `66008BF0` — cálculo do índice/hash;
- `66008D09` — comparação de chaves;
- `66062D15` — consulta de token;
- `66008A3F` e `6600899A` — auxiliares de busca/inserção.

Nenhum executável, DLL, COM ou banco foi executado. As conclusões abaixo são estáticas e limitadas aos bytes/instruções registrados pelo job. A aprovação do workflow valida a execução do analisador, não a equivalência semântica nem o comportamento em runtime.

## 2. Evidência nova: função hash compartilhada

Em `66008B38`, o primeiro argumento identifica o objeto da tabela. A rotina obtém a base do vetor em `table+404h`, passa a chave para `66008BF0`, e usa o byte baixo do resultado como índice escalado por quatro:

- `66008B46`: endereço `table+404h`;
- `66008B55`: chamada a `66008BF0`;
- `66008B5E`: `movzx eax, al`;
- `66008B61`: leitura `[table_base + eax*4]`.

A rotina `66008BF0` chama uma função indireta por `[0x6610EC38]`, desloca o valor retornado 16 bits à direita, faz XOR entre o valor original e o deslocado e retorna o byte resultante em AL. Portanto, o seletor de bucket observado tem 8 bits (256 posições possíveis).

A rotina de consulta `66062D15` repete o mesmo padrão:

- calcula a mesma base `table+404h`;
- chama `66008BF0` com a chave recebida;
- usa `movzx eax, al`;
- lê `[table + eax*4]`.

**Conclusão estática:** inserção e consulta compartilham o mesmo helper de hash e o mesmo esquema de seleção de bucket. Isso é evidência mais forte que uma semelhança de nomes ou offsets.

## 3. Evidência nova: comparação e encadeamento

A consulta `66062D15` percorre os elementos do bucket e chama `66008D09` passando a chave procurada e a chave armazenada em `[node+4]`. Se o teste não encerra a busca, avança pelo ponteiro no início do nó (`[node]`) e repete o ciclo.

O núcleo `66008B38`, no caminho em que o bucket já contém um elemento, também chama `66008D09` com a chave recebida e a chave guardada em `[node+4]`, avançando pela ligação `[node]` no ciclo.

A rotina `66008D09` contém uma seleção condicional por um global em `0x6610E738`; no caminho observado, encaminha os dois argumentos a uma função indireta em `[0x66001068]`. O nome e o contrato completo dessa função indireta ainda não foram estabelecidos nesta revisão. Assim, não se afirma se a comparação é ordinal, sensível a maiúsculas, dependente de locale ou de outra política.

**Conclusão estática:** os caminhos de consulta e inserção usam a mesma rotina de comparação e percorrem uma estrutura encadeada por um ponteiro no início do nó. O campo `node+4` é usado como endereço da chave armazenada.

## 4. Contrato parcial do wrapper de inserção

`66008AF9` prepara três argumentos para `66008B38` e encaminha o resultado. Se a chamada retorna um nó, o wrapper atualiza campos adicionais do registro, incluindo bytes em `node+10h` e `node+14h`, além de um DWORD em `node+0Ch`.

Isso confirma que `66008B38` é o núcleo comum de seleção/inserção, enquanto `66008AF9` completa parte do registro associado. Não atribuímos significado nominal aos campos adicionais sem rastrear todos os produtores e consumidores.

## 5. Limites: o que esta revisão NÃO fecha

A análise acima não prova:

1. que `manager+24h` seja o mesmo endereço que `context+24h`;
2. que a chave em `node+24h` seja o token entregue por `6605AE3D`;
3. que o nó retornado por `6606DA5B` e publicado em `child+74h` seja a instância usada como argumento 5 em `6605A425`;
4. o destino efetivo de `record+14h` chamado indiretamente em `6605A310`;
5. que o HGLOBAL de `6607CBDE` derive do recurso `004283EC` ou chegue ao `IPersistStreamInit::Load` de `MSDERUN.DLL`;
6. os contratos pendentes de MethodLinks, dos 23 comandos DSX e da integração semântica do VB Decompiler.

Os nomes `manager`, `context`, `node` e `token` são rótulos de análise, não prova de identidade de objeto.

## 6. Readback do CI e divergência de versionamento

O job do PR #18 terminou com sucesso e gerou o artefato `sorteio-descriptor-provenance-v7`:

- run: `49949526356`;
- artifact: `17067978479`;
- tamanho: 112.999 bytes;
- SHA-256 informado pelo upload do GitHub: `2d93622b1f34a0854287bc66fa8221017fee5192fd4e49fdd7e1ea84cdd5e178`.

O log confirma a execução de `validate_v7.py`, a emissão de `report_v7.json` e o upload. Nesta revisão, o ZIP desse artefato novo não foi baixado nem re-hasheado independentemente; portanto, não se declara readback independente para o run 49949526356.

Há uma divergência documental a corrigir antes de qualquer promoção: a descrição do PR menciona “v7.10”, mas o workflow, o nome do artefato, o script e os arquivos de evidência versionados continuam identificados como v7. O commit auditado acrescenta os três limites de função e seus listings ao analisador; não atualiza `REVISAO_07.md`, `evidence_v7.json` ou `ci_readback_v7.json`. O readback versionado nesses arquivos ainda aponta para o run anterior `49946069180` e para o artefato anterior `17067880277`.

## 7. Próxima etapa técnica recomendada

1. Extrair e re-hashear o artefato `17067978479`; comparar `report_v7.json` com os listings do log e com o commit auditado.
2. Documentar, em uma revisão versionada, o contrato comum de hash/comparação acima e atualizar o readback com o novo digest.
3. Rastrear os callsites de `66008AF9` e `66062D15` até seus produtores de chave, mantendo separados os argumentos, os campos de nó e os contextos.
4. Fazer análise def-use específica de `manager+24h`, `context+24h`, `node+24h` e do token antes/depois do normalizador, sem concluir alias por coincidência de deslocamento.
5. Retomar o alvo de `record+14h` e a proveniência do HGLOBAL somente após fechar os produtores/receptores locais.

## 8. Estado

- Hash helper compartilhado entre inserção e consulta: **corroborado estaticamente**.
- Comparador compartilhado entre inserção e consulta: **corroborado estaticamente**.
- Vetor de buckets com índice de 8 bits em `table+404h`: **corroborado estaticamente**.
- Identidade do descritor com o argumento 5: **não provada**.
- Alias de contexto: **não provado**.
- Destino concreto do callback `record+14h`: **não resolvido**.
- Ligação do recurso `004283EC` ao IStream em runtime: **não provada**.
- Objetivos 6/7/8/10: **permanecem parciais/abertos conforme a evidência anterior**.
- PR #18: **manter Draft; não mesclar com base apenas neste resultado**.


## 9. Revisões v28–v33 — semântica condicional do comparador

A IAT foi resolvida estaticamente:

- `0x66001068` → `KERNEL32!lstrcmpiA`;
- `0x66001230` → `KERNEL32!CompareStringA`.

A função comparadora `66008D09` tem dois caminhos:

1. Se `[0x6610E738] == 0`, empilha as duas chaves e chama `lstrcmpiA` em `66008D1E`. Nesse modo, a comparação é ANSI e case-insensitive.
2. Se `[0x6610E738] != 0`, salta para `6601E610`, lê o LCID em `[0x6610E9BC]`, chama `CompareStringA` com flags `0x30001` e comprimentos `-1`, e subtrai 2 do retorno para normalizar `CSTR_EQUAL` para zero.

As flags `0x30001` correspondem a `NORM_IGNORECASE | NORM_IGNOREKANATYPE | NORM_IGNOREWIDTH`. Assim, o segundo modo também ignora caixa, além de kana/width, usando o LCID global.

As variáveis `0x6610E738` (modo) e `0x6610E9BC` (LCID) são globais mutáveis, com referências de escrita no binário. Os bytes iniciais no arquivo são zero, mas isso não prova o valor final em runtime. O valor efetivo do modo e do LCID permanece dependente da inicialização/estado global.

**Conclusão revisada:** inserção e lookup compartilham o mesmo comparador; os dois ramos identificados comparam texto sem distinção de caixa. O hash propriamente dito ainda usa uma função indireta em `[0x6610EC38]`, cujo alvo não foi identificado nesta revisão.

Validação:
- v30 run `50904682459`, job `157133722277`: success.
- v31 run `50904846419`, job `157134273726`: success.
- v32 run `50904980390`, job `157134740299`: success.
- v33 run `50905140847`, job `157135289916`: success.

Os PASS são restritos aos analisadores estáticos e seus artefatos.



## 10. Revisões v34–v36 — inicialização de modo e LCID

A inicialização do comparador foi rastreada:

- `0x660011E8` → `KERNEL32!GetUserDefaultLCID`;
- `660040D8` obtém o LCID do usuário e `660040DF` o armazena em `0x6610E9BC`;
- `66004129` verifica o identificador primário de idioma (`LCID & 0x3FF`). Retorna 1 para idioma inglês (`9`) e para um conjunto explícito de outros IDs; para os demais, retorna zero;
- se `0x6610E738) ainda estiver zero, `660040FE` grava o inverso lógico do retorno de `66004129`: os idiomas aceitos mantêm o modo `lstrcmpiA`; os demais selecionam `CompareStringA` com flags `0x30001`;
- antes disso, `660034A3` grava nesse mesmo global o retorno de uma chamada indireta com seletor `0x0F`. Como `660040FE` só preenche o modo quando o global ainda é zero, esse valor pode funcionar como uma configuração/prioridade sobre o padrão por LCID. O significado nominal do seletor `0x0F` ainda não foi estabelecido.

**Conclusão:** o comparador é explicitamente sensível à configuração e ao LCID do usuário. Não é correto fixar um único modo para todas as instalações. O ramo `CompareStringA` é selecionado pelo padrão de idioma quando não há valor prévio no global; o modo `lstrcmpiA` é usado para inglês e para os IDs de idioma listados pelo probe, salvo configuração anterior não nula.

Validação v34–v36:
- v34 run `50905377868`, job `157136119302`: success.
- v35 run `50905531300`, job `157136650742`: success.
- v36 run `50905712963`, job `157137260985`: success.
- Artefatos PASS restritos à análise estática.

