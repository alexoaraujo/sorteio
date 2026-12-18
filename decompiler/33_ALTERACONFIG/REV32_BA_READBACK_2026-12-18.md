# REV32-BA — IID binário, registro de interface e cleanup do objeto

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50226188575](https://github.com/alexoaraujo/sorteio/actions/runs/50226188575)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17195014465`
- SHA-256 do ZIP: `632cacac15edffee551cbbb77e760c5ca8a496765fe7c2e31d8e84c9baae8cee`
- Cobertura dirigida: **59/59 pseudocódigos exportados**, 499 referências cruzadas.
- Dump de dados: bytes de `0x6601AB28` e `0x6601AB38` extraídos da memória do programa Ghidra.

## 2. GUIDs recuperados

| Endereço | Bytes no PE | Interpretação binária |
|---|---|---|
| `0x6601AB28` | `23 3D FB FC FA A0 68 10 A7 38 08 00 2B 33 71 B5` | `FCFB3D23-A0FA-1068-A738-08002B3371B5` |
| `0x6601AB38` | 16 bytes zero | GUID_NULL |

O identificador não foi associado a um nome simbólico conhecido sem confirmação externa. O wrapper `0x66009777` usa o GUID não nulo em `0x6601AB28` como IID estático. O segundo argumento `0x6601AB38` é GUID_NULL e não foi usado no corpo descompilado de `0x660097DB`. Comparação direta com REV32-AC: esse IID **não** é o IID privado EVENT_SINK `DF0B3D60-548F-101B-8E65-082B2BD11904` em `0x66030930`; portanto, o caminho estático de `0x66009777` não é o sink de evento mapeado em REV32-AC. O IID dinâmico lido por `0x660097B2` continua sem identificação e ainda exige comparação por bytes.

## 3. Escopo de interface e cleanup

`0x660095B2` simplesmente retorna `TLS+0x18+0x14`, confirmando que `0x6600959E` opera sobre o contexto/escopo corrente.

`0x66009914(object)` chama `0x6600993D(object+0x34, 0, object+0x0C, 0)`. Se a chamada tem sucesso, zera os campos `object+0x38` até `object+0x48`. A função é um estágio de cleanup do objeto após o registro da interface; o contrato de `0x6600993D` permanece pendente.

`0x6600ABF1(context, object)` percorre uma lista ligada em `object+0x0C` e procura uma identidade derivada do objeto aninhado `+0x14+0x08`. Se não encontra, consulta o contexto global e delega a `0x6600AC19`. Isso é uma verificação de associação/duplicidade antes de criar o escopo.

`0x6600AC67(object, state)` percorre uma coleção em `object+0x30`, com quantidade WORD em `object+0x2A` e stride `0x30`. No caminho de estado zero, avalia flags de cada entrada e chama `0x6600948B(object,index,0)` para processar entradas selecionadas; em seguida trata o contexto alternativo e chama `0x6600B27F(1)`. Se `object+0x28` tem bit 1, chama `0x6600AE08(1, nested+8)`.

`0x6600AB41` usa `0x6600ABF1` para decidir se a associação já existe. No caminho novo, cria um escopo, altera flags, chama `0x6600AC67` com estados 1 e 0 e restaura flags. Esse par de estados é compatível com inicialização/teardown de coleção, mas o significado dos estados ainda depende dos helpers ABF1/AC67 e dos consumidores da coleção.

## 4. O que está provado e o que não está

**Provado**
- GUID binário estático e GUID_NULL recuperados;
- `0x66009777` usa o IID estático e encaminha o objeto para `0x660097DB`;
- `0x660097B2` obtém uma interface dinâmica por uma chamada de provider e a encaminha ao mesmo registrador;
- `0x660097DB` faz comparação de IID, grava interface em descritor tipo 6 e chama AddRef;
- `0x660098B8` mantém referência adicional na lista TLS+0x48;
- `0x66009914`, `0x6600ABF1`, `0x6600AB41` e `0x6600AC67` participam de cleanup/associação de objeto.

**Ainda não provado**
- que o IID `FCFB3D23-A0FA-1068-A738-08002B3371B5` seja o IID do EVENT_SINK já inventariado;
- que `0x6600993D` seja Unadvise, Release ou outro tipo de teardown;
- o papel exato dos tipos de entrada e flags da coleção stride `0x30`;
- onde cada referência da lista TLS+0x48 recebe Release.

**NÃO EXECUTADO:** ativação COM, Registro Windows, runtime original, SQL Server ou compilação VB6.

**Estado REV32-BA: PARCIAL; IID e caminho de retenção por interface recuperados, correlação com EVENT_SINK ainda pendente.**

## 5. Próximo marco — REV32-BB

1. analisar `0x6600993D` e callers de `0x66009914`;
2. analisar `0x6600948B`, `0x6600AE08`, `0x6600B27F`, `0x6600AC19`, `0x6600ACE9`;
3. analisar callers de `0x6600B0FC` (`0x6600B156`, `0x660D62E5`, `0x6600A07D`);
4. mapear os tipos/flags da coleção de stride `0x30`;
5. comparar o IID binário com os descritores EVENT_SINK já documentados.
