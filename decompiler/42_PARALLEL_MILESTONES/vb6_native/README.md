# Native VB6 lab (local, authorized)
Product identification information is not proof of entitlement or an installer; no product ID, key, license file, installer or compiler is committed. Use an existing authorized VB6 installation, preferably SP6, in an isolated Windows VM. The script does not install or activate VB6, modify registry licensing, or run the original application.
From this directory on Windows, use PowerShell:
```powershell
.\run_native.ps1 -VB6Exe 'C:\Program Files (x86)\Microsoft Visual Studio\VB98\VB6.EXE' -EvidenceDir 'C:\Lab\sorteio-native-check-01'
```
Requires Python and a new evidence directory. The native project contains only three existing partial helpers and twelve independent smoke checks; it does not implement or run the complete original forms, invoke COM/SQL, or alter authorization. A PASS demonstrates only compiler and helper execution; not one of the 1470 original evaluations and not certification. The preparation CI is platform independent and does not execute VB6. Before sharing evidence, review compiler logs and remove any personal paths or other private information.

## Mídia candidata VB6 Professional ENU

VBP600ENU1.iso (outubro de 1998), indicada pelo usuário; página do catálogo conferida, autenticidade e licença não verificadas. Workflow54 e49c933c3475512f4db664a66226db91db2fa2e4: download temporário, SHA-256, cabeçalho ISO9660, diretório raiz e presença de SETUP.EXE; somente metadados publicados, sem executar instalador ou armazenar IDs. PENDING_READBACK. Instalar somente em VM isolada com licença autorizada e mídia de procedência verificada; depois executar vb6_native/run_native.ps1. Marco06/10 bloqueados para equivalência; 0/1470 avaliações, 0 certificados, Marco05 23 DSX e objetivos 6/7 abertos.

## Continuidade — laboratório VB6 e Lote B

Workflow54 49681287553 ainda em execução na última consulta; ISO sem hash/autenticidade comprovados. Workflow55 manual para runner Windows isolado com label `sorteio-vb6-lab` e variável local `SORTEIO_VB6_EXE` criada; runner/instalação não verificados e execução não iniciada. Não registrar chaves ou credenciais. Se workflow_dispatch ainda não estiver disponível na branch padrão, utilizar o script local ou publicar o workflow mediante revisão autorizada. Lote B preparado com 11 helpers, 9 rotinas de origem e 20 verificações escalares planejadas, sem executar COM/SQL. Workflow53 ampliado: primeira configuração YAML inválida (49681632070); corrigida em eda485a72b011c822725558abac4fdc7721f65bb; readback pendente. Total A+B: 32 testes experimentais previstos, zero executados; 0/1470 avaliações originais; 0 arquivos certificados. Marco05 e objetivos 6/7 permanecem abertos, 23 DSX pendentes.

Readback final: Workflow54 PASS ISO9660_READ_ONLY_CHECK (49681287553/153030986711/16946403289), 530132992 bytes, SHA256 af73d4e17ece7cce90d694f9f5d742135bc4e2857c5cdbf2f2c7b684580251bc, volume VBP600ENU1, root SETUP.EXE e VB98 presentes. Não comprova autenticidade/licença. Workflow53 corrigido PASS (49681678221/153032358706), artefatos A 16946681399 e B 16946566536, 32 verificações planejadas, zero executadas. Logs/metadados conferidos, ZIPs não reextraídos. Workflow55 aguarda runner autorizado. Nenhuma instalação ou promoção semântica.

## Execução local dos dois lotes

O executor aceita `-Lote A` (12 verificações) e `-Lote B` (20 verificações), cada um com diretório novo. A branch padrão é main e o repositório é público; não disponibilizar um runner persistente com credenciais, dados ou acesso à rede de produção. Preferir execução local em VM descartável e isolada, sem registrar a máquina no repositório público. O Workflow55 manual permanece somente em decompiler; nenhuma mudança na branch main. O Workflow56 verifica sintaxe PowerShell e preparação dos dois lotes em Windows hospedado, sem executar VB6. O resultado de compilação depende da instalação autorizada e dos checks observados.

```powershell
.\run_native.ps1 -VB6Exe $env:SORTEIO_VB6_EXE -EvidenceDir 'C:\Lab\native-A-01' -Lote A
.\run_native.ps1 -VB6Exe $env:SORTEIO_VB6_EXE -EvidenceDir 'C:\Lab\native-B-01' -Lote B
```

## Extensão C1

`run_native.ps1 -Lote C` prepara e, somente com compilador autorizado, executa 24 verificações de oito helpers selecionados. A/B/C totalizam 56 verificações experimentais planejadas e 20 VAs representadas; não integram as 1470 originais. Lote C total 28 VAs reconciliadas, 20 fora deste recorte e basCONST sem denominador. Consulte [manifesto](lote_c/manifest.json). Workflow55 aceita A/B/C, preferindo execução local isolada. Workflow56 estendido para preparação dos três lotes. Nenhum VBP principal consolidado neste recorte.

## Lote C2 — mock-only ADO binder probes

Seven VAs selected: 004A11E0, 004AA570, 004AAF50, 004AB930, 004A3EE0, 004A3230, 004A9530; 56 checks planned (8 per case), existing mock classes, no SQL execution or provider activation. A+B+C1+C2: 27 distinct VAs represented, 112 experimental checks planned, zero executed. Workflow55 supports C2, native local isolated authorized environment still required. Workflow56 revision c8d569814b8baedcac8c475906a8bd29cbaee525 run 49686952351 pending final readback. C2 covers 7 of remaining 20 C VAs, leaving 13 outside these native probes and basCONST declarations pending. No changes to original 1470-check harness, no new DSX or certifications. VBP consolidated static link coverage remains 132/142.

C2 readback: PASS_WINDOWS_ABC_C2_PREFLIGHT, run 49686952351, job 153050614073, artifact 16949485878. Four lots staged, 112 checks planned, 0 executed. Logs and artifact metadata verified; ZIP not independently extracted. Native VB6 remains unverified; no functional certification or DSX promotion.
