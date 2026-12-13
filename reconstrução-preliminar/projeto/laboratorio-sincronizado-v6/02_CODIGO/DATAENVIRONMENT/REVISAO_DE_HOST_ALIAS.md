# Seleção do host e aliases de envJogoBingo
Base dbacf8abd97928ee6ae610a036635da9a36d318c. Análise estática, sem execução. Blobs originais 794c35890febf980e4d86402a72bb58d83139110 / 5019e05de395fb5f3878bb2cc6ec959b7fc03f49 / c5c130af8992bc7558a7863a546f5d4fa3bd965b.

## Host
66068D85 lê request+8; se GUID zero (comparação com 6601AB38), usa request+4. Chama 66007907 em 66068DC4 e zera o ponteiro de saída indicado em request+1Ch. O GUID EE42864D-B17A-4963-A5C4-2B75BD3A2894 do DE não coincide com a constante especial 66028E40 nem com o intervalo de DWORD 87DC8401..87DC840B. Portanto, para esse GUID, o caminho estático esperado é a lista em [context+2Ch], a partir de 66068E46, comparando quatro DWORDs em +44/+48/+4C/+50 e seguindo +78. Se houver match, 66068E7B chama 66068EFE; caso não haja, retorna 8000FFFF. O helper 66075385 é um ramo especial, não o selecionado para este GUID. O GUID aparece três vezes no PE (0040D900, 00418AF4, 004283F1) e nenhuma nos arquivos MSVBVM60/MSDERUN; também não pertence às sete TypeInfos MSDERUN catalogadas. Isso não prova que seja CLSID registrado. A lista é preenchida em runtime; origem e identidade do host efetivo permanecem pendentes. Em 66068EFE há teste de tipo 20h, chamadas 660099B4/6606E3BC e AddRef em interface, sem estabelecer qual variante ocorre para DE.

## Associação
660CAC71 grava campos +08/+0C/+14, faz AddRef, QI via slot zero usando IID 00020400-0000-0000-C000-000000000046 em 66030710. Primeiro QI grava em +10h (660CACD1); segundo opcional em +18h (660CACFF). Em 660CAD21 publica objeto+1Ch e em 660CAD2C publica base. Há Release em caminhos intermediários e tratamento de HRESULT negativo; o ownership integral e a interface retornada ao chamador não estão resolvidos. 660D8F49 testa HRESULT em 660D8F7B e DISP_E_EXCEPTION (80020009) em 660D8F8B. Não afirmar equivalência de erros.

## Aliases
16/16 sites New2 possuem duas escritas idênticas C7 85 disp32 64 C0 4D 00 após a chamada (ramo criação e ramo já existente). Cada alias é lido antes da primeira chamada LateId já catalogada na janela limitada ao próximo New2 ou 180 bytes; 16 chamadas distintas existentes, nenhuma nova. Em 004CE333 há intermediário __vbaObjSetAddref (IAT 00401108, site 004CE35F), que requer rastrear vida útil. A matriz registra evidência local de carregamento, não prova completa de fluxo/ownership. Não duplicar os 32 sites existentes.

## Estado e retomada
17/17 verificações estáticas. Investigar registro da lista de hosts (escritas em context+2Ch e entry+44/+78) e referências às três cópias do GUID; rastrear 66068EFE/660099B4/6606E3BC e vtable realmente retornada. Depois, confirmar slots +6F8/+6FC, resolver 11 recordsets e 12 comandos sem recordset. 23 DSX pendentes; 1470 avaliações VB6 previstas, zero executadas.
