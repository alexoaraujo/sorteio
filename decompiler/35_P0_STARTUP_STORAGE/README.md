# Marco 05 Sorteio — proveniência do descritor e storage externo

Base imutável de3927609832a4baa048bfdfa8d956bbcd35386b. Leitura direta dos PEs originais via conector, mapeamento de seções, interpretação x86 e objdump i386 dos trechos de inicialização, dispatcher e wrappers de storage. Sem execução de PE, COM ou VB6. CI reproduz byte locks e CFGs. Nenhuma nova chamada DSX promovida.

## Raiz concreta do descritor 0040D8FC
- PE entry 0040CC20 empilha 0040CEAC (assinatura VB5!), chama thunk 0040CC18 para IAT 004012E0, ordinal 100 do MSVBVM60, export ThunRTMain em 6600357C.
- 660035A4 carrega o header de [EBP+8], publica em 6610E76C, 660035D3 chama 66003634 com header como arg1. Em 66003634 EDI=arg1; 66003668 guarda EDI em contexto+120h e 660036CD repassa EDI para 6600386D. No ramo de inicialização, 66003954 passa EDI a 660079C3; 660079EC -> 66007A6B preserva [EBP+8] como arg1; 66007ABC -> 66007BDA repassa ESI=header; 66007C00 -> 66008D68 repassa arg1, carrega ESI. Não afirmar que todos os caminhos de erro/sucesso são executados.
- 66008DA2 testa WORD [ESI+44h], 66008DA7 lê [ESI+4Ch], entra no laço 6601F8C0. No header concreto +44h=10 e +4Ch=0040D8AC. 6601F91C avança EBX pelo tamanho do registro. Dez registros 50h, segundo 0040D8FC, tipo 6, CLSID em +30h 3D5C6BF2-69A3-11D0-B393-00A0C9055D8E e +48h=004283EC. Portanto a origem estática e o caminho de processamento do descritor foram ancorados; chegada dinâmica ao segundo registro condicionada ao sucesso do anterior.
- 6601F8C0 mascara tipo com 0Fh; tipos 6/7 selecionam 7 em 6601F8E3; 6601F8EC -> 6606DAF0. Se alocação bem-sucedida, 6606DB60 instala 66029B40. 6601F900 chama slot +30h, célula 66029B70 -> 6606DF91. 6606DFBB guarda descritor no objeto+20h; switch 6606E0F9[6] -> 6606E054. Neste ramo, 6606E060 passa &descritor+30h e tipo 20h a 6606DA5B, que compara GUID e tag em registros internos. 6606E071 publica retorno em child+74h e 6606E088 -> 66008A7E; converge a 6606DFFE, copia GUIDs +4/+14 e campo +24. Não prova que o registro encontrado seja não nulo, nem leitura do payload +48h ou MethodLinks.
- A cadeia de metadados agora é concreta, mas não é ligação def-use completa entre 004283EC e o IStream do designer.

## Storage externo e chamadas do produtor local
- 66088A41 usa IAT 660019C8 StgOpenStorage, nome do arquivo [EBP+0Ch], modo [EBP+10h], fallback 20h. IStorage::OpenStream em 66088A91, slot +10h, nome UTF-16LE CONTENTS em 6602B348, modo 10h, saída [EBP-8]. 66088AA5 repassa stream e this-98h a 6608AC26; 66088ADD libera referência local e 66088ACD libera storage. 6608AC3C instala o stream em contexto local com 6607C459; 6608AC44 -> 6607C97B produz HGLOBAL conforme revisão anterior. Trata-se de caminho de armazenamento externo, não prova de origem do recurso DE embutido.
- 66079FB4 recebe stream por arg2, 66079FCA attach, 66079FD2 produtor, 66079FED -> 6607A1A0 com IID 66030800, reset e destrutor; 6608AC26 recebe stream por arg2 e 6608AC6F -> 6608AE94. Cinco tabelas e stores associados em evidence.json. 6602B580/6602B8D8/6602C2E0 instaladas em objeto+108h, slot +3Ch -> 6608AC26; 6602B380 em +19Ch, slot +14h -> 66088A41; 6602A3F0 slot +14h -> 66079FB4. Sem atribuição de classe nominal por mera tabela.

## Receptor 6606D4F3
6606484B carrega [arg1+34h], testa flags, chama 660A5D65 em 66064883. Helper seleciona primeiro elemento não nulo elegível na coleção (bit1 child+26h rejeita). 66064895 passa o EAX selecionado como arg1 de 6605AE3D, que o repassa como arg2 a 6606D477 no site 6605AF0C. Em 6606D4F3, o receiver vem de arg2. Identidade da vtable do child ainda não demonstrada; não promover site a 6602AE88.

## Gate
122 ponteiros MethodLinks preservados; +6F8/+6FC sem base absoluta; 23 DSX pendentes. Próximo: recuperar consumers de child+74h / descritor+20h, leitura de +48h e ligação com MSDERUN::Load; rastrear writer de coleção+34h e vtable do objeto selecionado. CI pendente de readback.
