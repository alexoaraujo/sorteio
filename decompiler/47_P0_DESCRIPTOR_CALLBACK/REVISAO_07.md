# Revisão 07 — proveniência do descritor 0040D8FC e IStream

Data: 2026-12-16  
Branch: `codex/p0-descriptor-provenance-20261216`  
Base de evidência validada: `905971da8824ef696541469a26bb305a69aeaa38`  
Workflow 52: execução [49946069180](https://github.com/alexoaraujo/sorteio/actions/runs/49946069180), job `153945519508`.

## Resultado

**PASS estático, com objetivos 6 e 7 ainda parciais.** A investigação fechou uma parte importante da cadeia: o CLSID do descritor `0040D8FC` é comparado com o GUID em `node+84h` pela busca de tipo 20; o nó retornado é armazenado em `child+74h` e encaminhado a `66008A7E`. Isso ainda não prova que a mesma instância de nó chega como argumento 5 ao wrapper `6605A425`, nem revela o valor concreto do callback em `record+14h`.

## 1. Cadeia estática do descritor

| Etapa | Evidência | Conclusão |
|---|---|---|
| Descritor | `0040D8FC`, índice 1 da tabela `0040D8AC`, tipo 6 | Identidade do registro delimitada |
| CLSID | `0040D8FC+30h = 3D5C6BF2-69A3-11D0-B393-00A0C9055D8E` | GUID de classe do descritor |
| Despacho | `6606DF91 -> 6606E054` | Handler de tipo 6 |
| Busca | `6606E054 -> 6606DA5B` | Busca de nó tipo 20 pelo GUID |
| Layout | `node+84h`, ponteiro de registro em `[node]`, byte de tipo em `record+37h` | Estrutura do nó e registro compatíveis com o caminho |
| Publicação | resultado em `child+74h`, seguido de `66008A7E` | Nó publicado/associado |

A evidência prova a busca específica do CLSID e a publicação do resultado. Não prova que esse nó é o mesmo objeto que chega a `6605A425`.

## 2. Encaminhamento ao callback

O caminho genérico permanece:

`6605A425 -> 6605B589 -> 6605A11F -> 6605A310`

Em `6605A310`, a chamada é indireta por `[record+14h]`. A estrutura do caminho estática foi recuperada, mas o valor concreto de `record+14h` não foi resolvido.

O normalizador `6605B589` pode converter uma string GUID com `IIDFromString` e consultar `6606DA5B`. Isso cria uma ponte estrutural plausível com a busca do descritor, mas faltam duas provas: (1) o argumento 5 efetivamente contém o GUID do descritor; (2) o contexto do normalizador é o mesmo contexto usado pelo handler de tipo 6.

## 3. GUID binário e cache textual

Foi recuperado um produtor de string GUID: `66052D43` obtém o nó por `[parent+28h]`, lê o GUID em `node+84h`, usa `6605BE9A`/`66075F59` e `ole32!StringFromGUID2`, grava o buffer em `node+50h` e mantém um ponteiro cache em `node+70h`.

A estrutura de offsets é compatível com o nó consultado por `6606DA5B`; a identidade da instância ainda não foi provada. O caminho alternativo `6606796A -> 6605AA98 -> 6605C3AC` também trata strings GUID recebidas por `DispGetParam`, mas sua entrada não foi ligada ao descritor específico.

## 4. Inicialização do objeto filho e resultado negativo

`66050C2A` aloca um objeto de `A0h` bytes, instala a tabela `66028AE4`, atualiza o vínculo do objeto pai e chama `66007E51`. O inicializador `66007E51` configura slots por thread em `child+24h`, usando `GetCurrentThreadId`/TLS. Portanto, `+24h` não deve ser rotulado como a lista global de receptores sem análise adicional.

A tabela `66028AE4` não contém `6606484B`; não se deve classificar essa rotina como método virtual dessa classe.

## 5. IStream e MSDERUN

Foi recuperado um adaptador HGLOBAL→IStream no runtime:

- `6607CD99` compara dados associados ao objeto e chama `6607CBDE`;
- `6607CBDE` usa o HGLOBAL em `object+28h` e chama `6607CA7D`;
- `6607CA7D` cria o stream com `CreateStreamOnHGlobal` e realiza seek via IStream.

Também foram encontrados callsites de `CreateStreamOnHGlobal` em `MSDERUN.DLL`. Porém, não há prova de que o HGLOBAL/stream desse adaptador derive do recurso `004283EC`. O vínculo estático anterior `0040D8FC -> 0040D944 -> 004283EC -> 0042848F` e o consumidor `IPersistStreamInit::Load = 57204C4C` permanecem válidos como formato/estrutura; o callsite de runtime entre eles continua não confirmado.

## 6. Dispatch table e limites da CFG

O ponteiro `6606DF91` aparece em sete células alinhadas, separadas por `40h`, em registros de despacho. A semântica nominal desses registros não foi estabelecida. O CFG de `6606DF91` conserva um salto indireto em `6606DFE7`; não declarar o dispatcher integralmente fechado.

Os CFGs foram usados como evidência estática delimitada. Stops fora da janela, saltos indiretos e limites não decodificados permanecem registrados; nenhum stop foi silenciosamente convertido em retorno.

## 7. Validação e proveniência do artefato

O workflow 52 terminou em PASS. O artefato `sorteio-descriptor-provenance-v7` (`17067880277`, 79.989 bytes) foi baixado, reaberto como ZIP, o SHA-256 foi recalculado e comparado ao digest do GitHub (`8eef452bceaf231969c4223cbe9f1a86cbf1e7a8d79cc9931d05750148e7250a`); `report_v7.json` foi analisado independentemente.

Hashes dos blobs de `MSVBVM60.DLL` e `Sorteio.exe` coincidem com os baselines anteriores. O hash observado de `MSDERUN.DLL` foi registrado, mas não foi afirmado como correspondência a um baseline separado.

## 8. Estado dos objetivos e próxima fronteira

| Objetivo | Estado após esta revisão |
|---|---|
| 6 — receptores específicos | **PARTIAL** — CLSID→nó tipo 20→child+74→registro provado; alias ao argumento 5 não |
| 7 — callback +14h | **PARTIAL** — chamada indireta por record+14 provada; endereço-alvo real não |
| 8 — COM | **PARTIAL** — identidade/factory estática documentada; instância real/servidor observado não |
| 9 — MethodLinks +6F8/+6FC | **OPEN** |
| 10 — IStream | **PARTIAL** — adaptador HGLOBAL→IStream recuperado; origem em 004283EC não |
| 11 — DSX | **OPEN** — 23 comandos pendentes; zero novas chamadas certificadas |
| 12 — VB Decompiler | **OPEN** — nenhum contrato semântico novo integrado às fontes |

Próximas ações obrigatórias:
1. Provar a identidade da instância de nó: saída de `6606DA5B`/campo `child+74h` até o argumento 5 de `6605A425` ou `6605AA98`.
2. Provar o contexto passado ao normalizador e sua relação com o registro de tipo 6.
3. Resolver o conteúdo efetivo de `record+14h` e o alvo chamado em `6605A310`.
4. Encontrar o produtor do HGLOBAL que alimenta `6607CBDE` e ligar (ou excluir) o recurso `004283EC`.
5. Manter MethodLinks, 23 DSX e integração VB6 em aberto até evidência própria.

**Sem execução dos binários originais, sem alteração dos binários e sem merge automático.**
