# REV32-AZ — registro de interfaces por IID e escopo de contexto

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50225950508](https://github.com/alexoaraujo/sorteio/actions/runs/50225950508)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17196090111`
- SHA-256 do ZIP: `01049eda063a2b795a061ed0f0bb42101aef9a9f0e444930b38f1e957c5ddde0`
- Cobertura dirigida: **55/55 pseudocódigos exportados**, 478 referências cruzadas.

## 2. Caminho estático de interface — `0x66009777`

O wrapper recebe um objeto e chama `0x660097B2` com o descritor em `object+0x34`. Se a resolução tem sucesso, chama `0x660097DB` com:
- contexto em `*(object+0x34)+0x1C`;
- argumento auxiliar `DAT_6601AB38`;
- IID estático `DAT_6601AB28`;
- ponteiro do objeto recebido.

Se o registro retorna sucesso, chama `0x66009914(object)`. A função `0x66009777` é, portanto, um caminho de obtenção e registro de interface associada ao objeto. Os bytes dos GUIDs ainda precisam ser exportados para nomear os IID; os nomes não foram presumidos.

## 3. Resolução dinâmica de IID — `0x660097B2`

A função lê metadados do objeto descritor:
- ponteiro de objeto/provider em `descriptor+0x10`;
- flags em `descriptor+0x3C`;
- IID em `descriptor+0x68`.

Quando os flags e o IID indicam que a interface deve ser resolvida, obtém ou cria um provider por `FUN_66005887` e `FUN_6606FEA4`. Chama o método de vtable `+0x0C` do provider, passando o IID e um ponteiro de saída. Com sucesso, encaminha IID e interface retornada a `0x660097DB`. O ponteiro temporário é liberado via Release (vtable `+0x08`) depois do registro.

O método `+0x0C` é uma chamada de interface customizada/provider; não deve ser renomeado como `QueryInterface` sem confirmação da assinatura e do IID.

## 4. Registro e retenção — `0x660097DB` / `0x660098B8`

`0x660097DB` localiza o contexto por `0x6600986F`, prepara um escopo por `0x6600904F`/`0x660090C5`, e percorre os descritores de tipo 6 em `context+0x234` (contagem em `context+0x238`). Compara 16 bytes do IID do descritor com o IID recebido. Em caso de correspondência, grava o ponteiro de interface no campo de destino e chama AddRef (vtable `+0x04`).

`0x660098B8` cria um nó de `0x1C` bytes:
- DWORDs `+0x00..+0x0C`: cópia dos 16 bytes do IID;
- `+0x10`: ponteiro para a interface;
- `+0x14`: campo auxiliar do escopo;
- `+0x18`: nó anterior.

A função chama AddRef no ponteiro de interface e empilha o nó em `TLS+0x48`. Isso é uma lista LIFO por thread de referências de interface retidas, distinta da tabela global de file handles e do array TLS de file number.

## 5. Escopo/restore — `0x66009581` / `0x6600959E`

`0x66009581` chama `0x6600959E` e restaura `TLS+0x18+0x14` a partir do valor salvo no próprio contexto. `0x6600959E` consulta o contexto corrente por `0x660095B2`; quando existe um escopo salvo em `context+0x54`, obtém o estado de retorno por `0x660D8758`, grava-o no endereço guardado em `context+0x50` e restaura `TLS+0x18+0x18`.

Vários consumidores de `0x66009581` incluem caminhos identificados como `TipUnloadProject`, `EbLoadRunTime`, `TipCreateInstanceEx` e `TipGetAddressOfPredeclaredInstance`. O helper é uma fronteira comum de escopo/restore. O cleanup completo dos nós de interface em `TLS+0x48` ainda não foi ligado a esse helper; não assumir que ele seja o único ponto de Release.

## 6. Outro caminho de contexto — `0x6600AB41`

`0x6600AB41` obtém contexto por `0x6600986F`, consulta estado com `0x6600ABF1` e, se necessário, cria um escopo com `0x6600904F`/`0x660090C5`. Atualiza flags em `object+0x76` e `object+0xA0`, chama `0x6600AC67` com os estados 1 e 0 e restaura as flags antes de fechar o escopo. Esse é outro caminho de entrada/saída de contexto; os helpers ABF1/AC67 ainda precisam ser analisados.

## 7. Conclusão e limites

**PASS**
- 55/55 alvos dirigidos descompilados;
- 478 referências cruzadas exportadas;
- registro por IID e AddRef/Release confirmados;
- nós de retenção de interfaces em lista TLS+0x48 confirmados;
- wrappers de arquivo permanecem separados da trilha de interfaces.

**PENDENTE**
- bytes e nome simbólico dos GUIDs `DAT_6601AB28` e `DAT_6601AB38`;
- caller e assinatura completa do provider vtable `+0x0C`;
- cleanup efetivo da lista `TLS+0x48` e ponto em que cada referência recebe Release;
- helpers `0x660095B2`, `0x66009914`, `0x6600ABF1`, `0x6600AC67`;
- ligação inequívoca entre o IID estático/dinâmico e os descritores EVENT_SINK já documentados.

**NÃO EXECUTADO:** ativação COM, Registro Windows, DLL original, SQL Server ou compilação VB6.

**Estado REV32-AZ: PARCIAL; retenção de interfaces por IID em lista TLS confirmada, mas vínculo com EVENT_SINK e cleanup ainda pendentes.**

## 8. Próximo marco — REV32-BA

1. recuperar os bytes dos GUIDs `0x6601AB28` e `0x6601AB38`;
2. analisar `0x660095B2`, `0x66009914`, `0x6600ABF1`, `0x6600AC67`;
3. localizar o consumidor/limpador da lista `TLS+0x48`;
4. identificar todos os callers de `0x66009777` e `0x660097B2`;
5. comparar IID binário e campos de descritor com os registros EVENT_SINK anteriores.
