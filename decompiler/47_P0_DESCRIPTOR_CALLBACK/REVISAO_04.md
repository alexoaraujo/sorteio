# P0 — revisão 4: registros duplicados, família de construtores e stream

Base cf980fa9d506fe12cfce6a2ffc0ec1f5f2b660d7. Leitura direta dos dois PEs via conector, mapeamento PE32 e interpretação de instruções x86 selecionadas. Sem execução dos PEs ou novo trace. Não confundir a classificação estrutural dos 25 candidatos com cobertura de chamadas indiretas.

## 1. Distinção dos registros externos
004131A0 e 004132D0, ambos 130h bytes, contêm metadados CLSID em +38h (004131D8/00413308). Comparação byte a byte: 302/304 bytes iguais; diferenças apenas +12Ch e +12Dh. DWORD final +12Ch = 12Ch e 25Ch, respectivamente; numericamente são a posição de cada célula final relativa à raiz 004131A0. Não atribuir semântica definitiva a esse DWORD sem consumidor demonstrado. Os metadados duplicados não são identificáveis pelo GUID isolado. 660089EA escreve no vetor da coleção, 660089ED incrementa count; 6600C152 inicializa cursor zero e retorna primeiro elemento; 6606DA5B compara GUID (+84h..+90h) e tag em [record[0]+37h], retorna primeiro match na ordem de enumeração. O percurso inicial do registro, deduplicação e seleção concreta no contexto de 6605B60F continuam abertos.

## 2. Classificação dos 25 chamadores de 66033014
Todos os 25 candidatos rel32 do inventário anterior têm prefixo exato 56 8B F1 FF 74 24 0C FF 74 24 0C, encaminham dois argumentos ao construtor base e apresentam store posterior C7 06 imm32 em [ESI] na janela inspecionada. Cada tabela primária encontrada é distinta. 660693B7 é o caminho de 660693AC já encadeado com 6604A263; os 24 demais são famílias derivadas com tabelas distintas, não equivalentes por compartilharem o inicializador. 660B60B8 tem stores adicionais antes do store principal. Ver tabela CSV e JSON. Classificação local 25/25; nomes nominais e identidade da instância não comprovados.

## 3–6. Identidade, GUID, alias e callback
As células +74h e +28h pertencem a layouts diferentes. O resolvedor compartilhado e os construtores comuns não provam transferência do registro de 0040D8FC; o caminho 6605B60F ainda não foi observado com GUID/contexto concreto. O alias é selecionado em 6604A2E2, mas não foi observado no callback efetivo. Mantém-se a hipótese condicionada de 6605A310->6604A2DC para templates tag20h. Não promover objetivo original 6/7.

## 7. Origem do buffer
6607C97B recebe contexto com IStream em +4; lê oito bytes via Read (+0Ch) e exige low WORD B293h. No caminho de materialização, IAT 66001264 = GlobalAlloc, 6607CA2C aloca, 6607CA34 guarda HGLOBAL em contexto+28h, 6607CA4A lê dados da interface +4 para o buffer, 6607CA58 guarda o ponteiro em +18h. 6607CDDC chama produtor, 6607CDE1 lê +18h. Em 6607CD99, a rotina procura registro pelo conteúdo de arg2, e 6607CE8E->6607CBDE encaminha a seleção para a rotina que contém 6607CD25->6607CA7D. 6607CA92 = CreateStreamOnHGlobal(contexto+28h,FALSE,&stream); 6607CAB1 chama IStream::Seek (offset arg1 menos base +28h, high DWORD 0, origin 0, out NULL); não Write. 6607CAC6/CB36 = ReadClassStm; 6607CB05/CBB9 chamam Load slot +14h de interface obtida por QI IPersistStream ou IPersistStreamInit. Corrige a atribuição de Write no relatório histórico REVISAO_DE_PERSIST_STREAM.md. Não equiparar IStream recebido a recurso PE.

## 8. Recurso e MSDERUN
O intervalo bruto [004283EC,0042C089) de 3C9Dh bytes (comprimento de busca tomado do campo +40h, sem afirmar semântica de tamanho) não contém WORD B293h nem em posição desalinhada. Isso exclui o recurso cru nesse intervalo como fonte direta da assinatura exigida, mas não exclui conversão, wrapper, outro stream ou bytes externos. O vínculo de formato do loader MSDERUN em 57204C4C permanece provado; produtor concreto e identidade da instância não.

## Gate
Objetivos locais 1 e 2 encerrados no escopo de distinção binária e classificação dos candidatos; 3–6 continuam abertos; 7 parcial (produtor local e Seek); 8 aberto quanto à instância. 23 DSX pendentes, 0 novos certificados. Próximo: consumidor do DWORD relativo final dos registros, ordem/deduplicação na lista do resolvedor, produtores do stream +4 e transporte do recurso para MSDERUN. Não alterar código VB6 nem dados de autorização.

## Readback CI
Workflow50 revision4 PASS 49656318436 / job 152942555266 / artifact 16934990733: v2/v3/v4 validators passed; v4 25 constructor candidates, 25 distinct tables, 302 equal bytes and 19 stream/lookup anchors. Logs and artifact metadata verified, ZIP not independently extracted; 23 DSX pending and original objectives6/7 remain OPEN.
