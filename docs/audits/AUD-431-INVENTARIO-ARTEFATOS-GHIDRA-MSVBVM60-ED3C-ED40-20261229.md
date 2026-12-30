# AUD-431 — Inventário de artefatos Ghidra reutilizáveis para ED3C/ED40

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Objetivo

Identificar, sem nova execução remota, se o repositório já contém uma base Ghidra reproduzível para delimitar as rotinas que leem `0x6610ED3C` e `0x6610ED40`, e separar artefatos reaproveitáveis de readbacks que cobrem outros alvos.

## Evidência de repositório

1. A árvore da branch de auditoria contém `Sorteio/MSVBVM60.DLL`, com tamanho de 1.386.496 bytes. AUD-375 registra SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.
2. Na branch `decompiler`, `decompiler/19_MSVBVM60_RESUME/prior-artifacts.json` fixa o projeto Ghidra `msvbvm60-project`, artifact ID `16754611361`, associado ao run `49293726999` e ao commit `d23aaa6d54d61f6251a31ac4d05388aa43e60f63`.
3. O manifesto registra SHA-256 do projeto compactado `6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c` e SHA-256 da DLL igual ao de AUD-375.
4. A listagem GitHub Actions do run confirmou que o artefato `msvbvm60-project` existe e não está expirado na consulta. Também existem shards `msvbvm60-shard-0` a `msvbvm60-shard-15` e um artefato `msvbvm60-historical`.
5. `decompiler/33_ALTERACONFIG/restore_msvbvm60_project.py` valida hashes, manifesto, membros ZIP/TAR e identidade da DLL, restaura `recovery.gpr` e `recovery.rep`, e registra que a autoanálise não é repetida.
6. `.github/workflows/REA-MSVBVM60-REV32-BH.yml` restaura esse projeto, instala Ghidra 12.2 e roda readback limitado. O script `REV32BHReadback.java` possui lista explícita de alvos RVA para funções e dados de outro tema (DAO/database open/event sink), não os endereços ED3C/ED40 deste trabalho.

## Conclusões

- Há um projeto Ghidra histórico, pinado e verificável, que pode reduzir a necessidade de reimportar a DLL e repetir autoanálise.
- O projeto/artifact ainda não foi baixado nem restaurado nesta execução; a existência e os hashes foram conferidos nos metadados do repositório e Actions.
- O workflow REV32-BH não constitui prova sobre os consumidores ED3C/ED40: sua lista de alvos é diferente.
- A estratégia de menor risco é recuperar o artifact pinado e consultar o índice de funções/readback já incluído; depois, criar um script específico que use os endereços ED3C/ED40 como alvos, exporte função proprietária, corpo completo, referências e CFG, sem executar a DLL e sem repetir autoanálise.
- Se os shards históricos contiverem apenas índices parciais, usá-los como índice e validar cada bloco de instruções contra os bytes da DLL com SHA-256 fixo.

## Próximas ações técnicas

1. Materializar e verificar o artifact `16754611361` por seu SHA-256 declarado.
2. Inspecionar `functions.tsv`, `manifest.json` e `analysis-status.txt` antes de usar o projeto.
3. Extrair do projeto os limites das funções que contêm os 21 endereços candidatos ED3C e os leitores ED40 ainda por localizar.
4. Exportar, para cada função, instruções/bytes, fluxo de controle, referências e chamadores; classificar como confirmado, candidato ou não resolvido.
5. Só então revisar os dois callsites `VirtualProtect` e rastrear TLS+0x44.

## Limites e segurança

Somente leitura de arquivos e metadados GitHub. Nenhum artifact ZIP foi baixado nesta etapa; nenhuma restauração Ghidra executada; nenhuma DLL/EXE carregada ou executada; nenhum banco ou SQL acessado; nenhuma alteração em `main`; nenhuma alteração em C#/Python.
