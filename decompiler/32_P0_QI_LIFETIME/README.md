# Marco 05 — QI, ciclo de vida e CFG reverso
Base da4a5696478b6f308d1be30d800bf969249fdfd7. Workflow 17 49352475758, job 151877226164, artifact 16791601594: 4 testes, 14 regiões/925 bytes, 8 corpos delimitados, 6 imports, 12 ponteiros, 4 CFG estruturais sem stops/exaustão, 0 hits residuais, 122 MethodLinks, 16/32 controles, 3 streams, 23 DSX. Digest publicado pelo GitHub; rehash independente do ZIP no workflow 18.

## Recuperação por leitura dos bytes originais (pseudocódigo, não VB6 compilável)
- 66099675: QI candidato, zera *out, compara Data1, desvia em 6609968B/91/99 para 66096C80/49/DB9; caminho IID IUnknown compara os quatro DWORDs com 6601A0F0, publica this, sucesso em 66096F87 chama slot +4, retorna S_OK; ausência E_NOINTERFACE 80004002. Corpo descontínuo; não rotular QI completo.
- 66098159: QI auxiliar; compara IUnknown e IDispatch (66030710), além do IID com Data1 00020400 e possível comparação com GUID do objeto proprietário. Publica this ou ponteiro obtido de owner+28, chama slot +4 se saída não nula, senão E_NOINTERFACE. A comparação de GUID dinâmico não prova identidade do receptor em outro caller.
- 66098277: QI subobjeto; aceita IUnknown e 9BFBBC02-EFF1-101A-84ED-00AA00341D07 mediante comparação integral; publica this, chama slot +4 e retorna S_OK. Falha E_NOINTERFACE. IIDs identificados por bytes, sem executar.
- 66096F94(this, flags): chama 66096A9C; se bit0 de flags, HeapFree com prefixo this-4; retorna this. 66096A9C reinstala dez tabelas, trata +D8, libera referências +DC/+CC por slot +8, chama rotina do subobjeto +E8. Ownership global e identidade dinâmica permanecem abertos.
- 66096FB7(this): se +38 nulo retorna 8000FFFF; caso contrário chama 6606AD99 em 66096FD0 (rel32 E8 C4 3D FD FF) com +38, +54, 1, preserva retorno EAX da chamada; não atribuir nome de método original.
- 6609879E: seleciona ESI=arg2 ou [arg1+D0], libera/zera campos +40/+44/+50/+5C/+58/+60/+3C em caminhos condicionais, QI e releases intermediários, limpa referências; se substituição requerida, chama factory 6609871E, publica +D0, limpa +2C/+E4 do objeto ESI e chama slot +8. Falha segue CoDisconnectObject. A conexão com a vtable dinâmica ainda é hipótese; não declarar ownership concluído.
- 6601C675: bloco frio de 6600811E, extrai bit 15 de WORD [ [EDI]+88h ], armazena local EBP-4, retorna ao bloco quente via JMP rel32. Região adicional de blocos frios preservada sem rotular toda a função como corpo integral.

## MethodLinks, IStream e DSX
Releitura direta de Sorteio.exe e envJogoBingo.dsx: descriptor 0040D8FC tamanho 50h; +48h=004283EC; stream PE 00428487, DSX 15356 bytes, trecho PE 15340 bytes; remoção dos 16 zeros no offset 8 resulta em 0 diferenças. Não publicar bytes de conexão. ObjectInfo 0040EDDC+68h=0040F1A8; 0040EE3C=2. Isso reconfirma metadados, não produtor IStream nem base de vtable +6F8/+6FC. 23 comandos pendentes.

## Workflow 18
Fixa ZIP do Workflow 17; verifica locks e IIDs, rel32 destrutor, 3 tabelas QI, payload DSX e MethodLinks; indexa predecessores lineares (não runtime) para os 16 sites residuais, classifica entradas candidatas e registra referências de operandos dos 23 comandos por DISPID/recordset/descritor/ControlInfo/binder. Mantém os quatro CFG prévios, 3 contextos IStream, SQLite e fontes históricas intactas. Nenhuma promoção sem prova de receptor. Sem equivalência VB6. CI pendente.
