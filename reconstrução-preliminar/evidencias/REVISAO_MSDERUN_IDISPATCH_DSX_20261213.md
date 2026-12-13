# P0.05–P0.07 — IDispatch do MSDERUN e catálogo DSX

Base 6185168990e8ca12802b39c0423b8bff8f62b6f3; Sorteio/MSDERUN.DLL blob c5c130af8992bc7558a7863a546f5d4fa3bd965b. PE32, ImageBase 57200000. Leitura estática via GitHub; interpretação manual x86 e asserções de bytes/rel32 em JavaScript. Sem execução de DLL, COM, SQL, VB6 ou binário original. Nenhuma alteração de licença, geração de sorteios ou banco.

## Sete slots
| Slot | Thunk | Hex (10 bytes) | Destino | Método |
|---|---|---|---|---|
| 00 | 57205768 | 836C24041CE9F8EDFFFF | 5720456A | QueryInterface |
| 04 | 57205772 | 836C24041CE905EEFFFF | 57204581 | AddRef |
| 08 | 5720577C | 836C24041CE90BEEFFFF | 57204591 | Release |
| 0C | 57205786 | 836C24043CE9AD1C0000 | 5720743D | GetTypeInfoCount |
| 10 | 57205790 | 836C24043CE9C2D0FFFF | 5720285C | GetTypeInfo |
| 14 | 5720579A | 836C24043CE95CD1FFFF | 57202900 | GetIDsOfNames |
| 18 | 572057A4 | 836C24043CE9E4D2FFFF | 57202A92 | Invoke |
IID em 57213020 = 00020400-0000-0000-C000-000000000046. IID_NULL em 57213010 = 16 zeros. QI 57204B03/57204B1F retorna base+3C. Primeiros três thunks subtraem 1Ch de this; encaminham via interface controladora em base+4 (QI em 5720456A, AddRef e Release em 57204581/591). Quatro demais subtraem 3Ch. GetTypeInfoCount retorna 1 com out válido e E_INVALIDARG se nulo (5720743D–57207456). GetTypeInfo (5720285C–572028FF) rejeita out nulo (E_POINTER), índice não zero (E_INVALIDARG), acessa cache global 57218E70 sob critical section 57218F50, chama IAT 572121A0 (OLEAUT32 ordinal 162) quando necessário, GUID 572125A0 (LIBID DataEnvironment), consulta ITypeLib +18 com IID 57212560 e retém referência no retorno. Não assumir disponibilidade da TypeLib registrada na máquina.

## GetIDsOfNames (57202900–57202A91)
Valida IID_NULL, count, names e out; inicializa os DISPIDs de saída para -1. IAT 57212188 (OLEAUT32 ordinal 165) transforma argumento LCID; significado exato do ordinal não certificado aqui. 5720296A lê N=[base+6C], P=[base+64], calcula P+40*N; 57202A20 incrementa P em 28h. Cada registro tem nome em +0C, DISPID primário em +10, DISPID alternativo em +14. +20 é ponteiro opcional de metadados: compara campos +28/+2C desse bloco com valor derivado do LCID. Quatro calls a 57209D50 comparam strings; retorno zero é igualdade. Helper contém caminho rápido de comparação widechar ASCII com normalização A–Z; outros caminhos não integralmente analisados. Para o alternativo, exige +14 != -1 e prefixo UTF-16 literal r,s, depois compara o restante do nome. Em 57202A74/79 carrega +10/+14 e escreve primeiro DISPID; retorna 0 para um nome, 80020006 para mais de um. Se nenhum registro casar, chama vtable base+18 (GetTypeInfo) em 57202A3A e ITypeInfo+28 (GetIDsOfNames) em 57202A51, libera referência. Não confundir a pesquisa de nomes com execução de comando.

## Invoke (57202A92–57202CE6)
Valida IID_NULL; falha retorna 80020001. Compara DISPID com 1000 decimal em 57202AC9 (salto JL em 57202AD4). Para >=1000 percorre [base+64] até [base+6C], passo 28h, compara +10 e +14 do registro. Guarda em local [EBP-8] se correspondeu ao alternativo. Abaixo do limite ou sem correspondência, usa GetTypeInfo, seguido de ITypeInfo.Invoke (+2C em 57202B36), liberando a TypeInfo; passagem condicional de base+58. Não implica que todo ID >=1000 exista.

Registro localizado: zera bloco temporário base+84 (8 DWORDs) e limpa bit 0 de base+A4. Se +0 do registro está nulo, chama 5720334A se +18=1; caso contrário 57203627. Retorno negativo desvia ao final; registrar como inicialização sob demanda, não nome de método de negócio. Em tipo +18=5 e identificador primário, chama 572056E7, que consulta IID em 57212280 e faz chamadas +20/+24, com Release dos temporários. Se descritor +20, campo +08=4, existe ramo adicional de consulta de interfaces. Em 57202C43 constrói bloco de seis DWORDs via 572010A0 e em 57202C61 chama 57201465; este consulta IDispatch, resolve um nome via +14 e despacha via +18, com caminho de preparação de argumentos e limpeza. O significado de cada campo, nome e ABI dos argumentos ainda precisa ser concluído. No outro ramo (57202C6D em diante), seleciona +0 ou +4 conforme ID primário/alternativo, consulta IID_IDispatch e, se pVarResult existe, grava VT_DISPATCH=9 e ponteiro em +8; sem pVarResult libera referência e retorna E_FAIL. Há transferência/limpeza condicional do bloco temporário EXCEPINFO em 57202CB7–57202CD6; propriedade de BSTRs ainda pendente.

## Próxima etapa já iniciada — materialização dos registros
5720334A usa [base+64]+40*índice e atribui objeto em +0 do registro, chama AddRef. 57203627 calcula o mesmo registro, lê +20, e em 572036C7 grava +18=5, +0 com objeto e AddRef. Isso vincula os dois helpers à materialização sob demanda de registros de despacho. Não prova o nome da classe criada, origem dos registros ou efeito SQL. A função de destruição 5720474C percorre os registros, libera recursos e avança 28h, libera array e zera [base+64]/[base+6C] em 57204841/44. Os campos iniciais eram zero no construtor 572044AF. Produtor/populador ainda não identificado. Não confundir offsets do objeto MSDERUN com offsets do designer no EXE.

| Call VA | Bytes | Destino |
|---|---|---|
| 57202995 | E8B6730000 | 57209D50 |
| 572029AF | E89C730000 | 57209D50 |
| 572029E9 | E862730000 | 57209D50 |
| 57202A14 | E837730000 | 57209D50 |
| 57202B77 | E8CE070000 | 5720334A |
| 57202B7E | E8A40A0000 | 57203627 |
| 57202BA5 | E83D2B0000 | 572056E7 |
| 57202C43 | E858E4FFFF | 572010A0 |
| 57202C61 | E8FFE7FFFF | 57201465 |
| 57202CD1 | E87A010000 | 57202E50 |

## Cruzamento DSX
Fonte: snapshot V6, 03_CONTRATOS/DSX_COMANDOS_COMPLETO.csv (b77d54286ef75dc7b0a5e150bb482c3ecbab19d9), DSX_CALL_COVERAGE.csv (aed53db90e619b43b322486c07b474af9069e339). Contagem programática do CSV de cobertura: 34 comandos, 19 com Recordset declarado, 34/34 IDs de comando e 19/19 IDs de Recordset >=1000. 11 comandos com 32 sites corroborados; 23 sem site, sendo 11 com Recordset e 12 sem Recordset. Isto prova somente elegibilidade para o ramo de pesquisa, não que o objeto em execução contenha a tabela ou que a chamada exista. Nenhum novo site corroborado; cobertura inalterada. Os 23 comandos não são classificados como resolvidos.

## Validação e continuidade
[JSON de evidências](VALIDACAO_MSDERUN_IDISPATCH_DSX_20261213.json): sete thunks e destinos, dez calls rel32, dois IIDs, contagem e limiar do catálogo verificados por asserções estáticas. Não são testes VB6. Preservados 1470 previstos / 0 executados / 0 VAs certificadas. Prioridade seguinte: determinar produtor de [base+64]/[base+6C] a partir do Load/Init e recurso DSX; provar layout e tipos dos registros de 40 bytes, comparar nome/IDs do objeto populado com DSX; depois rastrear receptor do EXE e MethodLinks +6F8/+6FC. Preservar snapshot V6 e originais.
