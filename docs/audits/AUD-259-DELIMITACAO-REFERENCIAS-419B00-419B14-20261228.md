# AUD-259 — Delimitação das referências 00419B00/00419B14 e revisão do bloco 00418194

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe` em `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho validado:** 909.312 bytes

## 1. Escopo e método

Retomada da AUD-258. O binário foi recuperado novamente pelo GitHub Contents API em Base64; whitespace foi removido antes da decodificação. O resultado decodificado tem 909.312 bytes. Cabeçalho PE, ImageBase e tabela de seções foram lidos diretamente dos bytes.

PE32 x86, ImageBase `0x00400000`. Seções observadas:
- `.text`: RVA `0x1000`, RawSize `0xDB000`, RawPointer `0x1000`;
- `.data`: RVA `0xDC000`, RawSize `0x1000`, RawPointer `0xDC000`;
- `.rsrc`: RVA `0xE1000`, RawSize `0x1000`, RawPointer `0xDD000`.

Os VAs abaixo pertencem à região mapeada em `.text`; para estes endereços, file offset = VA - `0x00400000`. Análise estática somente; nenhuma execução do aplicativo.

## 2. Conteúdo apontado por 00419B00 e 00419B14

Os bytes em `00419B00` decodificam como ANSI terminado em NUL:

- `00419B00`: `AchaJogoRodadaAtual`
- `00419B14`: `AutInfoRodada`

As duas strings estão em endereços distintos, com início separado por `0x14` bytes. O primeiro ponteiro é observado em `00418220`; o segundo em `00418240`.

## 3. Região de referências 00418194–004182A0

Leitura DWORD alinhada de `00418194` a `00418218`: todos os valores são zero (34 DWORDs).

Valores não nulos seguintes:
| VA | DWORD | Observação |
|---|---:|---|
| `00418220` | `00419B00` | ponteiro para `AchaJogoRodadaAtual` |
| `00418240` | `00419B14` | ponteiro para `AutInfoRodada` |
| `0041829C` | `004230A4` | ponteiro para região fora do bloco de strings examinado |
| `004182A0` | `004230B8` | ponteiro para região fora do bloco de strings examinado |

A varredura por DWORDs absolutos em `.text` encontrou referências a `00419B00` em `00418220`, a `00419B14` em `00418240` e a `00419B40` em `0041804C`. Não foi encontrado outro match DWORD alinhado para esses três alvos dentro de `.text`.

**Conclusão limitada:** há duas referências pontuais a strings ANSI e uma referência à metadata em `00419B40`. A longa faixa zero não se comporta como vetor denso de ponteiros. Não foi demonstrado que o bloco seja uma tabela de handlers, dispatch ou eventos; tampouco foi estabelecida a semântica dos campos `0041829C` e `004182A0`.

## 4. Pool nominal e limites da atribuição

A sequência de nomes observada em `0041837C` permanece concatenada e compartilhada: inclui `frmSorteioRandomico`, `modVBGuard`, `frmVBGuard`, `Sorteio`, `frmDtIniSorteio`, `envJogoBingo`, `frmConfigGeralRodada`, `RotinasSQL`, `frmFundo` e `basRotinasBingo`, entre outros nomes.

A referência em `00418044+18` aponta para `0041837C`; o valor associado `0x31` ainda não foi provado como comprimento exclusivo do primeiro nome ou de uma entrada individual. A conclusão cautelosa da AUD-258 permanece válida: não atribuir identidade nominal exclusiva ao registro apenas pelo primeiro texto do pool.

## 5. Matriz de resultados

| Verificação | Resultado |
|---|---|
| Recuperação integral do binário | PASS — 909.312 bytes decodificados |
| PE32 / ImageBase / seções | PASS — cabeçalho e seções lidos |
| Decodificação de `00419B00` e `00419B14` | PASS — strings ANSI identificadas |
| Releitura de `00418194` | PASS — 34 DWORDs zero |
| Referências alinhadas em `.text` | PASS — alvos e VAs acima |
| Semântica da estrutura / dispatch | BLOCKED — evidência insuficiente |
| Testes dinâmicos / execução do Sorteio.exe | NOT RUN — proibidos pelo escopo de segurança |

## 6. Segurança e integridade

Nenhum arquivo do aplicativo ou binário original foi alterado. Nenhuma conexão ao banco, DML, alteração de Registro, registro OCX/ActiveX, build, deployment ou promoção para `main`. O trabalho deste checkpoint limita-se à documentação da análise estática.

## 7. Próxima etapa

1. Inspecionar os objetos apontados por `004230A4` e `004230B8` e mapear seus limites antes de atribuir semântica.
2. Reexaminar os registros adjacentes a `00418044` e confirmar, individualmente, descriptor, ponteiro reverso e pool.
3. Delimitar o pool `0041837C` por terminadores e referências, sem pressupor que `0x31` seja comprimento de nome.
4. Prosseguir da metadata nominal para handlers somente quando houver cadeia verificável de referências.
