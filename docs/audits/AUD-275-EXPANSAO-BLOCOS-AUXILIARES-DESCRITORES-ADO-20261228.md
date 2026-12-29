# AUD-275 — Expansão dos blocos auxiliares e descritores ADO

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-274. Foram examinados os alvos auxiliares referenciados nos registros em `0040EEA8–0040F1A0`, especialmente os blocos `0040F258–0040F81C`, o descritor `0040EDDC`, a região `0040EE60` e as entradas de thunk. A leitura foi estática e limitada a bytes/DWORDs do PE.

## 2. Padrão auxiliar recorrente

Os blocos auxiliares associados aos registros regulares têm stride observado de `0x54` entre alvos consecutivos. Exemplo em `0040F258`:

| Offset | DWORD | Observação |
|---|---:|---|
| +00 | 00000000 | zero |
| +04 | 0040EEB0 | aponta para o campo +08 do registro nominal em 0040EEA8 |
| +08 | 0040EDDC | descritor/estrutura compartilhada |
| +0C | 0040CBCA | entrada de thunk indireto |
| +10 | 0040CBD0 | entrada de thunk indireto |
| +14 | 0040CBD6 | entrada de thunk indireto |
| +18 | 0040CC00 | entrada de thunk indireto |
| +1C | 0040CC06 | entrada de thunk indireto |
| +20 | 0040CC0C | entrada de thunk indireto |
| +24 | 0040CC12 | entrada de thunk indireto |
| +28 em diante | zeros | região esparsa no arquivo |

O mesmo padrão inicial ocorre em blocos como `0040F2AC`, `0040F300`, `0040F354`, `0040F77C`, `0040F7C8` e `0040F81C`: o segundo DWORD aponta para o campo `+08` do registro associado; o terceiro aponta para `0040EDDC); os seis DWORDs seguintes apontam para as mesmas seis entradas de thunk.

Isso constitui evidência de uma associação estruturada registro↔bloco auxiliar↔descritor compartilhado. Não determina, por si só, que cada thunk seja um método ADO nem qual operação ele executa.

## 3. Entradas de thunk

As seis entradas são:
- `0040CBCA`
- `0040CBD0`
- `0040CBD6`
- `0040CC00`
- `0040CC06`
- `0040CC0C`
- `0040CC12`

Correção de contagem: são **sete** endereços no conjunto observado, não seis. Os três primeiros já haviam sido decodificados na AUD-263 como saltos indiretos `FF 25 [mem]`; os quatro endereços `0040CC00`, `0040CC06`, `0040CC0C` e `0040CC12` formam uma sequência contígua de stubs de seis bytes. A presente etapa confirma a presença dos sete endereços em blocos auxiliares, mas não resolve os destinos finais dos slots.

## 4. Exceção: registro de configuração

O registro `0040EF48` (`rsqryCadConfigGeralRodada`) tem campos distintos e aponta para dois alvos `0040F3A8` e `0040F3B0`, em vez de um bloco simples de dez DWORDs.

Em `0040F3A8` observam-se:
- `+00 = FFFFFFFA`
- `+04 = 60030000`
- `+0C = 0040EF50`
- `+10 = 0040EDDC`
- `+14..+30): a sequência de entradas de thunk compartilhadas
- `+34 = 0040F870`
- mais adiante, referência a `0040EF78), seguida novamente por `0040EDDC` e pelas mesmas entradas.

O bloco `0040F3B0` começa com `00000000`, seguido por `0040EF50`, `0040EDDC` e a sequência de thunks. Isso sugere uma composição com subestruturas adicionais, mas a semântica de `FFFFFFFA`, `60030000` e dos dois destinos ainda não foi estabelecida.

## 5. Registro terminal e alvos de código

O registro `0040F1A0` (`rsqryJogadoresBaterLinha`) não segue o formato regular. Ele contém ponteiros para `0040F878` e `0040F885), que começam com instruções `E9 rel32`. Os destinos calculados são `0047ACD0` e `0047B890`; nenhum deles consta no inventário textual `Sorteio/decompile/Sorteio.txt`.

O mesmo registro contém referências a `0040EE60`, `0040EDDC` e às entradas de thunk `0040CBCA`, `0040CBD0`, `0040CBD6`. O bloco `0040F81C`, apontado pelo registro anterior `rsqryCartelasRodada`, contém um vetor semelhante de referências, inclusive ponteiro para `0040F180` (campo +08 do registro anterior) e o descritor `0040EDDC`.

## 6. Região 0040EE60

A região iniciada em `0040EE60` contém outra sequência de registros com campos semelhantes aos observados na AUD-274:
- cabeçalho `000B0008`;
- valores de tamanho `0034`, `0038` e seguintes;
- ponteiro recorrente `00418B14);
- códigos pequenos;
- zeros;
- ponteiros auxiliares, incluindo `0040F1B0) e `0040F204);
- referência ao nome `00418B34) no primeiro registro visível.

A estrutura está ligada ao descritor `0040EDDC), mas ainda não se determinou se representa uma coleção paralela, subobjetos, interfaces ou outra classe de metadados. Não atribuir nomes de consultas a ela sem mapear cada campo nominal.

## 7. Conclusões

1. Os registros nominais não são unidades isoladas: seus campos +20 apontam para blocos auxiliares recorrentes.
2. Os blocos auxiliares associam o campo +08 do registro, o descritor compartilhado `0040EDDC) e uma sequência estável de sete entradas de thunk.
3. O registro `rsqryCadConfigGeralRodada` é uma exceção composta, com dois alvos auxiliares e subreferências adicionais.
4. O registro `rsqryJogadoresBaterLinha` é terminal e contém dois saltos relativos para destinos não nomeados no inventário disponível.
5. Ainda não há prova de método ADO, evento, SQL, conexão ativa ou execução runtime.

## 8. Próxima sequência prioritária

- Decodificar os slots de memória referenciados por todas as sete entradas de thunk, mantendo separados valores estáticos e destinos runtime.
- Delimitar completamente `0040EDDC) e `0040EE60), incluindo os registros subsequentes.
- Examinar os destinos `0047ACD0` e `0047B890` como pontos de código, sem atribuir nomes antes de verificar prólogos, fluxo e referências.
- Retomar os alvos especiais `0040F3A8` e `0040F3B0` para reconstruir o registro de configuração.
- Manter `main` intacta.

## 9. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do aplicativo, acesso ao banco, DML, alteração de Registro ou registro de OCX/ActiveX.
