# AUD-946 — Caller ABI, ID_Rodada, StatusRodada e retorno booleano

**Data:** 2027-01-02  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Executável:** `Sorteio/Sorteio.exe` — SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`

## 1. Correção da assinatura

O listing decompilado rotula `Proc_15_37_4CFD50` como `Public Sub`. O ABI nativo e o caller mostram uma função que recebe um buffer de retorno VARIANT:

- Caller `Proc_15_36_4CDC20`, chamada em `004CDF31), slot de vtable `0x7A4`.
- O caller passa o endereço do buffer VARIANT `[EBP-0x40]`.
- O caller passa por referência uma cópia do membro `Me+0x70), em `[EBP-0xB4]`.
- O callee escreve um VARIANT de 16 bytes em `[EBP+0x10]`, retorna HRESULT zero e limpa 12 bytes da pilha.

A assinatura reconstruída é:

```vb
Public Function Proc_15_37_4CFD50(ByRef ID_Rodada As Long) As Variant
```

O VARIANT de retorno tem VARTYPE `11` (`VT_BOOL`). O valor Boolean é copiado de `[EBP-0x28]`.

## 2. Identidade dos membros do formulário

| Offset de Me | Nome reconstruído | Evidência |
|---|---|---|
| `+0x70` | `ID_Rodada` | Caller lê o membro, copia para local ByRef; o callee usa esse valor no predicado SQL `WHERE ID_Rodada = ...`. |
| `+0x7C` | `StatusRodada` | O callee lê `Fields.Item("StatusRodada").Value`, converte para Long e grava diretamente nesse offset. |

O nome `ID_Rodada` está confirmado pela origem no caller e pelo uso no predicado. `StatusRodada` tem alta confiança semântica pela cadeia campo ADO → conversão → membro do formulário.

## 3. Regra de validação do status

O código compara `Me.StatusRodada` com 10 e 11:

- Se `StatusRodada < 10`, segue para o aviso.
- Se `StatusRodada >= 10`, só pula o aviso quando `StatusRodada <= 11`.
- Portanto, os únicos valores aceitos são **10 e 11**.
- Valores abaixo de 10 ou acima de 11 geram dois Beeps e uma MsgBox.

**Mensagem nativa**

- **Título:** INFORMAR BOLA SORTEADA
- **Texto:** Rodada não Iniciada ou Terminada !!!
- **Ícone:** `0x40` — vbInformation
- **Retorno:** False para status inválido; True permanece no caminho válido.

O Boolean começa em `-1` (True) em `004CFDB4`; o caminho inválido o altera para zero em `004D0447`. O retorno é embalado como `VT_BOOL` e copiado para o buffer VARIANT do caller.

## 4. Overlay VB6 corrigido

O arquivo `Sorteio/decompile/Proc_15_37_4CFD50_AUD946_RECONSTRUCTION.bas` contém a assinatura corrigida e o pseudocódigo reconstruído. É um overlay explicativo, não uma alegação de recuperação literal do fonte original.

## 5. Pendências

- Os calls `004D059B` (`_ErrObject.Number`) e `004D0605` (`_ErrObject.Raise`) foram resolvidos pela AUD-947; permanece reconstruir o cleanup/resume completo do caminho de erro.
- Reconstituir os ramos de erro e a expressão que alimenta o Boolean local `[EBP-0x28]`.
- Identificar os nomes originais de outros membros do formulário.
