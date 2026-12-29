# AUD-366 — Copyback dos outputs e proveniência dos argumentos de sp_SORTEIO

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** aprofundamento estático de `qryBINGO.bas` (`Proc_11_0_49EF10`) e `frmSorteioRandomico.frm` (`Proc_15_38_4D0750`). Não executar binário, COM/ActiveX ou SQL.

## 1. Callsite confirmado e argumento de rodada

Em `frmSorteioRandomico.frm`, o frame `Proc_15_38_4D0750` prepara os sete argumentos para `0x0049EF10`:

- `0x004D1383`: zera `var_F0`; esse endereço é passado como terceiro argumento lógico de entrada (`Fl_Cancelar`).
- `0x004D138C–0x004D13A4`: lê o membro em `[arg_8 + 0xA0]`, obtém valor por chamada indireta no slot `+0x54`, converte o resultado com `__vbaI2Str` e depois `__vbaUI1I2`; armazena byte em `var_EC`. O endereço de `var_EC` é passado como segundo argumento (`BolaSorteada`).
- `0x004D13C8–0x004D13CE`: calcula `arg_8 + 0x70` e passa esse endereço como primeiro argumento (`ID_Rodada`).
- `0x004D13AA–0x004D13CF`: passa ainda os endereços de `var_30`, `var_28`, `var_24`, `var_2C` para receber as quatro saídas, respectivamente `Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela`, `FimRodada`.

**Limite de identificação:** o dump demonstra o deslocamento `+0x70` como endereço passado ao binder e o acesso indireto ao membro `+0xA0), mas não fornece, por si só, nomes de controles/campos nem o tipo de negócio desses membros. O slot COM `+0x54` permanece sem nome sem IID/typelib ou contrato independente. Não rotular como TextBox, número da bola, ou ID de rodada sem evidência adicional.

## 2. Copyback efetivo dos quatro outputs

O binder obtém cada valor pelo objeto de parâmetro ADO e copia para o ponteiro/argumento recebido:

| Saída | Copyback observado | Representação final no argumento |
|---|---|---|
| `Cd_Jogada` | `0x004A0AB0–0x004A0ABD`: `__vbaI2Var`, depois `mov [arg_14], ax` | 16 bits |
| `Qt_JogadoresParaBater` | `0x004A0C2C–0x004A0C39`: `__vbaI2Var`, depois `mov [arg_18], ax` | 16 bits |
| `Cartela` | `0x004A0DAA–0x004A0DB9`: `__vbaStrVarMove`, depois `__vbaStrMove` para `arg_1C` | string VB |
| `FimRodada` | `0x004A0F2D–0x004A0F3A`: `__vbaBoolVar`, depois `mov [arg_20], ax` | 16 bits via conversão Boolean |

A rotina também percorre o objeto de parâmetros por nome para recuperar os valores, com chamadas aos slots COM de leitura de `Value` e conversões de Variant. Atribuir semântica aos slots permanece fora do escopo; as rotinas auxiliares VB e os nomes dos parâmetros fundamentam o copyback.

## 3. Consequência para o contrato de tipos

O parâmetro ADO `FimRodada` continua configurado como `adInteger` (DataTypeEnum 3), mas o copyback converte o Variant com `__vbaBoolVar` e escreve apenas `AX` (16 bits). A definição SQL recuperada declara `@FimRodada smallint OUTPUT`.

Portanto há três camadas distintas que não devem ser colapsadas:
1. parâmetro ADO declarado como inteiro de 32 bits;
2. parâmetro SQL declarado como `smallint` de 16 bits;
3. copyback VB6 tratado como Boolean e escrito em 16 bits.

Isso não prova erro de execução nem autoriza trocar o tipo na reconstrução. O adaptador deve preservar o tipo SQL documentado e expor a conversão VB6 apenas como compatibilidade observada, até teste de integração em SQL Server isolado e comparação com o binário original (que permanece não executado).

Os dois outputs numéricos anteriores também são convertidos via `__vbaI2Var` e gravados como palavras de 16 bits, apesar dos parâmetros ADO estarem declarados `adInteger`. A camada de compatibilidade VB6 precisa modelar essa redução/conversão sem truncamento silencioso não testado.

## 4. Uso posterior no formulário

Imediatamente após o retorno do binder:
- `0x004D13DB–0x004D13E8` passa o endereço de `var_24` (saída `Cartela`) para uma chamada indireta do objeto formulário, slot `+0x7B4`.
- `0x004D13F5` chama `rtcDoEvents`.

O nome e a semântica do slot `+0x7B4` não são inferidos. A presença de `rtcDoEvents` indica processamento de eventos VB6 após a atualização, não determina por si só o fluxo de interface.

## 5. Atualização de evidências e validação

- Evidência complementar a AUD-365.
- Testes do inventário ADO: 8/8 aprovados no staging remoto após inclusão do contrato `SP_SORTEIO_PARAMETERS`.
- Nenhuma conexão SQL ou chamada de procedure foi feita.
- Nenhum binário foi executado.
- Nenhum OCX/ActiveX foi registrado ou carregado.

## 6. Próximas tarefas

1. Identificar os membros `arg_8+0x70` e `arg_8+0xA0` por metadados de classe/form e referências cruzadas, sem atribuição especulativa.
2. Mapear o slot de atualização `+0x7B4` com evidência de interface.
3. Implementar conversões explícitas de saída no C# e Python (inteiros VB6 de 16 bits e Boolean) e testes de limites/NULL/overflow.
4. Reconciliar os tipos ADO/SQL e testar apenas em banco isolado sintético.
