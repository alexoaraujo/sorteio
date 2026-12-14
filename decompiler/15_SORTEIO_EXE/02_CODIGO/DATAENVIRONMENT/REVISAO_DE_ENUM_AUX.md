# Enumerador auxiliar da coleção — 66028B40

Base fe0638440172c1c40d880ac40d6fcac091311683; runtime blob 794c35890febf980e4d86402a72bb58d83139110. Leitura PE e decodificação manual de recortes x86, não execução ou CFG integral. Os recortes podem incluir bytes adjacentes.

## Identidade
66050E7C passa ao construtor 660510F8 (ECX=base+4) seis argumentos: &IID 66030940, count (arg1 do alocador), stride 4, buffer (arg2 do alocador), stride de saída 10h, callback 66050EC1. IID bytes 0404020000000000c000000000000046 = 00020404-0000-0000-C000-000000000046 (IEnumVARIANT). 660511DF aceita IID_IUnknown em 6601A0F0 ou IID copiado em this+8, publica this e chama AddRef; outro IID retorna E_NOINTERFACE e zera out. Portanto a instância criada por 66050E7C é IEnumVARIANT; a vtable genérica pode servir outros IIDs.

## Layout
+00 vtable 66028B40, +04 refcount=1, +08 IID de 16 bytes, +18 count, +1C stride fonte, +20 posição (zero na alocação HEAP_ZERO_MEMORY), +24 buffer, +28 callback, +2C stride saída, +30 WORD zero. 660510F8 percorre buffer até buffer+count*stride e chama callback(0,elemento,0). RET 18h. O alocador retorna zero em falha, RET 8.

## Métodos
+00 660511DF QI; +04 66006E10 AddRef (incremento +4); +08 660511A0 Release (decremento +4, se zero chama destrutor); +0C 66051226 Next (RET 10h, callback modo 2, incrementa posição, preenche fetched se não nulo, zera sobra; modo 3 no rollback); +10 660512FE Skip (RET 8, limita posição ao count, S_FALSE se excede); +14 66051322 Reset (zera +20 e WORD +30, S_OK); +18 66051334 Clone (aloca buffer count*stride, copia, aloca 38h e chama construtor, publica out; erro 8007000E). Clone e Next ainda não equivalentes integralmente; não assumir todos os caminhos de falha. Em Release o contador não zero é retornado; o destrutor chama rotina de limpeza que percorre buffer com callback modo 1, libera buffer e condicionalmente a alocação do objeto.

## Callback 66050EC1
Dispatch por argumento 1: modo 0 consulta interface do ponteiro fonte, com caminho alternativo; modo 1 Release do ponteiro fonte; modo 2 inicializa destino VT_DISPATCH (9), copia ponteiro fonte e AddRef; modo 3 chama IAT 660019E0 sobre argumento 3. Modo 0 chama QI com IID 66030710, cuja identidade deve ser conferida; a identificação do IID e dos caminhos completos fica pendente. As ações observadas de modo 1/2 e o contrato de chamada do construtor são independentes dessa atribuição.

## Estado
23 DSX, duas bases MethodLinks, consumidor +14h 6610DCB8/DCF8, receptor 6606D4F3, IStream 0040D8FC e 6606CAFB/6606C74D integrais pendentes. 1470 previstas/0 executadas. Nenhuma promoção VB6 funcional.


## Errata de CFG — callback 66050EC1 (supersede a atribuição anterior)

A atribuição anterior dos modos 0=QI, 1=Release, 2=VT_DISPATCH e 3=VariantClear fica retirada. O import 660019E0 é VariantClear (OLEAUT32 ordinal 9) e 660019DC é VariantInit (ordinal 8), mas o CFG linear do callback tem ramos sobrepostos e contradiz os call sites 6605114C/66051183/66051266/660512E2. Consultar REVISAO_DE_ENUM_CALLBACK_CFG.md. Sem equivalência dinâmica; os modos permanecem não resolvidos.
