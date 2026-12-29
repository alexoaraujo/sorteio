# AUD-261 — Limites do segmento UTF-16LE e dados adjacentes em 004183B0–00418620

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**Git blob (main):** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho:** 909.312 bytes

## 1. Método e integridade

O binário foi recuperado de `main` em Base64, com remoção de whitespace antes da decodificação. A decodificação resultou em 909.312 bytes, consistente com a identidade registrada na AUD-260. As leituras abaixo são offsets do arquivo convertidos para VA pela base PE já validada nas auditorias anteriores. Foram examinados bytes, DWORDs little-endian, strings ANSI e referências DWORD absolutas. Nenhuma execução do programa.

## 2. Delimitação confirmada da lista UTF-16LE

A sequência de registros length-prefixed descrita na AUD-260 termina, para os 16 nomes identificados, em `004185A4`. Nesse endereço há um DWORD `02 00 00 00`, seguido dos dois bytes UTF-16LE `31 00` (texto `1`) e de dois bytes zero de terminação. Isso confirma um registro textual de dois bytes, mas não estabelece sua finalidade.

A sequência de nomes não deve ser prolongada para além desse ponto sem uma nova regra estrutural demonstrada.

## 3. Bloco seguinte em 004185A8

Em `004185A8` há o DWORD `31 00 00 00`, isto é, valor 49. Os 49 bytes seguintes, de `004185AC` até `004185DC`, foram lidos integralmente. Eles não formam texto ANSI legível nem texto UTF-16LE; o conteúdo é opaco no escopo desta análise.

A igualdade numérica entre esse DWORD e o campo `00418044+1C = 0x31` não prova identidade semântica. O primeiro é o prefixo imediatamente anterior a um bloco de 49 bytes; o segundo permanece um campo de registro cuja função não foi estabelecida. Não se atribui a nenhum dos dois a semântica de comprimento de pool.

Há referências DWORD absolutas no arquivo para posições internas desse bloco: `004185A8` foi encontrado em cinco posições de código; `004185AC` em duas; e referências adicionais aparecem em posições internas como `004185BC`, `004185CC` e `004185DC`. Isso indica que a região é referenciada por mais de um ponto, mas não revela, isoladamente, o tipo dos dados nem o papel dos chamadores.

## 4. Dados adjacentes

A string ANSI `txtHr_IniSorteio` começa em `004185FC` e possui referência DWORD absoluta em `0040DC6C`. Ela está separada do bloco de 49 bytes; portanto, não foi incorporada ao payload iniciado em `004185AC`.

Na continuação da região aparecem outros dados, incluindo uma string de caminho `C:\WINNT\system32\titime6.oca` e o identificador textual `TDBTime6Ctl`. A presença desses textos é evidência de conteúdo adjacente associado a componentes/recursos, mas não basta para atribuir o bloco opaco anterior a um controle específico, nem para reconstruir uma relação de eventos.

## 5. Reavaliação dos campos dos registros vizinhos

A leitura dos registros próximos mostra que os campos em `+1C` não são constantes: por exemplo, `00418044+1C = 0x31`, enquanto o registro iniciado em `00418074` apresenta `0x05` e o iniciado em `004180A4` apresenta `0x15`. Os campos seguintes também diferem, inclusive valores nulos e ponteiros para regiões distintas.

Essa variação reforça que não se deve presumir um layout uniforme nem interpretar `+1C` como comprimento sem identificar primeiro o tipo de cada registro. A área `00418194`, apontada pelo campo `00418044+20`, permanece preenchida por zeros na janela examinada, como já registrado na AUD-258; isso não autoriza chamá-la de tabela de handlers.

## 6. Conclusões e pendências

1. A sequência de 16 nomes UTF-16LE da AUD-260 termina no registro iniciado em `00418578`; `004185A4` é um registro textual separado com conteúdo `1`.
2. `004185A8` contém um prefixo DWORD de valor 49 seguido por 49 bytes opacos. Não há base suficiente para atribuir-lhe semântica além da delimitação física.
3. O valor coincidente `0x31` em `00418044+1C` não pode ser usado como prova de comprimento do pool ou do bloco em `004185A8`.
4. `txtHr_IniSorteio` começa separadamente em `004185FC` e tem uma referência DWORD absoluta observada em `0040DC6C`.
5. Os valores variáveis em `+1C` e os campos seguintes dos registros vizinhos exigem classificação por tipo antes de qualquer interpretação.
6. Não foi demonstrada cadeia estrutural descriptor → registro → lista de eventos → handler para os dados examinados. A associação nominal exclusiva dos 16 nomes a um único descriptor continua não comprovada.

## 7. Segurança e escopo

Somente leitura estática do binário versionado em `main`. `Sorteio.exe` não foi executado. Nenhum acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main` foi realizado. A branch principal permanece intocada.
