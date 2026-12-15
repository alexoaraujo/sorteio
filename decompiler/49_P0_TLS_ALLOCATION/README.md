# TLS: alocação, consumidores e propriedade

Análise estática de CFG, campo +2C, argumentos HeapAlloc e wrappers conhecidos. Candidatos rel32 não são prova de chamador. Sem execução original. Resultados sujeitos a readback CI.


## Alocação TLS — workflow 52 (15/12/2026)

[49615144793](https://github.com/alexoaraujo/sorteio/actions/runs/49615144793) PASS, job 152794903776. HeapAlloc 660037CF: heap [6610E6C8], flags 8, tamanho EC4h; escreve handle em bloco+0, soma 4, escreve ESI em payload+0, zera payload+A8/C4 e publica payload em objeto+2C (660037FA); ramo frio publica zero. Reader 66005887 usa TlsGetValue em 66005890, lê +2C em 6600589E e escreve ponteiro de saída 660058A3. 206 candidatos rel32 ao reader (não todos comprovados). Três alocações de objeto de 104h em startup 66003671, wrapper A 660729EA e B 66072CF3, distintas do bloco EC4h. CFGs initializer 32/33/0, startup 62/67/4, A 70/78/0, B 68/71/1, setter 23/22/0. A chama 660724AD, B chama 660723CA, ambos não confundidos com inicializador de startup. Próximas fronteiras: quatro destinos frios startup 6601E9DB/E2/E9/EA2D, extensão B 66072D88, helpers 660724AD/660723CA/660034EB. Receptor COM e identidade TLS global não provados; 23 DSX pendentes. Artefato 16915787559; readback de logs/metadados, sem reextração ZIP.


## Alocação TLS — workflow 52 revisão 2 (15/12/2026)

[49615364610](https://github.com/alexoaraujo/sorteio/actions/runs/49615364610) PASS, job 152795710820: três produtores locais do payload EC4h: 660037A6 (tag +30=1, writer 660037FA), 660724AD (+30=3, writer 660724F9), 660723CA (+30=2, writer 66072488). Todos usam cabeçalho de heap e backlink, zeros payload+A8/C4; tag 2 também prepara recursos antes de alocar. Semântica dos tags não nomeada. Startup 90/98/0 e wrapper B 75/79/0; A 70/78/0; helpers A 32/33/0, B 90/98/0; getter 660034EB 27/28/1 (6601EB7A), reader 19/20/0. Reader retorna 1 e publica +2C se contexto TLS não nulo, senão retorna 0 e zera out; isso não garante +2C não nulo. B publica EDI no out em 66072D93 após sucesso; caminho local não demonstra identidade de COM. Próxima fronteira: ramo 6601EB7A, cleanup 6600EDD0/6600EE63, consumidores do reader e alias entre registro de threads/TLS. 23 DSX pendentes; MethodLinks/IStream/receptor não resolvidos. Artefato 16916102094, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 3 (15/12/2026)

[49615622147](https://github.com/alexoaraujo/sorteio/actions/runs/49615622147) PASS, job 152796634490. Getter 660034EB CFG 30/31/0; ramo 6601EB7A carrega [ESI] em EAX, ECX=ESI e retorna ao dispatch slot+10 em 6600350C (nova busca se thread diverge). Cleanup 6600EE63 confirma leitura de +2C em 6600EEAD, subtração de 4 em 6600EEB4, HeapFree( [payload-4], 0, payload-4 ) em 6600EEBB, zeragem +2C em 6600EEC1, +28 em 6600EEC5 e +30 em 6600EEC8. Cleanup 6600EDD0 compara valor TLS com EDI (6600EE37) e zera TLS condicionalmente em 6600EE3F. Ambas rotinas leem tag +30; tratamento especial tag2 ainda incompleto. CFG cleanup A 55/61/3, B 42/46/3; 206/206 candidatos rel32 do reader são bytes E8 (CALL), fronteiras/owners não provados. Nove CFGs anteriores sem stops; total do lote 558 instruções/599 arestas/6 stops. Próximas fronteiras 6601EB83/6601EB8B/6601EBCC e 6601E68B/6601E695/6601E6F0; classificar consumidores do reader e rastrear alias até 6606E525/+EBC e 6604B0C1. 23 DSX pendentes, COM/MethodLinks/IStream não resolvidos. Artefato 16916680258, sem reextração ZIP independente.


## Alocação TLS — workflow 52 revisão 4 (15/12/2026)

[49616445697](https://github.com/alexoaraujo/sorteio/actions/runs/49616445697) PASS, job 152799591911. Seis ramos frios de cleanup recuperados: 6601EB83/6601EB8B/6601EBCC e 6601E68B/6601E695/6601E6F0. Cleanup A 87/98/0, B 78/86/0; tag 2 tem tratamento condicional de evento e liberação de recursos. Total 13 CFGs, 794 instruções/857 arestas/0 stops (escopo estrutural, exclui corpos de callee não analisados). Reader: 206 candidatos E8, 147 alcançados por CFG (2 em raízes já revisadas, 145 apenas raízes candidatas), 59 sem hit, 547 raízes candidatas examinadas; ownership não provado. Payload EC0h, campo EBC ocupa últimos 4 bytes; factory 6606E517 -> reader e 6606E525 store; accessor 6606E551 -> reader e 6606E55D load, ambos seletor 6610E470. Aresta direta 6604B0C1 -> 6606E544 validada; identidade do objeto efetivo não comprovada. Próxima fronteira: função proprietária do chamador 6604B0C1, 6606E581, 66044F4B, raízes residuais e alias. MethodLinks/IStream/23 DSX ainda pendentes. Artefato 16916626625, logs e metadados; ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 5 (15/12/2026)

[49616722173](https://github.com/alexoaraujo/sorteio/actions/runs/49616722173) PASS, job 152800583786. Entrada candidata 6604B0AA (célula alinhada, 23/23/0) alcança 6604B0C1 e 6604B0C8; out em objeto+128h, fallback 66044F4B se out nulo. 6606E581 20/21/0, chama reader com seletor 6610E470, limpa payload+EBC e chama slot+8 do ponteiro anterior se não nulo. Factory GUID 660307C0 IClassFactory2 e 6601A0F0 IUnknown. Fallback 92/103/4 ainda parcial (66045049, 6604504F, 660450C5, 6604511C). Reader 147/206 alcançados estruturalmente, agora 3 em raízes do lote, 59 sem hit. Arestas brutas factory 66068F65, followup 6604B0C8/6606E3C6. Receptor COM efetivo, alias global, MethodLinks, IStream e 23 DSX não resolvidos. Artefato 16916216583; ZIP não reextraído independentemente. Próxima fronteira: ampliar fallback, localizar células do owner e rastrear chamador da fábrica.
