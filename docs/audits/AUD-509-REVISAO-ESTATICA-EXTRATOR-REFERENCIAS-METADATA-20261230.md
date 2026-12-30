# AUD-509 — REVISAO ESTATICA DO EXTRATOR DE REFERENCIAS DE METADATA

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 8ac0ede25702908c63469609658f879a95249913

## 1. Objetivo

Revisar estaticamente o script `ModuleMetadataReferences.java` versionado em AUD-508, conferir que a lista de alvos e a exportacao de referencias estao presentes e determinar se existe base para declarar a execucao validada.

## 2. Artefato e integridade

Arquivo: `decompiler/00_SORTEIO_FRAME_4D0750/ModuleMetadataReferences.java`  
Blob SHA: `986f2893b9b4bc8cfad9eca62a090ef55aa4d01d`  
Extensao: 79 linhas.  
Alvos explicitos: 41 enderecos VA.

Readback foi realizado diretamente da branch de auditoria. Foram confirmados:
- verificacao da ImageBase `0x00400000`;
- chamada a `ReferenceManager.getReferencesTo(target)`;
- ausencia de filtro `ReferenceType.isCall()`;
- gravacao de `module-metadata-references.tsv`;
- gravacao do numero de alvos no arquivo de status.

## 3. Revisao de fluxo e tipos

A estrutura do codigo e coerente com a API de referencias do Ghidra: percorre `ReferenceIterator`, obtem a referencia de origem, registra tipo/origem/indice do operando/flag primary e tenta associar a origem a uma CodeUnit e Instruction. Para origens de dados sem instrucao, o campo de instrucao permanece vazio, preservando a distincao entre referencia originada em dado e em codigo.

A lista de alvos cobre:
- descriptors de formularios;
- registros de modulo conhecidos;
- sub-bloco comum `00417D20`;
- metadata `00479ED8` e ponteiros +0x0C;
- alvos do campo +0x20;
- slots globais associados aos callsites `__vbaNew2`.

A lista e explicita e auditavel, mas nao pretende ser um inventario completo de todas as estruturas do PE.

## 4. Limite de validacao

Esta revisao foi somente textual. Nao houve compilacao do Java contra o SDK Ghidra, execucao do script, importacao do PE ou geracao do TSV. Assim:
- integridade/readback do fonte: confirmada;
- revisao estrutural do fluxo: realizada;
- compilacao no Ghidra: nao confirmada;
- execucao: nao realizada;
- xrefs resultantes: inexistentes nesta etapa.

AUD-357 documentou que Ghidra nao foi localizado nas verificacoes operacionais realizadas naquele ambiente, sem permitir afirmar inexistencia global. Nao se reabriu uma varredura ampla do computador nesta etapa; o bloqueio operacional anterior permanece como referencia, nao como prova atualizada de indisponibilidade absoluta.

## 5. Riscos residuais e criterio de execucao

1. O Ghidra pode nao ter criado referencias para operandos ainda nao analisados; ausencia de linha nao prova ausencia de uso.
2. Referencias calculadas em runtime, indiretas ou indexadas podem nao aparecer.
3. A importacao deve corresponder ao PE de hash SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`, ImageBase `0x00400000`.
4. Cada origem encontrada deve ser aberta no listing e classificada como instrucao ou dado antes de interpretar seu papel.
5. O script deve ser compilado/executado numa instalacao Ghidra autorizada; nao se deve tratar a revisao textual como teste de compilacao.

## 6. Proxima etapa

A proxima etapa util e validar a ferramenta em ambiente controlado e executar o exportador. Se Ghidra permanecer indisponivel, priorizar a obtencao de um ambiente de analise ja provisionado ou de um output gerado pelo operador, em vez de repetir buscas ilimitadas no dispositivo remoto.

Depois do TSV:
- agrupar referencias por endereco-alvo;
- inspecionar cada origem e seus bytes/instrucoes;
- separar xrefs a descriptors de xrefs a metadata +0x20;
- procurar consumidores efetivos dos campos, sem atribuir semantica apenas pela proximidade;
- manter a trilha de event dispatch separada de `__vbaNew2`.

## 7. Integridade e seguranca

- Somente leitura e revisao estatica do fonte versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum banco/Neon acessado e nenhuma instrucao SQL/DML executada.
- Nenhuma compilacao ou execucao Ghidra realizada.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma alteracao do binario.
- `main` intocada; sem merge, promocao, reset ou force-push.
