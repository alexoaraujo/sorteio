# AUD-775 — Identificação do rótulo de contagem no ramo AddNew — 2026-12-31

## Objetivo

Correlacionar a atualização de texto executada somente após `Recordset.AddNew` em `cmdProcessar` com o controle visual correspondente.

## Fontes e integridade

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `frmProgramacao.reconstrucao.md`, blob `00f1707442c98cecaca69e1e6ff426569dcb5a7f`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, blob `2cf9ff72a62d239b2d05789f531102617f755f49`.

## Evidência

1. No ramo EOF=True de `cmdProcessar`, o campo interno do formulário em `Me+3Ah` é incrementado.
2. O código obtém um objeto de controle por chamada ao formulário em `00495528), converte o contador para String, concatena `" Rodada"` ou `" Rodadas"` e chama o setter do controle em `0049568B).
3. O documento de reconstrução do formulário identifica o rótulo de contagem como `lblQt_Rodada` e registra que `grd_AfterDelete` decrementa o contador e atualiza o texto singular/plural.
4. `OBJECTINFO_CONTROLES_COMPLETO.csv` contém a instância `lblQt_Rodada` de `VB.Label` no formulário `frmProgramacao`, ControlInfo ID 4, offset de controle +D4h.

## Resultado

A identificação nominal mais bem corroborada para o rótulo atualizado no ramo AddNew é `frmProgramacao.lblQt_Rodada`.

A correlação é classificada como **forte, estática/documental**, porque combina:
- fluxo nativo que incrementa contador e define texto singular/plural;
- documento de reconstrução que nomeia explicitamente `lblQt_Rodada`;
- ControlInfo que confirma a existência do controle no formulário.

O offset de campo `Me+3Ah` e o offset de controle +D4h são entidades distintas; não se afirma que sejam o mesmo endereço nem que um seja derivado diretamente do outro.

## Pseudocódigo documental atualizado

```text
if recordset.EOF:
    recordset.AddNew()
    contador_rodadas += 1
    lblQt_Rodada.Caption =
        contador_rodadas & (contador_rodadas > 1 ? " Rodadas" : " Rodada")

' Ambos os ramos convergem:
atribuir os onze campos
recordset.Update()
```

A propriedade Caption é compatível com o setter do controle Label e com a documentação do formulário, mas o DISPID/property descriptor específico não foi confirmado neste passo. Não transformar o pseudocódigo em implementação definitiva sem essa confirmação.

## Pendências

1. Resolver o DISPID ou membro late-bound exato usado para atribuir o texto.
2. Confirmar como o contador `Me+3Ah` é inicializado em Form_Load e sincronizado com a quantidade de registros.
3. Correlacionar o decremento em `grd_AfterDelete` com a mesma variável e o mesmo rótulo.
4. Preservar a diferença entre contagem visual e quantidade de registros persistidos.

## Salvaguardas

Somente listagens e descritores estáticos foram consultados. Nenhum formulário foi instanciado, nenhum banco foi acessado e nenhum binário/COM/typelib foi carregado.
