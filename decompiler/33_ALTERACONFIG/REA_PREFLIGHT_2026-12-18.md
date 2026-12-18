# AlteraConfig.exe — checkpoint REA/PE preflight (2026-12-18)

Branch: `decompiler`  
Target: `decompiler/utilitários/AlteraConfig.exe`

## Cadeia de custódia

| Campo | Resultado |
|---|---|
| Tamanho | 65.536 bytes |
| SHA-256 | `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1` |
| Blob Git | `4d85f6841e39be69c224c310b01ce9cf9d3063e3` |
| Cópia analisada | extraída do artefato Actions, nunca executada |
| Artefato preflight | ID `17191786635` |
| SHA-256 do ZIP preflight | `02d409a1053c44b1dfb7932b6ed378f2c0092cc93f4b8cc0bc9b05b2a9cd8382` |

O SHA-256 do ZIP recuperado foi recalculado e coincide com o digest publicado pelo GitHub Actions. O arquivo binário contido no ZIP tem 65.536 bytes e SHA-256 igual ao alvo. O original no repositório permanece inalterado.

## Identidade PE independente (GNU objdump)

| Campo | Resultado |
|---|---|
| Formato | PE32, Intel i386, GUI |
| ImageBase | `0x00400000` |
| Entry point RVA | `0x00001D68` |
| Timestamp PE | 2004-06-02 18:32:49 UTC |
| Seções | `.text`, `.data`, `.rsrc` |
| Import DLL direta | `MSVBVM60.DLL` |
| CLR/.NET | ausente |
| Export directory | ausente |
| Base relocation directory | ausente; relocations stripped |
| TLS directory | ausente |

A tabela de importação contém os thunks VB6 e os nomes `EVENT_SINK_QueryInterface`, `EVENT_SINK_AddRef`, `EVENT_SINK_Release` e `DllFunctionCall`. Não há importação direta de ADO/SQL Server: a integração ADO já documentada ocorre por objetos COM e pelo runtime VB6, não por import direto de `MSADO15.DLL` neste PE.

## Pipeline REA/Ghidra

Foi adicionado `.github/workflows/REA-AlteraConfig-Ghidra.yml`, com permissões `contents: read`, cópia temporária do alvo, hash SHA-256, REA 7.1.0, Ghidra 12.2 e JDK 25. O workflow não executa o EXE, não ativa COM, não modifica Registro e não conecta ao SQL Server.

- Execução inicial: [#50217574796](https://github.com/alexoaraujo/sorteio/actions/runs/50217574796). Ghidra e REA ficaram saudáveis; o passo de metadados falhou por caminho literal em heredoc Python. O artefato preflight preservou o binário e o hash.
- Correção do caminho: commit `fe363dd9495fc734a2ff24d40cb7eea66b0f859b`, usando `RUNNER_TEMP` pelo ambiente Python.
- Execução corrigida: [#50217701090](https://github.com/alexoaraujo/sorteio/actions/runs/50217701090), concluída com sucesso. O inventário contém 113 funções, 24 pseudocódigos internos, 89 externas/thunks e nove dossiers sem truncamento. O relatório completo está em [REA_READBACK_2026-12-18.md](REA_READBACK_2026-12-18.md).

## Checkpoints anteriores preservados

- `MARCO05_CHECKPOINT.json`: AlteraConfig permanece `PARTIAL`; não elevar para concluído.
- `MARCO06_CHECKPOINT.json`: compilação/smoke test permanece bloqueada pela ausência de compilador VB6 licenciado e VM Windows isolada verificada.
- Último relatório de runtime: `REV32-AT_ARGUMENTOS_ARRAY_TLS_RECURSO.md`. O próximo marco indicado é `REV32-AU`, sobre os wrappers `0x660ECB25`, `0x660ECDA0`, `0x660ECE92` e a origem de argumentos no caller `0x660D3B7C`.

## Estado

**Preflight de identidade e formato: PASS.**  
**REA/Ghidra full static analysis: PASS na execução #50217701090.**  
**Execução original, compilação VB6, ativação COM e teste SQL: não realizados.**
