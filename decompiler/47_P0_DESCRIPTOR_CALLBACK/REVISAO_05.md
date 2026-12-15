# P0 — revisão 5: seletor de registros e origem de IStream

Base 18f1726fce31dd09871e594d29c59c3ea492848c. Leitura direta dos dois PEs originais, parse PE32 e interpretação local de instruções x86; 19 assinaturas e 18 chamadas diretas conferidas. Nenhum PE executado nesta revisão.

## 1. Seletor bruto 660C647E
Segundo chamador do normalizador 660C6334: 660C64AE. 660C647E recebe (GUID, out, header), lê WORD header+46h e DWORD header+50h, percorre registros pelo primeiro DWORD (comprimento). Compara 16 bytes em record+DWORD[record+4] usando REP CMPSB; no primeiro match chama 660C6334(out,record); retorna zero se não encontrado. Header original 0040CEAC+46h=12, +50h=004131A0. Com GUID de 0040D8FC+30h, replay da seleção encontra 004131A0 primeiro, 004132D0 segundo. Isso fecha a prioridade do seletor bruto para esses argumentos, não a identidade de 6606DA5B em heap.
O DWORD final 12Ch/25Ch não é lido por este seletor; seu consumidor continua aberto.
Cinco chamadas diretas a 660C647E: 66044DAB, 66045593, 66045884, 6606E432, 6607345F. Em 6606E432 a fábrica entra em fallback após HRESULT 800A02C9; passa GUID de record+84h, &out local, header de [owner+10h]+10h. Caminho condicionado; não alterar tratamento de licença/erro nem fingir execução.

## 2. Coleção runtime: ordem e deduplicação
6600899A adquire proteção local e chama 66008A3F em 660089C1. Este compara igualdade do ponteiro, primeiro no cursor +8h se válido, depois em ordem de vetor +4h, pares de 8 bytes, count +0Ch; retorna 1 e índice em out se encontrado, zero caso contrário. Hit em 660089C8 -> 6601C868 incrementa [pair+4h], sem append; miss em 660089EA escreve ponteiro em pair+0 e 660089ED incrementa count; count/capacity em +0Ch/+10h. Dois ponteiros distintos com CLSID igual não são deduplicados por este mecanismo. 6600C152 inicia enumeração no índice zero; 6600C1B1 chama busca por ponteiro e incrementa índice, retorna próximo se dentro de count. 6606DA5B compara GUID+84h..+90h e tag do template+37h, retorna primeiro elegível. A ordem concreta depende dos produtores e contexto, não pode ser substituída pela ordem física do EXE.

## 3–6. Proveniência e alias
A prova histórica de startup 6606E065/088 (run 49429958484) observou GUID DE, tag20h, alias zero e publicação no entry. Não observou 6605B60F nem 6605A310. O seletor bruto acima não é o mesmo mecanismo da consulta heap. Igualdade dos contextos em 6606E060 e 6605B60F, alias no ponto de uso e identidade do registro no callback permanecem abertas. Mantém-se 6604A2DC condicionado aos templates confirmados. Nenhum novo receptor efetivo certificado.

## 7. IStream +4h
6607C459 recebe stream e mode, escreve [this+4h]=stream, chama slot +4 (AddRef conforme ABI IUnknown), zera +28h/+2Ch, escreve mode em +8h e 1 em +30h. Cinco candidatos diretos classificados:
- 66079FCA: arg2 de 66079FB4, mode0.
- 6607A065: wrapper testa Seek inicial, em falha cria stream temporário via CreateStreamOnHGlobal; seleciona local ou arg2, mode0. Transferência posterior deve ser rastreada separadamente; não assumir conteúdo idêntico antes de cópia.
- 6608AC3C: arg2 de 6608AC26, mode0; 66088A91 IStorage::OpenStream CONTENTS, 66088AA5 repassa stream externo.
- 6608ACEB: wrapper análogo a 6607A065, local ou arg1, mode0.
- 6609FAC3: novo stream CreateStreamOnHGlobal(NULL,TRUE), mode2. Não é produtor direto do recurso bruto.
Cinco chamadas não provam cobertura dos indiretos. Não identificar qualquer um como stream de 004283EC sem cadeia def-use.

## 8. Gate MSDERUN
Vínculo estático de formato preservado; não houve prova de origem do stream na instância original. O histórico Windows isolado documentou falha de inicialização ADO e o teste com fixture local parou antes da avaliação de autorização; execução original completa requer ambiente de teste devidamente autorizado. Não contornar essa fronteira. Objetivos 6/7 originais OPEN, 23 DSX pendentes. Próximo: consumidor do DWORD final; rastrear identidade de cada registro normalizado na lista e contexto de 6605B60F; ligar o stream de recurso ao loader sem alterar mecanismos de autorização. Não promover equivalência nem alterar VB6.

## Readback CI
Workflow50 revision5 PASS 49657332104 / job 152946201337 / artifact 16934257898: v2/v3/v4/v5 validators passed; v5 19 locks, 18 edges, 12 raw records, first match 004131A0, five attach sites. Logs and artifact metadata verified, ZIP not independently extracted; 23 DSX pending and original objectives6/7 remain OPEN.
