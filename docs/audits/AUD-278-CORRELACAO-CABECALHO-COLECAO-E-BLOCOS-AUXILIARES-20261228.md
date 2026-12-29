# AUD-278 — Correlação do cabeçalho da coleção e blocos auxiliares

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-277. Foram decodificados os alvos `0040F1B0), `0040F204), `0040F1A8), a referência `00418AD4) e o valor `004E0618), com varredura de referências DWORD alinhadas no conteúdo da imagem.

## 2. Correlação do cabeçalho e da primeira entrada

`0040F1B0` contém:
- +00 `00000000`
- +04 `0040EE60` (cabeçalho da coleção)
- +08 `0040EDDC` (descritor)
- +0C..+24 as sete entradas de thunk já mapeadas
- +28 em diante zeros no arquivo.

`0040F204` contém:
- +00 `00000000`
- +04 `0040EE88` (campo +08 da primeira entrada nominal em `0040EE80`)
- +08 `0040EDDC`
- +0C..+24 as mesmas sete entradas de thunk
- +28 em diante zeros no arquivo.

Assim, o primeiro bloco auxiliar liga o cabeçalho `0040EE60` ao descritor compartilhado; o segundo liga a primeira entrada nominal `rsqryJogadoresBaterBingo` ao mesmo descritor. O padrão é consistente com a associação registro↔auxiliar↔descritor já observada na AUD-275, sem provar a semântica dos métodos indiretos.

## 3. Correlação do registro terminal

`0040F1A8`, referenciado pelo descritor `0040EDDC` em `0040EE44`, contém:
- +00 `0040F878`
- +04 `0040F885`
- +08 `00000000`
- +0C `0040EE60`
- +10 `0040EDDC`
- +14..+2C as sete entradas de thunk
- campos posteriores zerados no arquivo.

Isso confirma que o registro terminal `0040F1A0` e o cabeçalho da coleção compartilham o descritor e o vetor de thunks. Os dois primeiros campos são destinos de saltos relativos, já calculados na AUD-274; não há identificação nominal no inventário de decompilação.

## 4. Identificador em 00418AD4

`00418AD4` contém 16 bytes:
`3A 77 49 AC 1C 7B 49 40 A0 38 4D 7B E4 27 32 96`

O endereço é referenciado pelo descritor `0040EDDC` em `0040EE18`. Os bytes têm aparência de identificador binário de 16 bytes, mas não foram associados a CLSID, IID ou ProgID. Não atribuir uma classe COM por semelhança visual.

## 5. Valor 004E0618 e limites do mapeamento PE

O DWORD em `0040EE48` contém `004E0618`. Esse valor não corresponde a uma região raw-backed das seções do executável:
- `.text`: RVA `0x1000`, RawPointer `0x1000`, RawSize `0xDB000`;
- `.data`: RVA `0xDC000`, RawPointer `0xDC000`, RawSize `0x1000`;
- `.rsrc`: RVA `0xE1000`, RawPointer `0xDD000`, RawSize `0x1000`.

O RVA `0xE0618` fica no intervalo entre o fim da região raw-backed de `.data` e o início de `.rsrc`, sem bytes correspondentes no arquivo. Portanto, `004E0618` foi preservado como valor observado, não tratado como ponteiro válido para conteúdo estático. Pode representar valor de runtime, campo reservado ou referência não resolvida; a evidência não decide entre essas possibilidades.

## 6. Referências alinhadas

Na varredura DWORD alinhada da seção `.text`:
- `00418AD4` é referenciado em `0040EE18`;
- `0040F1B0` é referenciado em `0040EE78`;
- `0040F204` é referenciado em `0040EEA0`;
- `0040F1A8` é referenciado em `0040EE44`;
- `004E0618` é referenciado em `0040EE48).

Não foram inferidas referências não alinhadas nem semântica de execução.

## 7. Conclusões

1. O cabeçalho `0040EE60` e a primeira entrada `rsqryJogadoresBaterBingo` possuem blocos auxiliares distintos que apontam ao mesmo descritor `0040EDDC` e às mesmas sete entradas de thunk.
2. O registro terminal também referencia o cabeçalho, o descritor e o vetor de thunks.
3. `00418AD4` é um identificador binário não resolvido.
4. `004E0618` não possui bytes correspondentes em nenhuma seção raw-backed do PE e permanece valor não interpretado.
5. Não foi demonstrado uso runtime, execução de consulta, conexão ativa ou chamada de método ADO.

## 8. Próxima sequência prioritária

- Inspecionar os outros identificadores binários na vizinhança `00418A80–00418B50` e correlacionar seus ponteiros sem inferir classe COM.
- Decodificar os campos `0040EE10–0040EE48` e os alvos `0040EE54), `0040EE5C) em maior profundidade.
- Verificar se há outras coleções de objetos qry em regiões distintas do executável.
- Manter `main` intacta e o binário sem execução.

## 9. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do programa, acesso ao banco, DML, alteração de Registro ou registro de OCX/ActiveX.
