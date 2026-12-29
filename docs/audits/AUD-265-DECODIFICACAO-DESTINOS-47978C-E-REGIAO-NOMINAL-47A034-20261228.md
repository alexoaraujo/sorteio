# AUD-265 — Decodificação dos destinos 0047978C e região nominal 0047A034

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-264, concentrada nos ponteiros de `0047974C`, nos destinos de `004796E0` e na região referenciada por `00479724`. Inspeção estática dos bytes, DWORDs e referências reversas; nenhuma execução do executável.

## 2. Sequência de registros em 0047978C–0047986C

Os quatro ponteiros encontrados em `0047977C` a `00479788` conduzem a uma sequência compacta de registros. Os primeiros campos observados são:

| Início | +00 (ponteiro) | +0C | +10 | +14 | +18 | +1C |
|---|---:|---:|---:|---:|---:|---:|
| 0047978C | 0047A04C | 40030001 | 06F80002 | 00000034 | 00000003 | 0047A058 |
| 004797A8 | 0047A058 | 40030002 | 07000002 | 00000038 | 0000000C | 0047A01C |
| 004797C4 | 0047A01C | 40030002 | 07080002 | 00000038 | 00000003 | 0047A004 |
| 004797E0 | 0047A004 | 40030001 | 07000002 | 00000036 | 00000003 | 00479FF0 |
| 004797FC | 00479FF0 | 40030000 | 06F80002 | 00000034 | 00000003 | 0047A090 |
| 00479818 | 0047A090 | 40030000 | 06F80002 | 00000034 | 00000006 | 0047A05C |
| 00479834 | 0047A05C | 40030003 | 07080002 | 00000040 | 00000006 | 0047A068 |
| 00479850 | 0047A068 | 40030004 | 07100002 | 00000044 | 00000008 | 00479F3C |

O padrão de espaçamento de 0x1C bytes entre alguns inícios é compatível com registros compactos contendo ponteiros e campos escalares. A tabela acima expõe somente os campos comparáveis observados; não se atribuem tipos ou significados a valores como `40030001`, `06F80002`, `0x34`, `0x03` ou `0x06`.

## 3. Região nominal em 0047A034

Os ponteiros dos registros alcançam cadeias ANSI verificáveis:

| Endereço | Cadeia |
|---|---|
| 0047A034 | `pID_Rodada` |
| 0047A04C | `Fl_Cancelou` |
| 0047A058 | `Dt` |
| 0047A05C | `Cd_Rodada` |
| 0047A068 | `ID_Programacao` |
| 0047A090 | `Tentativa` |

As cadeias estão concatenadas em uma região maior, com alinhamentos e dados não textuais intercalados. Por exemplo, depois de `ID_Programacao` há DWORDs que incluem `0041CA74`, `004DCC20` e `00418808`; depois de `Tentativa` aparecem outros ponteiros. Portanto, a região não deve ser tratada como uma lista plana de strings sem estrutura.

A evidência confirma que os campos iniciais de vários registros apontam para nomes nominais, mas não comprova que sejam nomes de controles visíveis, nomes de colunas de banco, propriedades ou eventos. Esses papéis exigem validação adicional.

## 4. Ponteiros em 004796E0

A estrutura esparsa em `004796E0` inclui os seguintes ponteiros, alguns dos quais levam de volta aos registros da sequência:

| Campo | Valor | Observação |
|---|---:|---|
| 004796E0 | 0047A0B4 | Cadeia ANSI `data` |
| 004796E8 | 0047A0BC | byte inicial `0x73` seguido por bytes de preenchimento/código; não é string isolada demonstrada |
| 00479704 | 0047A034 | início da cadeia `pID_Rodada` |
| 00479710 | 0047986C | endereço dentro da sequência de registros |
| 00479718 | 00479818 | início de outro registro |
| 0047971C | 004798D0 | região adicional de metadados |

O destino `0047A0B4` contém `data` seguido de terminador. Em `0047A0C0` começam bytes de preenchimento `E9`/ `CC`, e em `0047A0D0` os bytes começam `55 8B EC 83`, padrão compatível com prólogo de função x86. A fronteira exata entre dados e código deve ser refinada; não se atribui nome ou função a esse código.

O valor `0047A0BC` aponta para o byte `0x73` na região imediatamente anterior ao preenchimento. Não é correto interpretá-lo isoladamente como cadeia C terminada em zero.

## 5. Região adicional 004798D0

A partir de `004798D0` aparecem campos adicionais:

| VA | DWORD |
|---|---:|
| 004798D0 | 001C0000 |
| 004798D4 | 0000001C |
| 004798D8 | 00000000 |
| 004798DC | 60030000 |
| 004798E0 | 004796E0 |
| 004798F0 | 0000001E |
| 004798F4 | 07150000 |
| 004798F8 | 0000FFFF |
| 00479900 | 6003002B |
| 00479904 | 004796E0 |

O ponteiro repetido para `004796E0` mostra reuso do mesmo bloco em mais de uma entrada. Os valores e o propósito desses campos permanecem sem semântica atribuída.

## 6. Referências reversas

Foram confirmadas referências alinhadas:

- `0047978C` ← `0047977C`
- `004797A8` ← `00479780`
- `00479834` ← `00479784` e `00479830`
- `00479850` ← `00479788` e `0047984C`
- `0047A0B4` ← `004796E0`
- `0047A0BC` ← `004796E8`
- `0047A034` ← `00479704`
- `0047986C` ← `00479710`
- `00479818` ← `00479718`
- `004798D0` ← `0047971C`

Essas referências sustentam a ligação física dos campos e dos registros. Não demonstram o consumidor da estrutura, o ciclo de vida ou o significado dos códigos escalares.

## 7. Conclusões

1. Os destinos de `0047974C` formam uma sequência estruturada de registros com ponteiros para nomes e campos escalares.
2. A região `0047A034` contém cadeias ANSI nominais verificadas: `pID_Rodada`, `Fl_Cancelou`, `Dt`, `Cd_Rodada`, `ID_Programacao` e `Tentativa`.
3. `004796E0` é uma estrutura de ponteiros esparsa, referenciada repetidamente e ligada tanto a nomes quanto à sequência de registros.
4. `0047A0B4` contém a cadeia `data`; `0047A0D0` começa com bytes compatíveis com prólogo x86, mas não foi desassemblado nesta etapa.
5. A hipótese de metadados de formulário/controles é plausível pela presença de nomes e registros, mas ainda não foi provada; não há associação demonstrada com handlers ou dispatch.

## 8. Próxima sequência prioritária

- Delimitar os registros restantes após `00479850` e a região `004798D0`, incluindo todos os ponteiros e limites demonstráveis.
- Inspecionar os alvos `00479FF0`, `0047A004`, `0047A01C`, `0047A04C`, `0047A058`, `0047A05C`, `0047A068` e `0047A090` por conteúdo e referências reversas.
- Verificar o início de código em `0047A0D0` com desassemblagem estática limitada, sem execução.
- Manter `main` intacta e prosseguir na branch de auditoria.

## 9. Integridade

Arquivo analisado: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Nenhuma alteração no binário original e nenhuma execução dinâmica.
