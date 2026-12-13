# Revisão de receptores, MethodLinks e comandos DSX sem Recordset
Base 9d1315339a458103c7068b2ef39c5c9cb21b7a76; PE blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, 909312 bytes. Leitura estática de 897024 bytes da seção .text, sem executar binário.

## Receptores
11 pares confirmados por leitura dos DWORDs ControlInfo+18h -> descritor, descritor+4 -> ControlInfo, descritor+8 -> ObjectInfo 0040EDDC. Varredura byte a byte de referências absolutas: para cada par pendente, apenas o backref e forward pointer nas estruturas respectivas. Não são chamadas; não provar ausência de acesso indireto. A mesma busca em todos os 21 registros serve como controle estrutural (inclui conBingo e DataEnvironment).

## MethodLinks
0040EE44 -> 0040F1A8 -> 0040F878 -> JMP 0047ACD0; 0040F1AC -> 0040F885 -> JMP 0047B890. Scan bruto E8/E9 rel32 encontra somente esses dois JMP para os quatro destinos pesquisados. Três padrões CALL [reg+6F8/6FC] na seção: 0048D845 (+6FC, contexto basSenhaMes 0048D730, IID pointer 0041CBC0); 004D9256 (+6F8), 004D930C (+6FC), ambos contexto modVBGuard 004D89D0, IID pointer 00422BAC. As janelas contêm os pushes de IID de HRESULT, não a prova integral do fluxo do receptor. Esses candidatos não ancoram envJogoBingo. Preservar status candidate_base para +6F8/+6FC, sem alterar FORM_METHODLINKS_V4.csv.

## Comandos e coleções
Quatro IAT LateId (00401044/004011D4/0040124C/0040137C); 273 assinaturas brutas FF15, janela anterior de 48 bytes, PUSH imm32. Controle positivo: 32/32 sites DSX já conhecidos reencontrados. Nenhum PUSH de ID dos 23 comandos ou 11 recordsets pendentes na janela. Não é desassemblagem: pode ignorar construção por registrador, memória, alias, argumentos afastados e dispatchers externos. Busca de quatro IIDs originais MSDERUN (Recordsets, Commands e duas interfaces de ambiente) e strings ASCII/UTF16LE Commands/Recordsets/Connections sem ocorrências em .text; não demonstra ausência de uso indireto. Matriz dos 12 comandos sem recordset reúne parâmetros brutos e binders independentes; nenhum novo site. As 34 entradas DSX e 79 parâmetros permanecem catalogados; 11/34 comandos com sites, 23 pendentes.

## Retomada
Analisar no runtime a construção da vtable do objeto de designer e o consumidor de ObjectInfo+68h (MethodLinks), obter âncora do slot absoluto; recuperar busca por DISPID em memória ou construído, e indexação de coleções/aliases. Não executar PE original ou SQL. Bancada VB6 1470 avaliações previstas, zero executadas; nenhuma promoção de cobertura. 15/15 verificações estáticas.
