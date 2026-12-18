# AUD-05 — READBACK REV32-BQ / RECONCILIAÇÃO DO BINÁRIO

Data: 18/12/2026  
Branch de documentação: `decompiler`  
HEAD de referência antes deste relatório: `cdfd747c6f16c95d15db557cfa65b54c08fc4554`

## 1. Resultado executivo

A execução REV32-BQ foi localizada e seu artefato foi recuperado. O workflow terminou com `completed / success`, e o job `ghidra-analysis` também terminou com `success`.

A evidência não corresponde ao HEAD documental atual, mas o binário analisado é byte-idêntico ao arquivo versionado na branch atual: o SHA-1 do Git blob registrado no artefato é igual ao SHA retornado pelo GitHub para o arquivo atual.

Assim, o estado REV32-BQ passa de `PENDENTE / execução não localizada` para `EXECUTADO / artefato recuperado / identidade do binário reconciliada`. A análise é estática; não certifica execução, COM, registro, conectividade SQL ou equivalência funcional.

## 2. Identificação da execução

- Repositório: `alexoaraujo/sorteio`
- Workflow: `.github/workflows/REA-SQLOLEDB-REV32-BQ.yml`
- Workflow ID: `459443038`
- Run ID: `50333321646`
- Run number: `1`
- Evento: `push`
- Branch de execução: `decompiler`
- Commit de execução: `0fb62b8133eee2a84e1d8193085b9f0201ec2c35`
- Job: `ghidra-analysis`
- Job ID: `155266447240`
- Resultado: `completed / success`
- Artifact ID: `17243537458`
- Nome: `rea-sqloledb-rev32-bq-50333321646-1`
- Tamanho: `2,853,953 bytes`
- Digest SHA-256 informado pelo GitHub para o ZIP: `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`
- SHA-256 recalculado após download: mesmo valor.

Execução: https://github.com/alexoaraujo/sorteio/actions/runs/50333321646

## 3. Reconciliação da identidade do binário

Artefato recuperado:

- Caminho no workflow: `decompiler/MDAC_TYP_extraido/internos/externo/mdactwo/SQLOLEDB.DLL`
- Commit de origem registrado no artefato: `0fb62b8133eee2a84e1d8193085b9f0201ec2c35`
- Tamanho: `545040 bytes`
- SHA-256 da DLL registrado no artefato: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`
- SHA-256 recalculado sobre a DLL extraída do ZIP: mesmo valor.
- SHA-256 da cópia temporária: mesmo valor.
- Comparação `cmp` no workflow: aprovada.
- Git blob SHA-1 registrado pelo workflow: `ba5cca6f0f31ab34b6a1defe3819395e0afaa760`.
- Git blob SHA retornado pelo GitHub para o caminho na branch `decompiler` consultada em 18/12/2026: `ba5cca6f0f31ab34b6a1defe3819395e0afaa760`.

A igualdade do Git blob SHA reconcilia o conteúdo versionado atual com o conteúdo usado na execução, mesmo que os commits sejam diferentes. O SHA-256 acima é a identidade criptográfica do conteúdo da DLL; o SHA-1 é o identificador Git blob.

## 4. Resultados PE e inventário estático

- Formato: PE32.
- Arquitetura: x86 / 32 bits (Machine `0x14c`).
- Image base: `0x75370000`.
- Entry point RVA: `0x1000`.
- Seções PE: 5.
- Bibliotecas importadas: 8.
- Símbolos importados: 331.
- Delay imports: 0.
- Recursos: 193, com 390 entradas examinadas.
- Exports: 6, cobertura completa, sem issues ou anomalias de cabeçalho reportadas.
- Segmentos no inventário Ghidra: 7.
- Procedimentos/funções listados pelo Ghidra: 1.815.
- Strings inventariadas: 2.411.

Versão declarada nos recursos de versão: `07.01.0819`; descrição: Microsoft OLE DB Provider for SQL Server. Essa informação é metadado do arquivo, não uma certificação de procedência ou assinatura.

Exports registrados: `DllMain`, `SQLDebug`, `DllCanUnloadNow`, `DllGetClassObject`, `DllRegisterServer` e `DllUnregisterServer`.

## 5. Resultado da descompilação Ghidra

- REA CLI: `7.1.0`.
- Ghidra: `12.2`.
- Procedimentos selecionados/requisitados: 1.815.
- Pseudocódigos escritos: 1.501.
- Externos: 314.
- Falhas: 0.
- Excluídos: 0.
- Ignorados: 0.
- Restantes: 0.
- Manifesto: `decompile-all-manifest.json`.
- Índice: `decompiled-all/decompile-index.json`.
- Diário: `decompiled-all/decompile-journal.jsonl`.

Os 314 itens externos não devem ser interpretados como 314 funções internas descompiladas. O total de 1.501 pseudocódigos é saída reconstruída pelo Ghidra, não código-fonte original nem prova de equivalência semântica.

## 6. Índice de propriedades e strings de conexão

O pipeline gerou `sqloledb-connection-property-index.json` com 110 ocorrências correspondentes a padrões de interesse. Entre as strings recuperadas aparecem, por exemplo, `Server`, `Database`, `Address`, `Trusted_Connection`, `AttachDBFileName`, `ENCRYPT`, referências a CLSIDs e rótulos de interface de conexão.

Esse índice é um levantamento de strings e referências PE. Não demonstra que cada propriedade seja aceita em qualquer contexto, que seja consumida pelo aplicativo Sorteio/Gerencial, nem que a DLL tenha sido ativada ou conectada a uma instância SQL.

## 7. Limites e ressalvas

1. O próprio arquivo `ANALYSIS-STATUS.md` declara que a DLL não foi carregada e que não houve ativação COM, alteração do Registro, conexão com banco ou execução SQL.
2. A análise não executou o provider em Windows e não comprova compatibilidade operacional com o ambiente legado.
3. O pseudocódigo é saída do descompilador Ghidra, não fonte original.
4. O manifesto registra limitações do inventário Ghidra, inclusive ausência de checkpoint persistente do projeto Ghidra e observações por procedimento que permanecem no índice/diário.
5. `rea doctor` marcou a saúde global do ambiente como falsa, embora o provider Ghidra estivesse configurado/disponível e todos os checks específicos de Ghidra reportados estivessem aprovados. A conclusão do job foi `success`; não converter essa conclusão em certificação geral de todo o ambiente REA.
6. O workflow não prova integridade de outros binários, componentes, registros, bancos ou artefatos fora do alvo desta execução.

## 8. Arquivos do artefato recuperado

O ZIP inclui, entre outros:

- `SQLOLEDB.DLL`
- `source-sha256.txt`, `copy-sha256.txt`, `git-blob-sha1.txt`, `source-commit.txt`, `source-size.txt`
- `pe-metadata.json`, `inspect-artifact.json`, `pe-imports.json`, `native-exports.json`, `pe-resources.json`
- `native-overview.json`
- `decompile-all-manifest.json`, `decompiled-all/decompile-index.json`, `decompiled-all/decompile-journal.jsonl` e 1.501 arquivos de pseudocódigo
- `sqloledb-connection-property-index.json`
- `ANALYSIS-STATUS.md`

## 9. Estado atualizado

| Item | Estado |
|---|---|
| Execução REV32-BQ | `SUCCESS` |
| Artefato GitHub | Recuperado |
| Digest ZIP | Recalculado e igual ao GitHub |
| SHA-256 da DLL | Recalculado e igual ao manifesto |
| Cópia temporária | Igual ao original no workflow |
| Git blob da DLL | Igual ao blob da branch atual |
| Inventário PE/imports/exports/recursos | Gerado |
| Ghidra 12.2 | Checks específicos aprovados |
| Descompilação | 1.501 escritos; 314 externos; 0 falhas |
| Runtime / COM / Registro / SQL | Não executados |
| Equivalência funcional | Não certificada |

O REV32-BQ está documentalmente reconciliado para a identidade do binário e a recuperação do artefato. A investigação funcional permanece aberta. Próxima etapa: revisar os 1.501 pseudocódigos e o índice de propriedades por grupos de funções, correlacionando-os com o uso de ADO/DBBINGO no software legado, sem executar a DLL nem alterar ambientes.
