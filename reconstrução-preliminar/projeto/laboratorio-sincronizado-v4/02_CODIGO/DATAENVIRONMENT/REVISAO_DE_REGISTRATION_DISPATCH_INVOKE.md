# Dispatch de registro de hosts e EVENT_SINK_Invoke

Base a102a903aced8174517ed23b84af22b2ad0dc59f; MSVBVM60.DLL blob 794c35890febf980e4d86402a72bb58d83139110. Leitura estática e interpretação manual de janelas x86; sem execução, compilação ou decoder independente nesta revisão.

## 1. Chamada de registro confirmada
6601F8C0 lê DWORD [EBX+28h] e mascara 0Fh para seleção de classe. Em 6601F8EC chama 6606DAF0 com dois argumentos; o retorno EAX é copiado para EDI, testado contra zero. Em 6601F8FB lê vtable [EDI], PUSH EBX, MOV ECX,EDI, CALL [EAX+30h] (6601F900). Nas sete tabelas 66029A80..66029C00 anteriormente confirmadas, +30h=6606DF91. Portanto este site é um dispatch concreto para a família de registro, condicionado ao retorno da fábrica. Não demonstra qual classe é efetivamente usada pelo DE em runtime.

6606DFB4 carrega argumento de [ESP+14h] em EBP após quatro saves; nesta cadeia esse argumento é EBX. 6606E00F e 6606E019 copiam os GUIDs de EBX+4/+14h para entry+44h/+54h. Após sucesso, 6601F918 lê WORD [ESI+44h], soma DWORD [EBX] (ADD EBX,[EBX]) e incrementa contador [EBP-8]. A soma avança o ponteiro de descritor por tamanho prefixado; o WORD lido é comparado ao contador. Isso identifica um loop de registros de comprimento variável. O bloco inicial EBX e a associação concreta ao GUID EE42864D-B17A-4963-A5C4-2B75BD3A2894 do DE ainda não foram provados.

## 2. QI delegado e placeholder
6604DF52 chama [EDX+8], não endereço de corpo de QI. A única ocorrência absoluta da constante 6601AD10 na região .text examinada está no inicializador 66009A92; não exclui stores calculados ou vtables alternativas. Os 16 DWORDs iniciais a partir de 6601AD10 repetem 660EA9C1. Esse stub passa 19h para 660EBA26, que testa estado global, chama auxiliares e, em 660EBA54, chama o ponteiro em 6610FC90 após PUSH 0FFh. O alvo inicial desse ponteiro no arquivo é 660ED1CF; não foi demonstrado o alvo efetivo em runtime nem o significado de 19h. Não é implementação normal de QI comprovada. Não promover +6F8/+6FC.

## 3. EVENT_SINK_Invoke
Export 660C9AFC começa por TlsGetValue, usando índice global 6610EE7C. Testa campos TLS+34h/+38h; quando ambos zero e flag bit 1 em TLS+A0h não setada, encaminha os nove argumentos de IDispatch.Invoke ao helper 0x660C98FE (call em 660C9B47); caso contrário retorna S_OK sem encaminhar. O helper testa IID_NULL, recupera contexto do sink, consulta quantidade WORD +10h e tabela +14h, busca DISPID e encaminha ao helper 0x660D64B3 em 660C9996. Falha de IID retorna DISP_E_UNKNOWNINTERFACE; caminho sem membro retorna HRESULT derivado de flags, ainda sem tradução completa. O descritor 0040F1B4 continua metadado de sink com zero eventos locais, não chamada de comando. Nenhum dos 11 templates DSX é prova de invocação de recordset.

## 4. Estado
15/15 assinaturas verificadas contra o blob. 23 DSX pendentes (11 receptores + 12 sem recordset); MethodLinks +6F8/+6FC candidatos, 1470 avaliações previstas e zero executadas. Nenhum corpo VB6/DSX promovido. Próximo: rastrear origem EBX no loop 6601F8C0, layout de registro de comprimento variável e associação GUID; resolver substituição owner+1Ch e helper 0x660D64B3; expandir def-use de receptores e slots. Preservar código, manifesto, cobertura e binários.
