# AUD-246 — Revalidação de referências e chamadas diretas dos handlers do formulário

Data: 2026-12-28

## Escopo

Continuação de AUD-245 sobre o executável cuja identidade foi confirmada:
- tamanho 909.312 bytes;
- SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`;
- PE32 x86, ImageBase `0x00400000`.

Varredura limitada à seção PE `.text`, sobre bytes originais, procurando (a) instruções CALL rel32 cujo destino calculado seja exatamente o VA do handler e (b) ocorrências DWORD absolutas do VA do handler.

## Resultado

| Handler | VA | CALL rel32 direto | DWORD absoluto em .text |
|---|---:|---:|---:|
| `frmSorteioRandomico.Form_Load` | `004B4F50` | 0 | 0 |
| Bloco interno anteriormente confundido com Form_Load | `004B6CC4` | 0 | 0 |
| `tmrSorteio_Timer` | `004B9E10` | 0 | 0 |
| `Form_Unload` | `004B6F90` | 0 | 0 |
| Evento Cancelar | `004B0420` | 0 | 0 |

Prólogos revalidados por desmontagem:
- `004B4F50`: `push ebp; mov ebp,esp; sub esp,18h`;
- `004B6F90`: `push ebp; mov ebp,esp; sub esp,18h`;
- `004B0420`: `push ebp; mov ebp,esp; sub esp,18h`;
- `004B9E10`: `push ebp; mov ebp,esp; sub esp,18h`.

A distinção de AUD-245 permanece: `004B4F50` é o início de `Form_Load`; `004B6CC4` é instrução interna do corpo, sem prólogo.

## Interpretação

Não há referência direta CALL rel32 nem DWORD absoluto no código `.text` para esses cinco endereços. Isso é compatível com invocação por dispatch do runtime VB6, tabelas de eventos, thunks ou ponteiros armazenados fora de `.text`. Não identifica qual mecanismo específico é usado e não prova ausência de execução.

O resultado reforça a necessidade de decodificar a metadata e os thunks genéricos do runtime, em vez de procurar somente chamadas diretas no código do aplicativo.

## Próxima etapa

1. Continuar a partir do registro do módulo `0041805C` e região `00418074`, com parser de metadata VB6 validado ou comparação estrutural com descriptors conhecidos.
2. Rastrear os registros de evento e o mecanismo de binding para o handler corrigido `004B4F50`.
3. Determinar a instância que chega ao timer e resolver a vtable/receptor de `+0x7A8`.
4. Correlacionar somente após isso com `Proc_15_38_4D0750` e `imgBolaSorteada`.

## Segurança

Análise estática e leitura somente. Nenhuma execução do Sorteio, banco, DML, Registro, registro OCX/ActiveX, build ou deployment. O executável original permaneceu inalterado.
