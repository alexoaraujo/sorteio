# Registro de hosts DE e contrato IUnknown interno

Base db070d700af6c2676780b276ce74a074aecab871. Runtime blob 794c35890febf980e4d86402a72bb58d83139110; PE blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Análise estática, recortes desmontados com GNU objdump, 15 assinaturas relidas sem divergência.

## IUnknown interno e referência
66009740 escreve inicialmente [ECX+4]=66019F20, [ECX]=6601AAE8 e substitui [ECX+4] por 6601AAD8. O construtor 66009A5E instala 6601ACF0 em objeto+78h em 66009A9F. A tabela contém 6604DEFD, 66009DA7, 6600CAD7 e DWORD zero subsequente.
- 6604DEFD compara quatro DWORDs do IID com 6601A0F0 (IID_IUnknown). Se igual, escreve this no out, chama AddRef (+4) e retorna S_OK. Para outro IID, lê [this+4], soma 1Ch e chama slot +8 com this interno, IID e out. Esse slot não deve ser rotulado Release: sua ABI aqui recebe três argumentos e retorna o HRESULT delegado. Recuperar destino concreto antes de nomear.
- 66009DA7 lê owner=[this+4], incrementa owner+8 e retorna contador. 6600CAD7 decrementa o mesmo campo; quando zero, testa owner+58h, com ramo a 6601BC45 ou chamada 6600CAFD. Não afirmar destruição completa ou ownership público; não há execução dinâmica.
- A interface retornada por +78h é IUnknown interno confirmado; +6F8/+6FC não são membros dessa tabela. O objeto retornado por QI para IID do designer ainda precisa ser rastreado.

## Produtor e remoção da lista
66050C2A aloca A0h bytes, conserva ponteiro de heap e avança quatro bytes. Inicializa subestrutura +24h, instala 66028AE4. 66050C61 escreve entry+7Ch=arg; lê context=[arg+10h]; em 66050C6A grava context+2Ch=entry e em 66050C6D grava entry+78h=antigo head. 66050C72 chama 66007E51, verifica HRESULT. Isto corresponde aos offsets lidos por 66068E46/66068E74.
66050BB2 remove a entrada: 66050BC7 atualiza head se a entrada é a primeira; 66050BED escreve predecessor+78h=entry+78h se interior. O caller de remoção 66050CA0 chama 66050BB2. O produtor é chamado em 6606DF98 (rel32 -> 66050C2A). Em 6606E001, quatro MOVSD copiam 16 bytes de [EBP+4] para entry+44h; outras quatro copiam de [EBP+14h] para entry+54h. Isso identifica o produtor dos GUIDs comparados em 66068E57/5C/64/6C. O valor concreto para o host DE não foi seguido até essa entrada; o EBP do recorte deriva da pilha do registrador, não assumir frame convencional. Em caso de falha de inicialização, retorno zero em 66050C7B; rollback integral ainda não resolvido.

## Descritores do PE
Busca absoluta DWORD em todo o blob (endereço VA=00400000+raw para os hits na .text): 0040EE54 -> 0040EE10, 0040EE20; 0040EE5C -> 0040EE30; 0040EE60 -> 0040EE28, 0040EE38, 0040F1B4; 00418AD4 -> 0040EE18; 00418AF4 -> 0040EE58. São vínculos de dados, não chamadas. Não atribuir semântica de MethodLinks sem consumidor efetivo.

## Estado
23 DSX pendentes (11 receptores, 12 sem recordset); +6F8/+6FC candidatos; 1470 avaliações previstas, zero executadas. Nenhum corpo VB6 promovido. Próximo: rastrear caller de 6606DF91 e origem do bloco EBP+4/+14h, falhas/remoção, QI delegado em 6604DF52 e relação com descritor 0040F1B4. Preservar binários, fontes e demais prioridades.
