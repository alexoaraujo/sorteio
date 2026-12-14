# IPersistStreamInit e stream DE embutido
Base c9bd55dd1a55771d3ae9fe030f6264463d1e838c. Blobs runtime 794c35890febf980e4d86402a72bb58d83139110, PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, DSX cb29b8f2043ce0500117d80394c4c1df02243f5a, MSDERUN c5c130af8992bc7558a7863a546f5d4fa3bd965b. Parse PE32 por seções, scan GUID/DWORD, interpretação de instruções x86 e cálculo rel32. Nenhum binário executado.

## Contrato
IID 7FD52380-4E07-101B-AE2D-08002B2EC713 = IPersistStreamInit, 66030800 no runtime e 57213090 no MSDERUN. IUnknown +0/+4/+8; IPersist GetClassID +0Ch; IsDirty +10h; Load(IStream*) +14h; Save +18h; GetSizeMax +1Ch; InitNew +20h. QI 57204A04 retorna base+48h para este IID; vtable 572126A0 slot +14h (572126B4) = 57204C4C. Nome Load confirmado por ABI e leitor de stream da revisão anterior.

## Caminhos do runtime
18 referências absolutas ao endereço do IID, uma ocorrência integral no runtime, zero no EXE (scan literal, não prova ausência de referências indiretas). 6604555B -> 660460C9 (wrapper de QI que consulta objeto+128h); se sucesso 6604556F chama +14h com local [EBP-8], Release posterior. 660751B0 QI IPersistStreamInit, fallback 660751C5 IID 00000109 (IPersistStream), converge a 660751D6 Load com arg [EBP+0Ch]. 6607CD25 -> 6607CA7D: CreateStreamOnHGlobal em 6607CA92, IStream::Write em 6607CAB1, ReadClassStm 6607CAC6 ou 6607CB36; QI IPersistStream e fallback IPersistStreamInit, Load em 6607CB05/6607CBB9, Release. Wrapper 6607CA7D tem argumentos ainda não ligados ao registro original 0040D8FC. Candidatos concretos de Load via COM, não prova de qual é executado para envJogoBingo. Não confundir 6607C610 (OleSaveToStream) com Load.

## Stream e mapa
DSX inteiro equivale ao PE 00428487 em diante com inserção de 16 bytes zero no offset 8. Comparação byte a byte: 15356 bytes DSX, 15340 bytes PE, magic PE 0042848F, payload size 3BD8h; fim exclusivo 0042C073. Para cada registro DSX >=24, VA=00428487+offset-16. Mapa com 35 entradas (1 conexão +34 comandos), incluindo 23 pendentes de call site. Não reproduzir conteúdo de conexão. O mapa prova origem dos metadados no PE, não execução nem recebimento do stream pelo caller específico.

## MethodLinks
0040EDDC+68h aponta 0040F1A8; duas entradas 0040F878/0040F885, já ligadas a 0047ACD0/0047B890. Nenhuma âncora absoluta nova de vtable; +6F8/+6FC seguem candidatos. Não confundir slot Load +14h da subinterface MSDERUN com slot de método VB6 do designer. 23 comandos têm metadados e VA serializado, 11/34 têm calls corroborados (32 sites); não promover as 23 chamadas. 1470 avaliações previstas, 0 executadas, 0 VAs certificadas.

## Retomada
Rastrear origem do buffer/objeto de 6607CD25, 6604556F, 660751D6 até descritor 0040D8FC (+48h recurso); seguir builder do designer 660E3763 e MethodLinks, ampliar def-use dos 23 DISPIDs e receptores. Preservar fontes funcionais até prova.
