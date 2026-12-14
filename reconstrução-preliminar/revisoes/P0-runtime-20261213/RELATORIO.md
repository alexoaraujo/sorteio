# Revisão P0 — runtime VB6, erros COM, DSX e MethodLinks

Base de leitura: 50befa828c7f8519d0346bcfb2981429fc9196e6. Fonte: Sorteio/MSVBVM60.DLL, blob 794c35890febf980e4d86402a72bb58d83139110; OLEAUT32.DLL blob 32fea239ac0fdd4cad7d8b8f344da42b77fecfad. PE32 ImageBase 66000000. Foram lidos os bytes via GitHub, desmontados seis trechos com GNU objdump i386 e verificados 16 CALL rel32 por leitura de bytes. Não executar binários, COM, SQL ou VB6. O marcador publicado da raiz não continha a lista exata de endereços solicitados; esta revisão parte dele e incorpora a lista fornecida pelo mantenedor, sem alegar recuperação de trabalho não publicado.

## Corpos e limites
- 660DA398–660DA47D: lê WORD [ESI+2], separa low nibble 4 e 5; tipo 5 condicionado pelos bits 0100h/0080h/0200h. Chama 6601B1C8 para localizar destino, e 660DB9A9 para operação auxiliar; flag 20h usa 660DA335, flag 40h lê DWORD via 660DADE9, flag 80h lê WORD via 660DADC9. Tipo 4 aloca BSTR (SysAllocStringLen em 660DA454), tamanho WORD [ESI+8], armazena ponteiro; nulo -> 8007000Eh; chama 660E1D26. Incrementa contador indireto em 660DA412. RET 10h. Sem nome semântico dos descritores.
- 6601B1F8–6601B242: prepara três argumentos para 6601B243. Low nibble 5 toma desvios 6602105A/6E/84; os dois primeiros testam bit 0100h e chamam helper ou retornam a fluxo comum; terceiro lê WORD [ESI+8]. Rotina usa tabela de saltos em 6601B2B0 no helper; branches não totalmente traduzidos. Não confundir com VARIANT vt sem prova do layout.
- 660D8351–660D83F0: CreateErrorInfo (660D835A); se sucesso, executa callback não nulo [registro+18h] e zera campo; chama cinco slots +0Ch/+10h/+14h/+18h/+1Ch de ICreateErrorInfo (SetGUID, SetSource, SetDescription, SetHelpFile, SetHelpContext), com GUID em 6601AB38 e campos +4/+8/+0C/+10. QueryInterface IID_IErrorInfo (1CF2B120-547D-101B-8E65-08002B2BD119) em 660D83C7, SetErrorInfo(0, p) em 660D83D2, Release em 660D83DE e 660D83E7. Falha CreateErrorInfo preserva HRESULT; restante retorna zero. Não é IConnectionPoint::Advise.
- 6600E194–6600E1BE: se ponteiro não nulo, SysFreeString nos campos +4/+8/+0C e rep stosd zera oito DWORDs (32 bytes), RET 4. Layout compatível com EXCEPINFO x86, identidade final do registro depende do chamador.
- 660850C6–66085119: chama 660693AC, instala oito vtables nos offsets 0/4/0C/10/14/18/1C/20, chama 66085060, retorna this; CALL direto em 6608515D.
- 6602AE88+30h = 660851EF. Corpo compara arg1 com 2Dh e 44h, chama 6603488A no ramo geral, 66084D9A em 44h, 66074B39 em 2Dh e 660516EB se ponteiro retornado não nulo. Identidade do chamador indireto e do receptor ainda não demonstrada; construtor não equivale a caller do slot.

## Pendências delimitadas
IConnectionPoint::Advise: slot ABI x86 +14h (IUnknown + três? ordem: GetConnectionInterface +0Ch, GetConnectionPointContainer +10h, Advise +14h); nenhum site/receptor validado nesta revisão. Não confundir SetErrorInfo com Advise.
ISSColumn DISPID 10h: inventário anterior registra membros próprios 27h–2Fh e RemoveAll com *offset* 10h, DISPID 2Bh. Não resolve DISPID 10h; investigar propriedades herdadas/VARDESC da TypeLib original. Não promover nome por coincidência de offset.
IStream: import CreateStreamOnHGlobal em runtime 66001948 e MSDERUN 572121D4, seis e três candidatos de chamada respectivamente, listados no JSON. Ainda não há prova de fluxo até Load/Init ou registro DSX.
DSX: 34 comandos; 23 sem site corroborado, 11 com Recordset e 12 sem; 32 sites de 11 comandos mantidos. Lista congelada de pendentes em DSX_PENDENTES.csv. Nenhum novo site certificado.
MethodLinks: 0040F1A8 -> 0040F878 -> 0047ACD0, 0040F1AC -> 0040F885 -> 0047B890; dois destinos estáticos anteriores. +6F8/+6FC continuam candidatos. Evento de inicialização +1Ch não prova base pública.
Casos residuais: três desvios de 6601B1F8 incluídos em evidência bruta; terminar 6601B243 e helpers 660DA335/660DB9A9, provar classificação e chamadores.

## Reprodução
O script analisar_runtime.py valida Git blob SHA-1 (formato git), compara todas as janelas byte a byte, verifica rel32 e vtable, e grava desmontagem em diretório de saída independente. Não modifica originais. Esta sessão verificou bytes por JavaScript e desmontou seis trechos com objdump; o script incluído não foi executado integralmente contra checkout local por indisponibilidade de rede no container. Não altera a suíte histórica V6.

## Estado
1470 avaliações VB6 previstas / 0 executadas / 0 VAs certificadas; sem promoção de equivalência. Snapshot V6 preservado. Próximo: def-use de 660851EF desde instâncias criadas por 660850C6, identificar IConnectionPoint/IID e cookie; VARDESC/hierarquia ISSColumn; ligar cada candidato CreateStreamOnHGlobal a consumidor real; fechar casos residuais, 23 DSX e base MethodLinks.
