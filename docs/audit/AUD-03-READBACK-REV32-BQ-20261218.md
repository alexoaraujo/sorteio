# AUD-03 — Readback REV32-BQ / SQLOLEDB

**Data de corte:** 2026-12-18  
**Branch:** `decompiler`  
**HEAD observado:** `b28b3433c25c94fffea736aa7d25db0f26793ee6`  
**Workflow:** `.github/workflows/REA-SQLOLEDB-REV32-BQ.yml`

## 1. Alvo e pipeline declarado

O workflow identifica como alvo a DLL `SQLOLEDB.DLL` presente no diretório versionado de extração MDAC. O pipeline declara:
- REA CLI fixado em 7.1.0;
- Ghidra 12.2 com URL e SHA-256 de distribuição fixados;
- inspeção PE, imports, exports e recursos;
- descompilação de funções;
- índice de propriedades e strings relacionadas a OLE DB/SQL Server;
- cópia temporária e comparação de identidade do arquivo de entrada;
- upload de artefato de evidência com retenção declarada de 30 dias.

## 2. Limite de segurança declarado

O próprio workflow documenta análise offline e não execução da DLL. Não declara:
- carregamento da DLL em processo;
- ativação COM;
- alteração do Registro;
- conexão a servidor SQL;
- execução de comandos SQL;
- uso de credenciais ou dados operacionais.

Pseudocódigo REA/Ghidra é reconstrução estática, não código-fonte original nem prova de comportamento em runtime.

## 3. Readback do estado observado

Na consulta de retomada, o HEAD da branch foi identificado como `b28b3433c25c94fffea736aa7d25db0f26793ee6`. A busca de execuções associadas a esse commit e ao evento push não retornou uma execução REV32-BQ identificável. O checkpoint consultado não contém run ID, artifact ID, hash do pacote de evidências ou resultado independente de readback para REV32-BQ.

Consequentemente, os itens abaixo permanecem **PENDENTES / NÃO VERIFICADOS**:

| Verificação | Estado |
|---|---|
| Execução concluída do workflow REV32-BQ | PENDENTE |
| Run ID / job ID | NÃO OBSERVADO |
| Artifact ID / nome do artefato | NÃO OBSERVADO |
| SHA-256 do arquivo-alvo e da cópia | A GERAR NO RUN |
| Igualdade binária da cópia (`cmp`) | A CONFIRMAR NO LOG |
| REA/Ghidra concluídos | PENDENTE |
| Inventário PE / imports / exports / recursos | PENDENTE |
| Manifesto de descompilação | PENDENTE |
| Índice de propriedades OLE DB | PENDENTE |
| Hash do ZIP do artefato e readback independente | PENDENTE |

## 4. Critérios para fechar REV32-BQ

O marco só poderá ser promovido após:
1. workflow concluído com sucesso e logs de todos os passos relevantes;
2. run ID, job ID e artifact ID registrados;
3. hash SHA-256 do alvo e da cópia coincidentes, além de `cmp` bem-sucedido;
4. manifesto REA/Ghidra e arquivos de saída obrigatórios presentes;
5. artefato baixado e validado independentemente (integridade ZIP, conteúdo e hashes);
6. relatório de readback reproduzível, distinguindo observação direta, inferência e pendência;
7. confirmação de que nenhuma DLL original foi modificada e nenhum teste de runtime/SQL foi realizado.

## 5. Resultado

Este documento registra o estado documental do workflow e a ausência de evidência de execução/readback associada ao HEAD consultado. **REV32-BQ não está declarado PASS nem concluído.** O próximo passo técnico é executar ou localizar a execução correspondente e produzir readback independente do artefato; até lá, manter o marco pendente e a custódia dos arquivos inalterada.
