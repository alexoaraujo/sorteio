# AUD-341 — DELIMITAÇÃO DE FRAMES E REVISÃO DA CADEIA COM ENTRE PROCEDIMENTOS — 2026-12-29

## Objetivo

Delimitar os procedimentos que contêm os acessos investigados em AUD-339/AUD-340 e determinar se os locais EBP usados na hipótese de cadeia COM pertencem ao mesmo frame.

## Fonte e método

- Repositório: `alexoaraujo/sorteio`.
- Binário de referência: `main:Sorteio/Sorteio.exe`.
- Tamanho: 909.312 bytes.
- ImageBase: `0x00400000`.
- Análise estática dos bytes do PE; nenhum código foi executado.
- Identificação de prólogos `55 8B EC`, inspeção de alocação de frame e epílogos `8B E5 5D C2 nn nn`.

## Limites de procedimentos confirmados

| Início (VA) | Próximo início / limite observado | Epílogo |
|---|---:|---|
| `004CE2B0` | `004CFD50` | `004CFD41–004CFD46`: `5F 5E 5B 8B E5 5D C2 0C 00` |
| `004D0750` | `004D1A90` | `004D1A77–004D1A7C`: `5F 5E 5B 8B E5 5D C2 04 00` |
| `004D4230` | `004D4E40` | `004D4E39–004D4E3E`: `5F 5E 5B 8B E5 5D C2 04 00` |

Os três procedimentos começam com prólogo VB6 compatível com frame EBP, seguido de `SUB ESP,0x18` e sequência de inicialização/gerenciamento de erro. Os endereços de encerramento acima são corroborados pelos epílogos e pelo próximo prólogo identificado; não são deduzidos apenas da proximidade dos endereços.

## Mapeamento dos acessos relevantes

### Procedimento iniciado em 004CE2B0 — AchaJogoRodadaAtual

Os acessos a locais como `[EBP-0x68]`, `[EBP-0xBC]` e `[EBP-0xE8]` observados em torno de `004CE8xx–004CEBxx` pertencem ao frame iniciado em `004CE2B0`. Esse procedimento termina em `004CFD50`.

### Procedimento iniciado em 004D0750

As ocorrências em `004D1040` e `004D1211` estão dentro do frame iniciado em `004D0750`, encerrado em `004D1A90`. Nesse frame há:
- `004D1040: MOV ECX,[EBP-0x34]`;
- `004D1211: MOV EAX,[EBP-0x34]`;
- várias passagens do endereço `&[EBP-0x34]` para helpers em `004D08D1`, `004D08EB`, `004D0937`, `004D0EC3`, `004D1094`, `004D1265`, `004D142D`, `004D1487`, `004D159A`, `004D180A` e outros pontos.
- O bloco `004D1040` carrega o conteúdo desse local e há despacho indireto por slot `+0x54` em sequência.

Não foi identificada, nesta etapa, atribuição direta simples ao local `[EBP-0x34]` por padrões `MOV [EBP-0x34],reg` ou `MOV [EBP-0x34],imm`. Isso não exclui inicialização indireta por helper; a origem do ponteiro ainda precisa ser resolvida.

### Procedimento iniciado em 004D4230

A ocorrência de AUD-339 em `004D443F` está no frame iniciado em `004D4230`, cujo epílogo aparece em `004D4E39`. O receptor usado ali está em `[EBP-0x34]` (bytes `8B 95 34 FF FF FF`, isto é, deslocamento disp32 -0xCC? **Atenção:** o encoding exibido corresponde a `[EBP-0xCC]`? Não. O operando deve ser lido como `[EBP+0xFFFFFF34]`, portanto `[EBP-0xCC]` em complemento de dois; não `[EBP-0x34]`. A instrução não é evidência para o mesmo local de AUD-339 sem redecodificação completa do contexto).
  
A instrução de AUD-339 em `004D443F` usa `8D 4D D4` para obter `&[EBP-0x2C]` (disp8 -0x2C), e `8B 95 34 FF FF FF` para carregar `[EBP-0xCC]`. Assim, a leitura literal de `[EBP-0x34]` anteriormente atribuída a essa sequência precisa ser corrigida: o receptor é `[EBP-0xCC]`, não `[EBP-0x34]`.

## Correção de cadeia interprocedural

A hipótese que conectava o resultado produzido na região `004D443F–004D4496` aos locais `[EBP-0xBC]`/`[EBP-0xE8]` de `AchaJogoRodadaAtual` (frame `004CE2B0`) não é demonstrada por igualdade de offsets EBP. São frames diferentes e não foi apresentada transferência explícita de ponteiro entre eles.

Além disso, a redecodificação da instrução em `004D443F` mostra que o operando de receptor é `[EBP-0xCC]`; a leitura anterior como `[EBP-0x34]` estava incorreta. Portanto, a cadeia descrita em AUD-339 deve ser considerada **não estabelecida** entre os procedimentos, e os trechos devem ser analisados separadamente.

## Conclusões e limites

1. Foram delimitados três frames independentes: `004CE2B0`, `004D0750` e `004D4230`.
2. Os acessos `[EBP-0x34]` em `004D1040`/`004D1211` pertencem ao frame `004D0750`.
3. O receptor na sequência de `004D443F` é `[EBP-0xCC]`, não `[EBP-0x34]`; isso corrige a interpretação anterior.
4. Não há evidência suficiente para nomear interface COM, IID, coclass ou métodos dos slots `+0x54` e `+0x34`.
5. Não há prova de que os objetos usados nos três procedimentos sejam a mesma instância.
6. A proveniência de `[EBP-0x34]` no frame `004D0750` permanece pendente, assim como a origem de Variant `[EBP-0x68]` em `AchaJogoRodadaAtual`.

## Próxima etapa prioritária

AUD-342: resolver a inicialização do local objeto em `004D0750` seguindo todos os helpers que recebem `&[EBP-0x34]`; em paralelo, reconstruir a proveniência independente do receptor `[EBP-0xCC]` em `004D4230`. Não unir os grafos até existir uma transferência explícita demonstrável.

## Segurança

Análise estática somente. Nenhuma execução do executável, conexão ou alteração de banco, operação DML, registro de ActiveX/OCX, build, deploy, merge ou promoção para `main` foi realizada.
