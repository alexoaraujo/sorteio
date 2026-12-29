# AUD-280 — Inventário referencial de identificadores binários e metadados ADO/DataEnvironment

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho:** 909.312 bytes

## 1. Escopo e método

Continuação das pendências da AUD-278. Foram examinadas as regiões `00418A80–00418B68`, `00418C04–00418C60` e `00418D8C–00418DAC`, com leitura hexadecimal, strings ANSI e varredura integral do arquivo para referências DWORD little-endian exatas aos endereços-alvo. Os endereços de código referenciadores foram inspecionados em contexto de bytes.

O resultado é um inventário de valores e relações de referência. Não foi feita resolução de CLSID/IID/ProgID por semelhança, nem atribuição de classe COM com base apenas na forma de 16 bytes.

## 2. Strings de runtime adjacentes

A região `00418A80–00418ABF` contém as strings ANSI:
- `__vbaStrList` em `00418A80`;
- `__vbaStrCopy` em `00418A8C`;
- `__vbaHresultCheckObj` em `00418A9C`;
- `__vbaOnError` em `00418AB4`.

Esses nomes são conteúdo literal do binário. Sua presença não prova, por si só, que cada rotina seja chamada no fluxo analisado ou que os identificadores binários imediatamente seguintes pertençam a uma classe específica.

## 3. Identificadores binários entre 00418AC0 e 00418B34

| VA | Bytes (16) | Referências DWORD absolutas observadas |
|---|---|---|
| `00418AC0` | `02 D0 DF 00 72 5E DE 45 9F E0 78 6D DF 88 1E B2` | Nenhuma encontrada |
| `00418AD4` | `3A 77 49 AC 1C 7B 49 40 A0 38 4D 7B E4 27 32 96` | `0040EE18` |
| `00418AE4` | 16 bytes zero | `0040EE54` e 13 posições de código |
| `00418AF4` | `4D 86 42 EE 7A B1 63 49 A5 C4 2B 75 BD 3A 28 94` | `0040EE58` |
| `00418B04` | `4A 07 1D 98 95 56 4C 44 B4 0C F6 E9 8D 3E 41 1C` | `0040EE5C` |
| `00418B14` | `66 02 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4` | 19 posições de registros e `00479F4C` |
| `00418B24` | `8F D8 02 FF 60 1A D4 42 AB DE C2 D4 9B A4 39 A4` | `0040F904` |

O descritor `0040EDDC` já documentado na AUD-277 contém referências para `00418AD4`, `00418AE4`, `00418AF4` e `00418B04` nos campos da região `0040EE10–0040EE5C`. Isso confirma uma coleção de quatro alvos de 16 bytes no encadeamento do descritor, mas não resolve seus tipos ou significados.

### 3.1 Referências de código a 00418AE4

Além da referência de metadados em `0040EE54`, foram encontradas 13 referências DWORD em código:

- `004BCFBF`, `004BD0AD`, `004BD19B`, `004BD289`;
- `004D0A7F`, `004D0C71`, `004D0D69`, `004D0DE8`, `004D0F3A`, `004D0FB9`, `004D110B`, `004D118A`, `004D12DC`.

Nos contextos examinados, o endereço `00418AE4` é passado como imediato (`push 00418AE4`), seguido por dois argumentos carregados de variáveis locais e uma chamada indireta por `[004010A8]`. A sequência se repete em todos os 13 locais. O bloco apontado por `00418AE4` contém 16 bytes zero.

O alvo final da chamada indireta não foi inferido: `004010A8` está dentro da região compacta de slots analisada na AUD-276, cujos bytes estáticos não permitiram resolver o destino. Portanto, o padrão de chamada não prova QueryInterface, método ADO ou qualquer operação COM específica.

## 4. Bloco ADODB em 00418B50

Em `00418B50` há 16 bytes:

`05 02 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4`

Imediatamente depois, em `00418B60`, está a string ANSI `ADODB`. Foram observadas as relações:
- DWORD em `00418B68` → `00418B50`;
- DWORD em `00418B7C` → `00418B60`;
- referências a `00418B68` em `00479F48` e `00479F60`.

A disposição demonstra um bloco de 16 bytes e um nome textual adjacente, ambos referenciados por estruturas/código. Não determina se o primeiro valor é CLSID, IID, LIBID ou outro identificador.

## 5. Metadados DataEnvironment e conBingo

### 5.1 DataEnvironment

Em `00418C04` há 16 bytes:

`34 50 E4 C0 75 57 D0 11 B3 88 00 A0 C9 05 5D 8E`

A string ANSI `DataEnvironment` começa em `00418C14`. Referências DWORD observadas:
- `00418C04`: `0040EF58` e `00479F58`;
- `00418C14`: `0040EF70`.

Em `00418C24` há outro bloco de 16 bytes:

`A0 48 A5 FB AF 99 E6 4D A9 78 E1 F1 AB 42 CD CF`

A string `DataEnvironmentTypeLib` começa em `00418C34`, com referência DWORD observada em `00418C60`. Os dois identificadores e as duas strings formam evidência de metadados nominais relacionados na região, mas não se atribui identidade COM formal sem validação independente.

### 5.2 conBingo

Em `00418D8C` há 16 bytes:

`00 04 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4`

A string ANSI `conBingo` começa em `00418D9C`. Referências DWORD observadas:
- `00418D8C`: `0040F138` e `00479F64`;
- `00418D9C`: `0040F150`.

A associação estrutural com o registro nominal `conBingo` é observável; o papel exato do identificador binário não está resolvido.

## 6. Limites das conclusões

1. Foram catalogados os bytes e as referências exatas dos identificadores examinados; nenhum foi rotulado como CLSID/IID/LIBID apenas por aparência.
2. `00418AE4` é uma área de 16 bytes zero passada por endereço em 13 contextos de código, mas a operação chamada por `[004010A8]` permanece sem resolução.
3. O bloco `00418B50` está estruturalmente associado ao texto `ADODB`; isso não basta para identificar formalmente o tipo do identificador.
4. Os blocos em `00418C04`, `00418C24` e `00418D8C` têm referências e strings adjacentes documentadas, sem identificação formal de classe/interface.
5. As referências DWORD absolutas pesquisadas não excluem referências relativas, relocadas, indiretas ou criadas em runtime.

## 7. Próxima sequência prioritária

- Consolidar os 19 objetos `rsqry/rssp_` com endereço nominal, registro de stride `0x28`, campos especiais, bloco auxiliar e sete stubs, sem atribuir operação ADO.
- Reconciliar a contagem e os limites da coleção entre `0040EE60`, `0040EE80` e o registro terminal `0040F1A0`, corrigindo inconsistências aritméticas entre relatórios anteriores.
- Separar os registros `DataEnvironment` e `conBingo` dos 19 nomes `rsqry/rssp_`.
- Manter a interpretação dos identificadores como não resolvida até validação por fonte independente.

## 8. Segurança e integridade

Binário analisado: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, tamanho 909.312 bytes. Análise estática somente leitura. O programa não foi executado; não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
