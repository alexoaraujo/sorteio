# AUD-365 — Recuperação do contrato ADO e callsite VB6 de sp_SORTEIO

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** leitura estática do fonte desassemblado original em `original/Loto/Decompiler/Sorteio/qryBINGO.bas` e `frmSorteioRandomico.frm`. Nenhum executável ou banco foi iniciado.

## 1. Binder confirmado por endereço e corpo

O arquivo `qryBINGO.bas` declara `Private Function Proc_11_0_49EF10() '49EF10`, com início em VA `0x0049EF10`. O corpo:
- obtém o objeto de comando;
- define o texto `sp_SORTEIO` em `0x0049F0F8`;
- prepara os parâmetros via chamada de criação no slot `+0x48`;
- executa o comando pelo slot `+0x40`;
- lê os parâmetros de saída e faz copyback para os argumentos da rotina.

A rotina termina com `retn 0x1C`, compatível com sete argumentos passados pelo chamador.

## 2. Contrato ADO recuperado

| Ordem | Nome ADO | Tipo ADO | Direção | Tamanho | Origem/saída |
|---:|---|---|---|---:|---|
| 1 | ID_Rodada | adInteger (3) | Input (1) | — | arg_8 |
| 2 | BolaSorteada | adUnsignedTinyInt (17) | Input (1) | — | arg_C |
| 3 | Fl_Cancelar | adInteger (3) | Input (1) | — | arg_10 |
| 4 | Cd_Jogada | adInteger (3) | Output (2) | — | arg_14 |
| 5 | Qt_JogadoresParaBater | adInteger (3) | Output (2) | — | arg_18 |
| 6 | Cartela | adVarChar (200) | Output (2) | 255 | arg_1C |
| 7 | FimRodada | adInteger (3) | Output (2) | — | arg_20 |

Referências no fonte:
- `ID_Rodada`: `0x0049F1B1–0x0049F207`; valor derivado de `arg_8`.
- `BolaSorteada`: `0x0049F331–0x0049F387`; valor derivado de `arg_C`.
- `Fl_Cancelar`: `0x0049F4B1–0x0049F509`; valor derivado de `arg_10`.
- `Cd_Jogada`: `0x0049F63F–0x0049F697`.
- `Qt_JogadoresParaBater`: `0x0049F7C1–0x0049F819`.
- `Cartela`: `0x0049F943–0x0049F99F`.
- `FimRodada`: `0x0049FAC9–0x0049FB21`.

Os códigos ADO foram identificados pelos argumentos imediatos usados na criação do parâmetro (DataTypeEnum, ParameterDirectionEnum e Size), não por inferência de nomes.

## 3. Callsite e proveniência dos argumentos

Busca de referência direta em `*.frm/*.bas/*.dsr` encontrou um callsite para `0x0049EF10`, em `frmSorteioRandomico.frm`, VA `0x004D13CF`, dentro do frame `0x004D0750`.

A preparação imediatamente anterior ao call:
- `arg_8): endereço `arg_8 + 0x70` do objeto/formulário;
- `arg_C): byte em `var_EC`, produzido a partir do campo/slot `arg_8 + 0xA0` por conversão para inteiro de 16 bits e depois para unsigned byte;
- `arg_10): `var_F0`, explicitamente inicializado com zero em `0x004D1383`;
- `arg_14), `arg_18), `arg_1C), `arg_20): endereços locais para os quatro valores de saída.

A ordem dos pushes em `0x004D13AA–0x004D13CF` corresponde aos sete argumentos descritos acima. Portanto, o callsite identificado invoca a procedure com o parâmetro de cancelamento igual a zero. Não generalizar isso para outros fluxos sem novos callsites.

Após o retorno, `var_24` (saída Cartela) é passada a uma chamada indireta do formulário em `0x004D13DB–0x004D13E8`; o código então chama `rtcDoEvents` em `0x004D13F5`. A análise não atribui semântica não comprovada aos slots COM usados para atualizar os controles.

## 4. Divergência ADO x SQL a preservar

O binder ADO cria `FimRodada` como `adInteger` (código 3), enquanto a definição SQL exportada de `dbo.sp_SORTEIO` declara `@FimRodada smallint OUTPUT`. Registrar como divergência real entre contrato cliente e assinatura SQL observada. Não alterar silenciosamente o tipo SQL nem presumir que o ADO binder esteja correto ou incorreto; exige validação de compatibilidade no SQL Server isolado.

Os demais parâmetros reconciliam nominalmente com a assinatura SQL:
- `ID_Rodada` ↔ `@Id_Rodada int`;
- `BolaSorteada` ↔ `@BolaSorteada tinyint`;
- `Fl_Cancelar` ↔ `@Cancelar int`;
- `Cd_Jogada` ↔ `@Cd_Jogada int OUTPUT`;
- `Qt_JogadoresParaBater` ↔ `@Qt_JogadoresParaBater int OUTPUT`;
- `Cartela` ↔ `@Cartela varchar(255) OUTPUT`.

## 5. Artefato de contrato adicionado

Criado `python_qt/ado_contracts.py` com:
- enum `Direction`;
- dataclass `ParameterSpec`;
- tupla `SP_SORTEIO_PARAMETERS` com sete parâmetros, ordem, tipo, direção, tamanho e referência de origem.

Isso resolve a importação ausente usada por `python_qt/ado_inventory.py` e `python_qt/tests/test_ado_inventory.py`, sem preencher contratos dos outros comandos além do que já está documentado no inventário.

## 6. Limites e segurança

- Nenhuma procedure foi executada.
- Nenhuma conexão SQL foi aberta.
- Nenhuma gravação foi realizada.
- O fonte é um dump desassemblado; os nomes de argumentos são rótulos do decompilador. A proveniência dos valores está sustentada pelas instruções e endereços citados.
- O endereço `0x004D13CF` é callsite dentro do frame `0x004D0750`; não confundir com o endereço do binder `0x0049EF10`.
- A busca de callsites retornou uma referência direta no conjunto de arquivos consultado. Isso não prova ausência de chamadas indiretas ou caminhos dinâmicos fora desse conjunto.

## 7. Próximas ações

1. Validar a construção/copyback dos sete parâmetros até o fim da rotina `0x0049EF10`, incluindo os quatro outputs.
2. Mapear o slot `arg_8 + 0x70` e o campo `arg_8 + 0xA0` aos controles/estado do formulário, usando metadados e xrefs.
3. Reconciliar a divergência `FimRodada` ADO `adInteger` versus SQL `smallint` em ambiente SQL Server isolado.
4. Rodar `python_qt/tests/test_ado_inventory.py` após adicionar o módulo de contrato.
5. Atualizar os projetos C# e Python com proveniência explícita do chamador, sem alterar as regras SQL nem habilitar integração de produção.
