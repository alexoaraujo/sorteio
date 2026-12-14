# Marco 05 — persistência e reconciliação de binders

Base ab3d01bb0cf46253b8240846b40f351d96b45301. Artifact 16792867656 baixado por conector, SHA-256 recalculado b7fbef8bba82a499128d567d7ad26c1176cbe909195f7821632d6ddb415b6f27, tamanho 34458697, CRC ZIP íntegro, 11 membros, SQLite integrity_check ok. Nenhuma execução de binário legado.

## Reconciliação
Os seis comandos do relatório anterior são quatro binders históricos (cinco CALLs; todos já presentes em DSX_INDIRETAS_BINDERS.csv e com boundary agreement no grafo) e duas coincidências de operando: LJMP seletor 04D5 e RETF imediato 04F7. Não são DISPIDs passados como argumentos. Nenhuma chamada nova. 23 pendentes. Ver candidate_reconciliation.json. Candidato CFG residual: 66006E9E -> 6601FC19 FF5214, 71 nós reversos, Ghidra owner 6e9e; Ghidra flow COMPUTED_CALL e salto 6601FC1C -> 66006F21. EDX=[EAX], push flag EBX==EDI, EBX+10h, [EBX+0Ch], EAX. Identidade de EAX não comprovada.

## QI e ownership — pseudocódigo de análise
66096C49: compara três DWORDs finais com IID em 660308F0 (Data1 10F); em match calcula this+4 e segue 66096CCC. 66096C80: árvore de Data1; em 114h compara GUID 660308E0, seleciona this+8; outras ramificações preservadas. 66096DB9: testa bit0 em this+70h; compara GUID em 66030A80, seleciona this+24h condicionalmente; caminhos seguintes calculam this+10h/+20h/+14h/+1Ch/+18h/+0Ch mediante comparadores integrais. Não atribuir IIDs às interfaces sem confirmar a associação de todos os ramos. 66096F87: carrega *out, chama [vtable+4] com interface publicada, retorna S_OK pela convergência 660996D4. 223 instruções e zero stops do CFG estrutural anterior; não prova ownership global.

6606AD99: QI IID 0000010A-0000-0000-C000-000000000046 (IPersistStorage), OleSave(pPersistStorage, arg2, arg3) via IAT 660019C4; SaveCompleted(NULL) via slot +20h, Release via +8h. Preserva HRESULT de OleSave quando negativo, caso contrário retorna resultado de SaveCompleted. Caminho distinto de IStream Load. Corpo delimitado por bytes.

660E3763: prefixo de criação de designer com seleção por flags do descritor, chamadas indiretas, releases, caminhos de HRESULT e composição de argumentos; sem ligação demonstrada a ObjectInfo 0040EDDC ou base MethodLinks. Não atribuir nomes aos calls não resolvidos.

6607CA7D: ECX aponta contexto; CreateStreamOnHGlobal([this+28h],FALSE,&stream) via IAT 66001948. IStream::Seek slot +14h (não Write): deslocamento assinado de 64 bits, EDX:EAX = arg1-[this+28h] via CDQ, dwOrigin=0 (STREAM_SEEK_SET), plibNewPosition=NULL; caminho condicional ReadClassStm via IAT 66001904; QI IPersistStream (660307F0), fallback IPersistStreamInit (66030800), Load +14h e Release +8h. Revalida ramo alternativo que lê CLSID e compara GUID, cria/substitui objeto se necessário. Stream local liberado ao sair; FALSE não transfere ownership HGLOBAL ao stream. O trecho não demonstra gravação do payload: o slot Write seria +10h. A criação e o posicionamento do stream são distintos do produtor do HGLOBAL. 6607CD25 chama diretamente 6607CA7D; entrada candidata do caller 6607CBDE. Não prova que contexto +28h seja 0040D8FC+48h nem produtor específico do designer. Não executar COM.

## Gate
Workflow 19 fixa o ZIP, compara observações com tabela histórica, checa PE/SQLite, reavalia callers e CFG residual por intervalos disjuntos, registra os contratos de persistência e preserva MethodLinks/23 DSX. Nenhuma promoção sem prova de receptor. Arquivos e binários históricos preservados. CI pendente de readback.
