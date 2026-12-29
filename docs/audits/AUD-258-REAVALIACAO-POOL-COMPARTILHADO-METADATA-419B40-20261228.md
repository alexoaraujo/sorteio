# AUD-258 — Reavaliação do pool compartilhado e decodificação da metadata 00419B40

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**Git blob (main):** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho:** 909.312 bytes

## 1. Objetivo e método

Retomar as referências `00419B40` e `00418194` do registro em `00418044`, e reconciliar o pool `0041837C` com o mapeamento anterior de `frmSorteioRandomico`.

A análise é estática, sobre o PE32 x86 integral obtido do blob `main`, com ImageBase `00400000` e conversão VA→file offset por seção. Nenhuma execução do aplicativo, conexão ao banco ou alteração do binário.

## 2. Metadata em 00419B40

O bloco começa com os DWORDs:

| VA | DWORD |
|---|---:|
| `00419B40` | `01D40054` |
| `00419B44` | `00080001` |
| `00419B48` | `00000000` |
| `00419B4C` | `00030068` |
| `00419B50` | `00050084` |
| `00419B54` | `00000000` |
| `00419B58` | `00000001` |
| `00419B5C` | `00000000` |
| `00419B60` | `01920001` |
| `00419B64` | `00000004` |
| `00419B68` | `00000000` |
| `00419B6C` | `00000000` |
| `00419B70` | `0000005B` |
| `00419B74` | `00000000` |
| `00419B78` | `00540008` |
| `00419B7C` | `000100A0` |
| `00419B80` | `000300A4` |
| `00419B84` | `000300A8` |
| `00419B88` | `000100AC` |
| `00419B8C` | `000100B0` |
| `00419B90` | `000300B4` |
| `00419B94` | `00000068` |

Em `00419B98` há texto UTF-16LE terminado em zero: **“Alterar Configuração para a Rodada que está em Venda”**. Em `00419C04` começa outro campo de comprimento `0x3C`, seguido por texto UTF-16LE que inicia novamente com “Alterar Configuração da Rodada...”.

Conclusão estrita: `00419B40` é uma estrutura de metadata que contém comprimentos/valores e textos de interface. Não foi demonstrado que seja tabela de eventos, tabela de dispatch ou metadata exclusiva do formulário apontado por `00418044`. Os textos não devem ser associados a um controle ou rotina sem cadeia adicional de referências.

## 3. Referência 00418194

A leitura DWORD a DWORD de `00418194` até `00418210` retornou zeros. Mais adiante, em `00418220`, `00418240` e outras posições, há DWORDs que apontam para `00419B00` e `00419B14`.

Isso mostra que a região não é um vetor de ponteiros densamente preenchido a partir de `00418194`. A referência `00418194` em si é zero, e os ponteiros posteriores exigem delimitação de estrutura antes de serem interpretados. Não há base para chamá-la de tabela de handlers.

## 4. Pool compartilhado 0041837C e reavaliação da AUD-257

O conteúdo ANSI observado a partir de `0041837C` contém uma sequência concatenada de nomes, entre eles:

- `frmSorteioRandomico`
- `modVBGuard`
- `frmVBGuard`
- `Sorteio`
- fragmentos de `frmDtIniSorteio`
- `envJogoBingo`
- `frmConfigGeralRodada`
- `RotinasSQL`
- `frmFundo`
- `basRotinasBingo`

O registro em `00418044` aponta para esse endereço no campo `+18`, com valor associado `0x31`. Como o pool contém vários nomes concatenados, o fato de o primeiro nome ser `frmSorteioRandomico` não prova, por si só, que o registro inteiro corresponda exclusivamente a esse módulo.

**Ressalva/correção da AUD-257:** a relação descriptor `004151B0` ↔ registro `00418044` está confirmada pelo ponteiro reverso em `004151B0+18`. Porém, a identidade nominal exclusiva `frmSorteioRandomico` deve ser rebaixada de “confirmada” para **candidata / não exclusiva**, até que a semântica do campo `+18`, o comprimento `0x31` e a delimitação do pool sejam demonstrados. O mapeamento anterior da AUD-247 para descriptor `0040CDF0`, sub-bloco `00418074`, metadata `004188C0`, pool `00418390` e estado `004DC024` permanece uma associação separada, já documentada. Não fundir os dois descriptors.

## 5. Registro/descritpor adjacente em 00418074

Em `00418074` começa o descriptor `0040CDF0`, cujo conteúdo inicial inclui `00417D20`, `004188C0`, `004DC024` e outros campos já descritos na AUD-247. Essa leitura confirma que `00418074` é um endereço de descriptor distinto, e não continuação do pool textual. O vínculo desse descriptor com o sub-bloco e os metadados da AUD-247 deve continuar separado do registro `00418044`.

## 6. Próximos passos

1. Delimitar formalmente o pool `0041837C`: identificar terminadores, comprimentos e se o valor `0x31` mede uma entrada, um segmento ou outro objeto.
2. Examinar as referências `00419B00` e `00419B14` no contexto da estrutura que as contém, sem inferir dispatch.
3. Reconciliar os dois descriptors `004151B0` e `0040CDF0` sem mesclar seus registros ou sub-blocos.
4. Só atribuir nome exclusivo a um registro quando o campo de pool e seus limites forem demonstrados.

## 7. Segurança e escopo

Somente leitura estática. `Sorteio.exe` não foi executado. Nenhum DML, acesso ao banco, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`. Binário original e branch principal preservados.
