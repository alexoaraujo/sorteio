# AUD-260 — Referências cruzadas de 00419B00/00419B14 e delimitação do segmento UTF-16LE em 004183B0

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**Git blob (main):** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho decodificado:** 909.312 bytes

## 1. Método e integridade

O binário foi novamente recuperado do blob de `main` em Base64. Após remover whitespace, a decodificação produziu exatamente 909.312 bytes e manteve o blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. A varredura de referências foi feita sobre os bytes do arquivo, procurando os DWORDs little-endian correspondentes aos VAs analisados. Nenhuma execução do programa ou interação com banco de dados.

## 2. Referências cruzadas de 00419B00 e 00419B14

A varredura integral encontrou:
- VA `00419B00`: uma única ocorrência como DWORD little-endian, no endereço `00418220`;
- VA `00419B14`: uma única ocorrência, no endereço `00418240`.

Essas ocorrências correspondem exatamente aos ponteiros isolados já documentados na AUD-259. Não foram encontradas outras referências DWORD absolutas a esses dois endereços no arquivo. O resultado não exclui referências codificadas de outra forma (por exemplo, offsets relativos, estruturas relocadas ou referências resolvidas pelo runtime), portanto a conclusão fica limitada ao padrão pesquisado.

## 3. Estrutura do segmento em 004183B0

A leitura sequencial confirma que, a partir de `004183B0`, há registros com prefixo DWORD de comprimento em bytes, seguido de texto UTF-16LE e terminador. Entre os registros, alguns possuem dois bytes zero de alinhamento antes do próximo DWORD de comprimento. Os registros decodificados foram:

| Endereço | Comprimento | Texto |
|---|---:|---|
| `004183B0` | 30 | `frmDtIniSorteio` |
| `004183D4` | 24 | `envJogoBingo` |
| `004183F4` | 40 | `frmConfigGeralRodada` |
| `00418424` | 20 | `RotinasSQL` |
| `00418440` | 16 | `frmFundo` |
| `00418458` | 30 | `basRotinasBingo` |
| `0041847C` | 16 | `basCONST` |
| `00418494` | 28 | `frmSelecConfig` |
| `004184B8` | 20 | `frmImgBola` |
| `004184D4` | 22 | `basSenhaMes` |
| `004184F0` | 22 | `frmSenhaMes` |
| `0041850C` | 28 | `frmProgramacao` |
| `00418530` | 16 | `qryBINGO` |
| `00418548` | 20 | `basSORTEIO` |
| `00418564` | 14 | `Rotinas` |
| `00418578` | 38 | `frmSorteioRandomico` |

O registro seguinte, em `004185A4`, apresenta comprimento `2` e texto UTF-16LE `1`; não foi incorporado à lista de nomes de módulos.

## 4. Reavaliação do pool 0041837C

A região iniciada em `0041837C` não é uma única lista ANSI homogênea. O prefixo contém strings ANSI consecutivas já descritas na AUD-259; a partir de `004183B0` inicia-se uma sequência distinta de registros length-prefixed UTF-16LE. A alternância de formatos e o alinhamento observados explicam por que uma leitura apenas como strings ANSI fragmentava os nomes posteriores em caracteres individuais.

O resultado delimita o segmento UTF-16LE, mas não prova que cada registro de nome seja membro exclusivo do descriptor `004151B0` ou do registro `00418044`. Para atribuir a sequência a um módulo/descriptor específico ainda é necessário demonstrar o limite estrutural do contêiner e a semântica do campo `00418044+1C = 0x31`.

## 5. Conclusões

1. As únicas referências DWORD absolutas encontradas para `00419B00` e `00419B14` são, respectivamente, `00418220` e `00418240`.
2. O segmento `004183B0` contém uma sequência de registros com comprimento em bytes e texto UTF-16LE, com alinhamento de dois bytes entre algumas entradas.
3. Foram delimitados 16 nomes de módulos/objetos nesse segmento, sem atribuir a sequência a um descriptor específico.
4. A interpretação do valor `0x31` e a identidade nominal exclusiva do registro `00418044` permanecem pendentes.
5. Próxima etapa: examinar os limites e referências do contêiner que engloba `0041837C` e `004183B0`, e comparar os campos dos registros vizinhos sem presumir um layout uniforme.

## 6. Segurança e escopo

Somente leitura estática. `Sorteio.exe` não foi executado. Nenhum DML, acesso ao banco, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`. O binário original e a branch principal permanecem preservados.
