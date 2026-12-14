# Revisão callback IDispatch e subinterfaces da coleção

Base a362ab2ffc183b719fa20b75dbbbc259568387e0; runtime blob 794c35890febf980e4d86402a72bb58d83139110. Extração de 15 recortes originais e decodificação manual parcial, sem execução ou CFG integral.

## Callback
66030710 = 00020400-0000-0000-C000-000000000046 (IDispatch). Corrige a pendência do relatório ENUM_AUX. 66050EC1 despacha modos 0..3 por decrementos de EAX: modo 0 consulta interface IDispatch no elemento fonte, modo 1 Release, modo 2 escreve VT_DISPATCH e AddRef, modo 3 chama IAT 660019E0 com argumento 3. A identidade do import e o fluxo integral de falha do QI ainda não foram verificados.

## Subinterfaces da coleção
6602D3D8 slots +0/+4/+8/+C = 660A5E8D/660A5F0F/660A5F2B/660653DC. 6602D3C8 slots correspondentes = 660A5E88/660A5F0A/660A5F26/66078173. Os três primeiros destinos da segunda tabela começam com SUB DWORD PTR [ESP+4],4 e caem diretamente no método da primeira. 660A5F0F incrementa contador +8 após helper; 660A5F2B decrementa +8 e executa caminho condicionado a zero. 660A5E8D compara DWORD inicial de IID com 00020400h e outros valores, não inferir IID completo a partir de um DWORD. 660653DC zera out e retorna S_OK; 66078173 retorna S_OK. Não provar tamanho total das tabelas ou semântica de todos os slots.

## Fábrica e host
6610DCB8 contém 6608526D em +10h e 66085131 em +14h. 66008109 encaminha argumentos para helper adjacente via CALL rel32; não demonstra chamada do campo +14h. 6606DF91 recorte confirma cópias MOVSD dos GUIDs, origem concreta ainda pendente. Recortes de 6605A3E8 e 6608526D registrados sem promoção de identidade.

## Pendências
Completar 6606CAFB/6606C74D com decoder alinhado, identificar IAT 660019E0 e fallback QI, rastrear consumidor +14h, receptor 6606D4F3, GUID host, IStream 0040D8FC e comandos DSX/MethodLinks. 23 DSX e 2 bases pendentes; 1470 avaliações previstas, zero executadas. Nenhuma alteração funcional VB6.


## Errata — callback e CFG

A identificação do IID 66030710 como IDispatch está confirmada pelo GUID, mas não confirma por si só que o slot +0 seja QueryInterface padrão. A atribuição anterior de modo 3 a VariantClear fica retirada. Os JEs de 66050EC1 compartilham ZF e criam entradas sobrepostas; o fluxo linear conflita com os quatro call sites. Ver REVISAO_DE_ENUM_CALLBACK_CFG.md e DE_ENUM_CALLBACK_CFG.csv. Subinterfaces +8 slots e 3 adjustor thunks permanecem apenas evidência estrutural.
