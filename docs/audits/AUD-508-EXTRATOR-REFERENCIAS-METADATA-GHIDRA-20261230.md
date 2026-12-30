# AUD-508 — EXTRATOR ESTATICO DE REFERENCIAS A METADATA DE MODULOS

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: a5163612fb967fecfa52fefa39ead1f485edce58

## 1. Objetivo

Preparar um exportador Ghidra direcionado para referencias conhecidas a descriptors de modulo, registros, alvos +0x20, metadata compartilhada e slots globais relacionados a `__vbaNew2`. A lacuna foi identificada em AUD-488 e reafirmada em AUD-500: o CSV de call xrefs nao exporta referencias de dados, e buscas literais de DWORD nao substituem data xrefs.

## 2. Artefato criado

Arquivo: `decompiler/00_SORTEIO_FRAME_4D0750/ModuleMetadataReferences.java`.

O script:
- exige ImageBase `0x00400000`;
- recebe exatamente um diretorio de saida;
- consulta o ReferenceManager do programa ja importado no Ghidra;
- percorre uma lista explicita de 41 enderecos-alvo, incluindo descriptors, registros de modulo, `00417D20`, alvos +0x20, `00479ED8`, metadata +0x0C e slots globais;
- exporta para TSV endereco-alvo, endereco-origem, tipo de referencia, origem da referencia, indice do operando, flag primary, tipo de code unit e instrucao de origem quando houver;
- grava um arquivo de status com ImageBase e contagem de alvos/linhas.

O script nao chama APIs de execucao do binario, nao ativa COM e nao carrega OCX/ActiveX. Ele consulta somente referencias que ja existam no banco de programa Ghidra.

## 3. Diferenca em relacao ao exportador anterior

O exportador de AUD-488 filtra referencias cujo tipo e chamada (`ReferenceType.isCall()`). O novo script nao aplica esse filtro: consulta `ReferenceManager.getReferencesTo(Address)` para cada endereco-alvo e registra todos os tipos de referencia retornados pelo projeto Ghidra.

Isso permite que referencias de dados, quando reconhecidas/importadas pelo Ghidra, aparecam no mesmo TSV que referencias de fluxo/codigo. O campo `from_instruction` fica vazio quando o endereco de origem nao corresponde a uma instrucao, preservando a distincao entre code unit e dado.

## 4. Limites importantes

1. O script exporta referencias conhecidas pelo Ghidra; nao cria automaticamente data xrefs que o analisador nao tenha reconhecido.
2. Uma referencia ausente no TSV nao prova ausencia de acesso indireto, calculado, indexado ou construido em runtime.
3. A qualidade do resultado depende da importacao correta do PE, ImageBase, relocs e analise estatica do programa.
4. A lista de alvos e deliberadamente explicita e pode precisar de extensao se novas estruturas forem descobertas.
5. O script ainda nao foi executado nem compilado pelo Ghidra neste ambiente. Portanto, nenhum resultado de xref e reivindicado nesta auditoria.

## 5. Execucao futura e criterio de validacao

Executar apenas dentro de uma instancia Ghidra autorizada, com o PE exato importado como dados de analise. Antes de interpretar o TSV:
- conferir hash do executavel e ImageBase;
- confirmar que os alvos estao mapeados;
- conferir se as referencias de origem apontam para instrucoes ou dados;
- abrir contexto de disassembly em cada origem de codigo;
- diferenciar referencias diretas de dados de referencias produzidas por relocation;
- registrar alvos sem referencias como resultado limitado ao programa Ghidra analisado.

Se o ambiente Ghidra nao estiver disponivel, manter o script versionado e o bloqueio operacional explicito; nao substituir a execucao por conclusoes presumidas.

## 6. Integridade e seguranca

- Script criado somente na branch `docs/aud-242-form-descriptor-20261228`.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum banco/Neon acessado e nenhuma instrucao SQL/DML executada.
- Nenhum build, teste ou execucao Ghidra realizado nesta etapa.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- `main` intocada; sem merge, promocao, reset ou force-push.
