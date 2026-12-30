# AUD-421 — Proveniência do DWORD TLS+0x78+0x1C e natureza do valor

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Runtime:** MSVBVM60.DLL 6.00.9782

## 1. Resultado

Foi resolvida a proveniência imediata do DWORD que o wrapper `0x660D8F25` lê em `[TLS_context+0x78+0x1C]`: o valor é gravado pelo inicializador `0x660CDCE2`, a partir do primeiro argumento recebido. No caminho analisado de `0x660CDDB3`, esse argumento é construído como `0x800A0000 OR tamanho`. Para o tamanho `0x9C68`, o valor gravado é `0x800A9C68`.

Isto é compatível com um HRESULT/código de erro montado pelo runtime a partir do tamanho da estrutura. Não é um destino de retomada demonstrado e não deve ser confundido com a tabela de `__vbaResume(-1/-2)`.

## 2. Evidência de fluxo e convenção de argumentos

### 2.1 Chamador 0x660CDDB3

Instruções observadas:
- `0x660CDDC3`: lê o tamanho de `[esp+0x0C]) para ESI.
- `0x660CDDC7`: compara com `0x9C68`.
- `0x660CDDF5`: copia ESI para EAX.
- `0x660CDDF7`: soma `0x78) ao contexto TLS, produzindo o ponteiro do subbloco.
- `0x660CDDFA`: aplica `OR ESI,0x800A0000`.
- `0x660CDDE01–0x660CDDE05`: transforma o teste de tamanho não-zero em máscara e aplica a máscara ao código construído.
- `0x660CDDE00–0x660CDDE08`: empilha ponteiro TLS e código construído, chama `0x660CDCE2`.

No caminho em que o tamanho é `0x9C68), a expressão produz `0x800A9C68`.

### 2.2 Inicializador 0x660CDCE2

A rotina tem dois argumentos stack, além do endereço de retorno. Considerando a ordem de pushes do chamador:
- argumento 1 = código construído em EAX;
- argumento 2 = ponteiro `TLS_context+0x78).

Após salvar ESI, a rotina:
- `0x660CDCE3`: carrega em ESI o segundo argumento, o ponteiro do objeto;
- `0x660CDCF7`: carrega em EAX o primeiro argumento;
- `0x660CDCFE`: grava esse valor em `[ESI+0x1C]);
- `0x660CDCED`: grava `0x660CDEEB` em `[ESI+0x18]).

Portanto, a origem direta do DWORD em `TLS+0x78+0x1C) é o código `0x800A0000 OR tamanho` produzido no chamador, e não uma leitura de destino de Resume.

### 2.3 Consumidor 0x660D8F25

O wrapper:
- obtém o ponteiro `TLS+0x78);
- lê `[TLS+0x78+0x1C]);
- passa a estrutura ao helper `0x660D8351), que preenche `ICreateErrorInfo` e tenta publicar `IErrorInfo`;
- limpa estado TLS;
- devolve o DWORD previamente lido.

A cadeia confirma a relação entre o campo e o código fornecido à infraestrutura de ErrorInfo. A interpretação exata do código `0x800A9C68` (incluindo eventual mapeamento para descrição/HelpContext) não foi estabelecida.

## 3. Separação da tabela de Resume

Os helpers `0x660E4038` e `0x660E4063` continuam a obter os destinos a partir de uma tabela apontada por `[nested_context+0x14]), com o índice vindo do registro/contexto de exceção em `FS:[0]). O código `0x800A9C68) armazenado em `TLS+0x78+0x1C) não é usado como índice nem como endereço nesses helpers.

A evidência permite rejeitar a identificação direta do DWORD TLS com um destino da tabela Resume.

## 4. Correção de precisão em AUD-420

O relatório AUD-420 descreve corretamente o subbloco e o callback, mas sua frase sobre o chamador `0x660CDDB3` deve ser lida com esta precisão: a rotina calcula o endereço TLS+0x78, constrói o código com base no tamanho e chama `0x660CDCE2`; o helper `0x660CDE13` é outro ponto que posteriormente retorna o endereço TLS+0x78. O readback anterior de AUD-420 mostrou que uma tentativa de revisão textual não alterou o blob; este AUD-421 registra a correção de forma independente e verificável.

## 5. Próxima prioridade

Investigar o significado de `0x800A9C68) dentro da infraestrutura de erro: rastrear a conversão do HRESULT/código para Source, Description, HelpFile e HelpContext no helper `0x660D8351), sem assumir que o sufixo `0x9C68) seja um identificador de destino. Separadamente, continuar a reconstrução do registro aninhado de Resume e de seus escritores.

## 6. Limites e segurança

- Desmontagem estática da DLL 6.00.9782; nenhuma execução ou carregamento.
- Nenhum acesso a banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
