# Cabeçalho VB6, normalização do tipo DE e equivalência do recurso DSX

Base c34b59c9717519e33775f7e56918a2a851c3eb06. Runtime 794c35890febf980e4d86402a72bb58d83139110; PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; DSX cb29b8f2043ce0500117d80394c4c1df02243f5a. Leitura direta dos blobs e interpretação manual de x86; sem execução, compilação ou decoder independente nesta revisão.

## Cabeçalho e tabela
0040CEAC contém VB5!; WORD +44h=10, WORD +46h=12; DWORD +4Ch=0040D8AC. Os offsets são exatamente os consumidos por 66008DA2/DA7. O cabeçalho contém 10 registros de 50h, o segundo em 0040D8FC, GUID DE e CLSID DataEnvironment já confirmados. A entrada do PE contém PUSH 0040CEAC (imediato em 0040CC21). Isso vincula estaticamente cabeçalho, tabela e descritor; ainda falta confirmar a passagem por ThunRTMain/66007C00 até ESI no fluxo integral.

## Correção: tipo de descritor 6 não é tipo de fábrica 6 neste chamador
6601F8C0 lê [EBX+28h] & 0Fh. 6601F8DC PUSH 7 / POP ECX / CMP EAX,ECX / JA / MOV [EBP+8],ECX. Para tipo 6 (e 7), argumento é normalizado a 7. 6601F8EC chama 6606DAF0. Para argumento 7, sete DEC EAX e ramos condicionais levam ao caminho 6606DB21; aloca 34h, inicializa vtable auxiliar 66029B78, chama helper, zera campo +2Ch e instala 66029B40 em 6606DB62; +24h=7. Slot +30h em 66029B70 contém 6606DF91. Assim, a família e a vtable de registro do descritor DE são resolvidas no caminho estático condicional; não são vtable pública de envJogoBingo.

Existe ramo direto para argumento 6 em 6606DB1C -> 6606DB71 -> 6606DD17 (alocação 2Ch + cabeçalho) -> 6606DE81, que instala 66029C00 e +24h=6. Este ramo é distinto e NÃO é o selecionado por 6601F8C0 para o descritor 6. Ambas as tabelas têm +30h=6606DF91, o que não autoriza confundi-las. Não promover MethodLinks +6F8/+6FC.

## Recurso embutido
Registro DE +48h=004283EC; estrutura inicia FF CC 31 00 00, contém GUID do host em +5, nome envJogoBingo e DERuntime.DERuntime. Conteúdo serializado em 00428487. Export DSX com 15356 bytes: primeiros 8 bytes iguais, 16 bytes zero adicionais no export offsets 8..23, bytes 24..31 iguais ao PE offsets 8..15. Os 15324 bytes restantes (DSX 32..15355) coincidem integralmente com PE 00428497..0042C072. Portanto o DSX exportado inteiro corresponde ao trecho do PE após inserir 16 bytes zero no offset 8; não são arquivos idênticos sem normalização. Campo +40h=3C9Dh ainda sem semântica provada; limite candidato 0042C089, não confundir com fim do payload comparado 0042C073 (exclusivo). Campo +4Ch=9Ch não promovido.

## Limites
11/11 assinaturas, 13/13 checks; 15324/15324 bytes no trecho DSX, cabeçalho comparado separadamente. Nenhum novo site de comando DSX e nenhum corpo VB6 promovido. 23 DSX pendentes; 1470 avaliações previstas, zero executadas. Próximo: fluxo ThunRTMain -> 66007C00, helper da classe 7, metadados +48/+4Ch, patch owner+1Ch, vtable pública e argumentos DSX. Preservar demais prioridades.
