# Revisão MethodLinks e inicialização do DataEnvironment
Base cc92190e678b1325cf38a962f7e28d0ef9917128. Leitura PE estática; sem executar COM, SQL ou VB6.

## MethodLinks
ObjectInfo 0040EDDC, +68h -> 0040F1A8; DWORD em 0040EE3C = 2. ControlInfo count 21 em 0040EE34. Entradas 0040F1A8/AC -> 0040F878/885 -> JMP rel32 0047ACD0/0047B890. Destinos confirmados; slots +6F8/+6FC continuam candidatos porque não existe âncora independente da base absoluta. O FuncTypeDesc de evento +1C não serve como âncora. Não alterar FORM_METHODLINKS_V4.csv.

## Inicialização 0047ACD0
Seis getters conBingo DISPID 03E9, cast IID _Connection 00000550. Quatro cadeias: _ADO.Properties +1C; Properties.Item +28; Property.Value put +20. IIDs originais e bytes dos 12 sites conferidos; dois nomes Item/Value conferidos com IDL Wine compatível (https://sources.debian.org/src/wine/10.0~repack-6/include/msado15_backcompat.idl), não com registro individual original ainda não extraído. Connection15.ConnectionString get +20 em 0047B546 e Open +50 em 0047B5A6 (registros originais ADO), opções -1 e dois BSTR vazios. HRESULT checks com IIDs e slots recuperados. Sem valores de configuração; caminho de erro 0047B720/+1C e 0047B787/+44 usa IID A4C466B8-499F-101B-BB78-00AA00383CBB, não ADO. Manter tratamento de erro pendente.

## 0047B890
Corpo: Redim 0047B8D4, cópia Variant BSTR literal Empty em 0047B8FE, rtcArray 0047B90C, Erase 0047B917, VarMove global 004DC038 em 0047B925, limpeza de exceção e RET 4 em 0047B95B. O adaptador Array("Empty") representa apenas caminho normal; não simula alocação, lower bound, SEH nem ownership exatos. O global não é exclusivo do designer: nove instruções mov ecx,004DC038 + call VarMove confirmadas em todo .text. Não confundir com global de instância 004DC064.

## 11 recordsets pendentes
Cada descritor ControlInfo tem backref ao registro e owner ObjectInfo 0040EDDC; confirmados 11 pares e offsets de objeto. Busca nos dez mapas por MOV [base+disp8] imediatamente após carga de Me ou global 004DC064, para os onze offsets, sem hit. Janela estreita, não análise de aliases, não demonstra ausência de execução. 64 referências literais ao global permanecem. Nenhum site DSX novo.

## Continuidade
23 comandos pendentes, 32 sites/11 comandos corroborados. Priorizar descritores de recordset e wrappers genéricos MSVBVM60/MSDERUN, ampliar análise def-use incluindo deslocamentos disp32 e endereçamento indireto, extrair métodos originais Property/Properties/_Connection e investigar erros 0047B720/787. 12 verificações estáticas; avaliações VB6 previstas preservadas.

## Complemento ADO original
Os oito sites Item/Value antes correlacionados via IDL foram confirmados na TypeLib original; ver [REVISAO_ADO25_EXPANDIDA.md](REVISAO_ADO25_EXPANDIDA.md) e DE_INIT_COM_CALLS.csv atualizado.


## Retomada — auditoria MethodLinks e persistência
Workflow 49451349599 / job 152225343709: etapa estática PASS_STATIC_RESOURCE_STREAM_FORMAT, artefato 16838047305 (1889 bytes, SHA-256 publicado 366bd2c93738d409de69ccc4664702b59e41b348816abdd90e117aecd94590f6; ZIP não rehashado). Ghidra não iniciou por diretório de projeto ausente; corrigido mkdir, nova execução pendente. MSVBVM60 run 49441848909: exit 124 no limite 620s; não promover recuperação semântica. MethodLinks: ObjectInfo 0040EDDC+68 aponta 0040F1A8; os dois thunks 0040F878/0040F885 saltam para 0047ACD0/0047B890. Base aritmética candidata 0040EAB0, zero referências DWORD literais. Busca FF /2 com disp32 +6F8/+6FC retorna três candidatos em 0048D845 (+6FC, IID literal 0041CBC0), 004D9256 (+6F8, IID literal 00422BAC), 004D930C (+6FC, IID literal 00422BAC). Nenhum usa o IID default de envJogoBingo (00428401); isso não exclui chamadas por registrador nem QI delegado. Auditoria automatizada preparada, CI pendente; não promove base nem receptor. Objetivo6 permanece parcial; 23 DSX pendentes. Nenhuma alteração de autorização, banco ou binário original.
