# AUD-298 — Chamadas indiretas com GUID-like em RotinasSQL.Proc_3_1

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-297. Foram examinados dois contextos em `RotinasSQL.Proc_3_1_4833F0` que referenciam a região de 16 bytes iniciada em `004188D4` e chamam indiretamente o slot `004010A8`.

## 2. Primeiro contexto

Em `00483706`, a sequência relevante é:

```text
6A 1C
68 D4 88 41 00
8B 95 38 FF FF FF
52
8B 85 34 FF FF FF
50
FF 15 A8 10 40 00
89 85 08 FF FF FF
```

O código:
- empilha o imediato `0x1C`;
- empilha o endereço `004188D4`;
- empilha dois valores locais;
- chama indiretamente `[004010A8]`;
- armazena EAX em uma variável local.

## 3. Segundo contexto

Em `0048376D`, a sequência relevante é:

```text
6A 44
68 D4 88 41 00
8B 85 30 FF FF FF
50
8B 8D 2C FF FF FF
51
FF 15 A8 10 40 00
89 85 04 FF FF FF
```

O padrão repete o endereço `004188D4` e o slot `004010A8`, com imediato `0x44` e outro par de valores locais; EAX é armazenado em variável local distinta.

## 4. Conteúdo do bloco apontado

Os 16 bytes em `004188D4` são:

```text
B8 66 C4 A4 9F 49 1B 10 BB 78 00 AA 00 38 3C BB
```

O bloco tem aparência de identificador binário de 16 bytes, mas não foi atribuído a CLSID, IID ou interface específica. O slot `004010A8` continua na região compacta `0x66xx` não decodificada.

## 5. Relação com a estrutura de saída da AUD-297

A mesma rotina termina gravando quatro DWORDs locais no ponteiro recebido em `[EBP+08]`, conforme a errata da AUD-297. Os dois resultados EAX dos contextos acima são armazenados em locais auxiliares `[EBP-0xF8]` e `[EBP-0xFC]`; a ligação exata desses valores aos quatro campos exportados ainda não foi demonstrada.

O que se pode afirmar:
1. o procedimento usa duas vezes o mesmo bloco binário de 16 bytes;
2. ambas as vezes chama o mesmo slot indireto;
3. os imediatos e os pares de valores locais diferem;
4. os resultados EAX são guardados em locais distintos;
5. a rotina também devolve quatro DWORDs ao chamador.

Não se infere que o slot seja `CoCreateInstance`, `QueryInterface`, ADO ou qualquer API específica.

## 6. Próxima sequência prioritária

- Seguir os locais `[EBP-0xF8]` e `[EBP-0xFC]` até os campos `[EBP-0x30]` a `[EBP-0x24]` copiados para a estrutura de saída.
- Comparar o uso do mesmo bloco `004188D4` em `RotinasSQL.Proc_3_0`.
- Resolver `004010A8` apenas por transformação ou consumidor demonstrável.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — slot 004010A8 resolvido (AUD-300)

O slot `004010A8` é `MSVBVM60.DLL!__vbaHresultCheckObj`. As duas chamadas observadas em `00483706` e `0048376D` são verificações de HRESULT de operações com objetos, conforme o helper importado. Isso substitui a caracterização anterior de destino indireto sem identificação; não identifica o objeto ou a interface referenciada por `004188D4`.


## Errata — GUID identificado como _ErrObject (AUD-306)

O GUID em `004188D4` é `{A4C466B8-499F-101B-BB78-00AA00383CBB}`, dispinterface `_ErrObject` do runtime VB6. Com o contrato de `__vbaHresultCheckObj`, os offsets `0x1C` e `0x44` correspondem, pela ordem da interface, a `Number` e `Raise`. Portanto, as duas chamadas observadas são compatíveis com leitura do número do erro e reelevação do erro VB6. A referência a `FormataData`/`hhmmss` permanece, mas não autoriza classificar a rotina como executor SQL.
