# P0 — revisão 3: publicação, alias, layout e persistência

Base 147ab46cbfdd80c68b4cd92ab5a5b2399a568791. Releitura direta dos três PEs originais; 61 byte locks, 14 rel32, 54 células nas onze tabelas (prefixos, não extensão integral), quatro DWORDs de fronteira. Objdump i386 local dos recortes selecionados. Revalidação anterior: 47/47 locks e 20/20 CALLs de evidence_v2.json por leitura PE. Clonagem direta indisponível (DNS). Nenhum PE executado nesta revisão. Nomes descritivos, não símbolos originais.

## 1. 6606E071: publicação de registro
6606DF98 -> 66050C2A aloca A0h bytes, retorna base+4 com tabela 66028AE4 em 66050C57. 66050C61 escreve entry+7Ch=owner, 66050C6A atualiza contexto+2Ch, entry+78h=antigo valor; 66050C72 -> 66007E51 registra. 6606DF9F guarda entry em owner+18h, 6606DFBB guarda descritor em owner+20h. Para tipo 6 de 0040D8FC, 6606E054 carrega contexto [owner+10h], 6606E060 consulta GUID descriptor+30h/tag20h, 6606E071 escreve retorno (inclusive possível zero) em entry+74h. 6606E085 passa exatamente o campo ao 66008A7E em 6606E088. A evidência dinâmica histórica do run 49429958484, documentada em 37_P0_THREAD_REGISTRY_QI/README.md, registrou DE GUID/tag20, alias zero e mesma associação; não é observação nova nem passagem pelo callback 6605A310.

## 2. Campo +28h: produtor concreto no construtor
Não confundir entry do passo 1 (A0h) com objeto criado por 6604A2DC (1A0h). Cadeia: 6604A313->6604A263; 6604A26E->66044389; 66044394->660693AC; 660693B7->66033014. 6603301C lê arg1, 6603303C escreve [this+28h]=arg1; 6603303F lê arg2, 66033053 escreve [this+30h]=arg2. Portanto, se 6605A310 escolhe o callback 6604A2DC, o objeto novo recebe o registro efetivo ou alias em +28h e o parent EBX em +30h. Este é o vínculo local de retorno, não prova de igualdade entre entry+74h e objeto+28h. Varredura bruta rel32 encontrou 25 candidatos diretos para 66033014; não são lista exaustiva de escritores/aliases nem todos são tipo20.

## 3. 6605B60F: GUID/contexto
Após IIDFromString (IAT 660019A0) com HRESULT >=0, usa GUID local [EBP-10h], ECX=EBX=arg1 original de 6605B589. 6606E060 usa ECX=[owner+10h], &descriptor+30h. Em 6605AEB8 arg1=[parent+2Ch], arg5=[[child+28h]+24h]; portanto, igualdade dos contextos e do GUID não decorre do resolvedor compartilhado. Há dois registros externos com CLSID DE (004131D8/00413308). Instância específica não demonstrada.

## 4. 6605B620: fallback tag13h
Se primeira busca tag20 retorna zero, chama o mesmo resolvedor com 13h. 6606DA5B exige byte [record[0]+37h] igual ao tag pedido. Retorno nulo falha; retorno não nulo converge em 6605B629/62B, onde só tag20h passa. Logo, para registro estável, alternativa tag13h é rejeitada e sai com 16Bh; não é segundo caminho de sucesso normal. Alteração concorrente após retorno não foi provada nem descartada. Não atribuir semântica nominal ao tag13h.

## 5. 6604A2E2: alias
EDI=arg1; EAX=[EDI+4], se não nulo substitui EDI. 6604A313 passa registro selecionado e arg2 ao construtor; 6603303C publica essa seleção. 66008136 aloca 114h com flags 8, campo inicialmente zero no caminho de alocação. Run histórico observou alias zero no lookup de startup, não no callback. Não equiparar alias ao valor do par de cache ou registro auxiliar; não há writer/ausência de mutação provados no intervalo efetivo.

## 6. 6604A263: layout corrigido
Oito tabelas nos campos baixos +0,+4,+C,+10,+14,+18,+1C,+20; MAIS dois stores finais em +D0 e +D4, total dez sobrescritas no construtor. 660443CE instala tabela herdada em +11C (66028428). Onze bases e 54 slots iniciais em evidence_v3.json. 6604A2C0->6604A218 zera 5 DWORDs a partir de +174h, ajusta WORD +184h e zera +194h/+188h/+18Ch, modifica flags +24h. Não inferir todos os IIDs ou extensões. Slot +14h da tabela principal 660288A0 é 660694D8, distinto da tabela de callbacks de metadados. 6604A2DC não é IPersistStreamInit::Load.

## 7. Destino 6605A310
Templates 6610E410/6610E3D0 continuam válidos condicionalmente (+14h=6604A2DC). Se entrada efetiva for um desses registros e alias selecionado válido, cadeia prova alocação e escrita +28h. Não há prova de que arg5 seja o registro vindo especificamente de 0040D8FC. Exige identidade de ponteiro/thread/contexto, tabela de callback e alias no ponto de uso.

## 8. 004283EC / IStream
Descritor original: +44h=0, +48h=004283EC. Recurso começa FF CC 31 00 00, seguido de GUID igual a descriptor+4h, reforçando identidade estática. 0042848F header (27083417,00020001,00003BD8), payload 34 comandos/1 conexão conforme histórico. Em 6606E2EC o zero bloqueia leitor de +40h/+48h (6606E2F6). Não é produtor para este estado. MSDERUN original: 57212678+18h=57204EA7 (IPersistStorage::Load), OpenStream +10h em 57204EBF, Load +14h e Release; 572126A0+14h=57204C4C (IPersistStreamInit::Load), Read +0Ch e comparação magic/versão. Ambos IIDs relidos. Outros consumidores candidatos 6604556F, 660751D6, 6607CD25->6607CA7D sem transporte provado do recurso. Ligação de formato não é proveniência do IStream.

## Gate
1 e 4: contratos locais estáticos fechados; 6: layout e prefixos estáticos fechados; 2,3,5: parcial quanto à proveniência global; 7,8: identidade e stream não certificados. Objetivos originais 6 e 7 do Marco05 OPEN, DSX 0/23 novos, 23 pendentes. Sem alteração dos binários, VB6 ou equivalência. Reexecutar validate_v2.py e validate_v3.py; novo CI ainda não confirmado. Próximo: identificar seleção das duas entradas DE, demonstrar se entry+74h chega a 6605B60F/6605A310, capturar alias e ponteiros efetivos sem contornar autorização e rastrear produtor IStream. Preservar demais fronteiras.

## Readback CI

Workflow50 49653310580 / job 152931737107 / artifact 16934035711 PASS: v2 47 locks/20 edges/2 templates; v3 61 locks/14 edges/54 cells; both validators executed on original blobs. Log and artifact metadata readback verified; ZIP not independently extracted. No actual receiver, callback or stream proof; original objective6/7 OPEN, 23 DSX pending.
